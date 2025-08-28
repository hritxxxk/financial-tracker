import 'dart:math';
import 'package:wealthstats/models/investment.dart';
import 'package:wealthstats/models/transaction.dart';

class StatisticalModels {
  // Monte Carlo Simulation for portfolio returns
  static List<double> monteCarloSimulation({
    required double initialInvestment,
    required double expectedReturn,
    required double volatility,
    required int timePeriods,
    required int simulations,
  }) {
    final Random random = Random();
    final List<double> results = [];
    
    for (int i = 0; i < simulations; i++) {
      double value = initialInvestment;
      
      for (int t = 0; t < timePeriods; t++) {
        // Generate random return using normal distribution
        double randomReturn = _boxMullerTransform(random) * volatility + expectedReturn;
        value *= (1 + randomReturn);
      }
      
      results.add(value);
    }
    
    return results;
  }
  
  // Box-Muller transform for normal distribution
  static double _boxMullerTransform(Random random) {
    double u1 = random.nextDouble();
    double u2 = random.nextDouble();
    return sqrt(-2 * log(u1)) * cos(2 * pi * u2);
  }

  // Calculate Value at Risk (VaR)
  static double calculateVaR({
    required List<double> returns,
    required double confidenceLevel,
  }) {
    if (returns.isEmpty) return 0;
    
    // Sort returns
    List<double> sortedReturns = List.from(returns)..sort();
    
    // Calculate percentile index
    int index = (sortedReturns.length * (1 - confidenceLevel)).toInt();
    
    // Return VaR (negative because it's a loss)
    return -sortedReturns[index];
  }

  // Calculate Sharpe Ratio
  static double calculateSharpeRatio({
    required List<double> returns,
    required double riskFreeRate,
  }) {
    if (returns.isEmpty) return 0;
    
    // Calculate average return
    double avgReturn = returns.reduce((a, b) => a + b) / returns.length;
    
    // Calculate standard deviation
    double variance = returns.map((r) => pow(r - avgReturn, 2)).reduce((a, b) => a + b) / returns.length;
    double stdDev = sqrt(variance);
    
    // Avoid division by zero
    if (stdDev == 0) return 0;
    
    // Calculate Sharpe Ratio
    return (avgReturn - riskFreeRate) / stdDev;
  }

  // Calculate Maximum Drawdown
  static double calculateMaxDrawdown(List<double> portfolioValues) {
    if (portfolioValues.isEmpty) return 0;
    
    double peak = portfolioValues[0];
    double maxDrawdown = 0;
    
    for (int i = 1; i < portfolioValues.length; i++) {
      if (portfolioValues[i] > peak) {
        peak = portfolioValues[i];
      } else {
        double drawdown = (peak - portfolioValues[i]) / peak;
        if (drawdown > maxDrawdown) {
          maxDrawdown = drawdown;
        }
      }
    }
    
    return maxDrawdown;
  }

  // Modern Portfolio Theory - Calculate portfolio return and risk
  static Map<String, double> calculatePortfolioMetrics({
    required List<double> expectedReturns,
    required List<double> weights,
    required List<List<double>> covarianceMatrix,
  }) {
    if (expectedReturns.length != weights.length || 
        covarianceMatrix.length != weights.length ||
        covarianceMatrix.any((row) => row.length != weights.length)) {
      throw ArgumentError('Mismatched dimensions in portfolio calculation');
    }
    
    // Calculate expected portfolio return
    double portfolioReturn = 0;
    for (int i = 0; i < expectedReturns.length; i++) {
      portfolioReturn += expectedReturns[i] * weights[i];
    }
    
    // Calculate portfolio variance
    double portfolioVariance = 0;
    for (int i = 0; i < weights.length; i++) {
      for (int j = 0; j < weights.length; j++) {
        portfolioVariance += weights[i] * weights[j] * covarianceMatrix[i][j];
      }
    }
    
    // Calculate portfolio standard deviation (risk)
    double portfolioRisk = sqrt(portfolioVariance);
    
    return {
      'return': portfolioReturn,
      'risk': portfolioRisk,
    };
  }

  // Calculate efficient frontier points
  static List<Map<String, double>> calculateEfficientFrontier({
    required List<double> expectedReturns,
    required List<List<double>> covarianceMatrix,
    int points = 20,
  }) {
    List<Map<String, double>> frontier = [];
    
    // This is a simplified implementation
    // In a real application, you would use optimization techniques
    double minReturn = expectedReturns.reduce(min);
    double maxReturn = expectedReturns.reduce(max);
    
    for (int i = 0; i < points; i++) {
      double targetReturn = minReturn + (maxReturn - minReturn) * i / (points - 1);
      
      // For simplicity, we'll use equal weights
      List<double> weights = List.filled(expectedReturns.length, 1.0 / expectedReturns.length);
      
      try {
        Map<String, double> metrics = calculatePortfolioMetrics(
          expectedReturns: expectedReturns,
          weights: weights,
          covarianceMatrix: covarianceMatrix,
        );
        
        frontier.add({
          'return': metrics['return']!,
          'risk': metrics['risk']!,
        });
      } catch (e) {
        // Skip invalid portfolios
      }
    }
    
    return frontier;
  }

  // Calculate diversification ratio
  static double calculateDiversificationRatio({
    required List<double> weights,
    required List<double> volatilities,
    required double portfolioVolatility,
  }) {
    if (weights.length != volatilities.length) {
      throw ArgumentError('Weights and volatilities must have the same length');
    }
    
    if (portfolioVolatility == 0) return 0;
    
    // Calculate weighted average of individual volatilities
    double weightedAverageVolatility = 0;
    for (int i = 0; i < weights.length; i++) {
      weightedAverageVolatility += weights[i] * volatilities[i];
    }
    
    // Diversification ratio = weighted average volatility / portfolio volatility
    return weightedAverageVolatility / portfolioVolatility;
  }

  // Simple ARIMA-like prediction (simplified version)
  static List<double> predictWithARIMA({
    required List<double> data,
    required int forecastSteps,
  }) {
    if (data.length < 3) {
      // Not enough data, return simple linear extrapolation
      if (data.length < 2) {
        return List.filled(forecastSteps, data.isEmpty ? 0 : data.last);
      }
      
      double slope = (data.last - data.first) / (data.length - 1);
      List<double> forecast = [];
      for (int i = 1; i <= forecastSteps; i++) {
        forecast.add(data.last + slope * i);
      }
      return forecast;
    }
    
    // Simple moving average approach for forecasting
    int windowSize = min(5, data.length);
    double movingAverage = data.skip(data.length - windowSize).take(windowSize).reduce((a, b) => a + b) / windowSize;
    
    // Calculate trend
    double firstHalfAvg = data.take(data.length ~/ 2).reduce((a, b) => a + b) / (data.length ~/ 2);
    double secondHalfAvg = data.skip(data.length ~/ 2).take(data.length - data.length ~/ 2).reduce((a, b) => a + b) / (data.length - data.length ~/ 2);
    double trend = (secondHalfAvg - firstHalfAvg) / (data.length ~/ 2);
    
    // Generate forecast
    List<double> forecast = [];
    for (int i = 1; i <= forecastSteps; i++) {
      forecast.add(movingAverage + trend * i);
    }
    
    return forecast;
  }

  // Calculate correlation matrix for assets
  static List<List<double>> calculateCorrelationMatrix(List<List<double>> returns) {
    int n = returns.length;
    List<List<double>> correlationMatrix = List.generate(n, (i) => List.filled(n, 0.0));
    
    for (int i = 0; i < n; i++) {
      for (int j = 0; j < n; j++) {
        if (i == j) {
          correlationMatrix[i][j] = 1.0;
        } else {
          correlationMatrix[i][j] = _calculateCorrelation(returns[i], returns[j]);
        }
      }
    }
    
    return correlationMatrix;
  }
  
  // Helper function to calculate correlation between two series
  static double _calculateCorrelation(List<double> x, List<double> y) {
    if (x.length != y.length || x.isEmpty) return 0;
    
    double xMean = x.reduce((a, b) => a + b) / x.length;
    double yMean = y.reduce((a, b) => a + b) / y.length;
    
    double numerator = 0;
    double xVariance = 0;
    double yVariance = 0;
    
    for (int i = 0; i < x.length; i++) {
      double xDiff = x[i] - xMean;
      double yDiff = y[i] - yMean;
      numerator += xDiff * yDiff;
      xVariance += xDiff * xDiff;
      yVariance += yDiff * yDiff;
    }
    
    if (xVariance == 0 || yVariance == 0) return 0;
    
    return numerator / sqrt(xVariance * yVariance);
  }
}