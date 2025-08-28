
import 'dart:math';
import 'package:wealthstats/services/statistical_models.dart';

class StatisticalService {
  // Calculates the mean of a list of numbers.
  double calculateMean(List<double> data) {
    if (data.isEmpty) {
      return 0;
    }
    return data.reduce((a, b) => a + b) / data.length;
  }

  // Calculates the median of a list of numbers.
  double calculateMedian(List<double> data) {
    if (data.isEmpty) {
      return 0;
    }
    data.sort();
    int middle = data.length ~/ 2;
    if (data.length % 2 == 1) {
      return data[middle];
    } else {
      return (data[middle - 1] + data[middle]) / 2;
    }
  }

  // Calculates the mode of a list of numbers.
  List<double> calculateMode(List<double> data) {
    if (data.isEmpty) {
      return [];
    }

    Map<double, int> frequencyMap = {};
    for (var number in data) {
      frequencyMap[number] = (frequencyMap[number] ?? 0) + 1;
    }

    int maxFrequency = 0;
    frequencyMap.forEach((key, value) {
      if (value > maxFrequency) {
        maxFrequency = value;
      }
    });

    List<double> mode = [];
    frequencyMap.forEach((key, value) {
      if (value == maxFrequency) {
        mode.add(key);
      }
    });

    return mode;
  }

  // Calculates the standard deviation of a list of numbers.
  double calculateStandardDeviation(List<double> data) {
    if (data.length < 2) {
      return 0;
    }

    double mean = calculateMean(data);
    double variance = data.map((x) => pow(x - mean, 2)).reduce((a, b) => a + b) / (data.length - 1);
    return sqrt(variance);
  }

  // Performs a simple linear regression.
  Map<String, double> linearRegression(List<double> x, List<double> y) {
    if (x.length != y.length || x.isEmpty) {
      return {'slope': 0, 'intercept': 0};
    }

    double xMean = calculateMean(x);
    double yMean = calculateMean(y);

    double numerator = 0;
    double denominator = 0;

    for (int i = 0; i < x.length; i++) {
      numerator += (x[i] - xMean) * (y[i] - yMean);
      denominator += pow(x[i] - xMean, 2);
    }

    double slope = numerator / denominator;
    double intercept = yMean - slope * xMean;

    return {'slope': slope, 'intercept': intercept};
  }

  // Calculates the correlation between two lists of numbers.
  double calculateCorrelation(List<double> x, List<double> y) {
    if (x.length != y.length || x.isEmpty) {
      return 0;
    }

    double xMean = calculateMean(x);
    double yMean = calculateMean(y);

    double numerator = 0;
    double xStdDev = 0;
    double yStdDev = 0;

    for (int i = 0; i < x.length; i++) {
      numerator += (x[i] - xMean) * (y[i] - yMean);
      xStdDev += pow(x[i] - xMean, 2);
      yStdDev += pow(y[i] - yMean, 2);
    }

    return numerator / (sqrt(xStdDev) * sqrt(yStdDev));
  }

  // Monte Carlo Simulation for portfolio returns
  List<double> monteCarloSimulation({
    required double initialInvestment,
    required double expectedReturn,
    required double volatility,
    required int timePeriods,
    required int simulations,
  }) {
    return StatisticalModels.monteCarloSimulation(
      initialInvestment: initialInvestment,
      expectedReturn: expectedReturn,
      volatility: volatility,
      timePeriods: timePeriods,
      simulations: simulations,
    );
  }

  // Calculate Value at Risk (VaR)
  double calculateVaR({
    required List<double> returns,
    required double confidenceLevel,
  }) {
    return StatisticalModels.calculateVaR(
      returns: returns,
      confidenceLevel: confidenceLevel,
    );
  }

  // Calculate Sharpe Ratio
  double calculateSharpeRatio({
    required List<double> returns,
    required double riskFreeRate,
  }) {
    return StatisticalModels.calculateSharpeRatio(
      returns: returns,
      riskFreeRate: riskFreeRate,
    );
  }

  // Calculate Maximum Drawdown
  double calculateMaxDrawdown(List<double> portfolioValues) {
    return StatisticalModels.calculateMaxDrawdown(portfolioValues);
  }

  // Modern Portfolio Theory - Calculate portfolio return and risk
  Map<String, double> calculatePortfolioMetrics({
    required List<double> expectedReturns,
    required List<double> weights,
    required List<List<double>> covarianceMatrix,
  }) {
    return StatisticalModels.calculatePortfolioMetrics(
      expectedReturns: expectedReturns,
      weights: weights,
      covarianceMatrix: covarianceMatrix,
    );
  }

  // Calculate efficient frontier points
  List<Map<String, double>> calculateEfficientFrontier({
    required List<double> expectedReturns,
    required List<List<double>> covarianceMatrix,
    int points = 20,
  }) {
    return StatisticalModels.calculateEfficientFrontier(
      expectedReturns: expectedReturns,
      covarianceMatrix: covarianceMatrix,
      points: points,
    );
  }

  // Calculate diversification ratio
  double calculateDiversificationRatio({
    required List<double> weights,
    required List<double> volatilities,
    required double portfolioVolatility,
  }) {
    return StatisticalModels.calculateDiversificationRatio(
      weights: weights,
      volatilities: volatilities,
      portfolioVolatility: portfolioVolatility,
    );
  }

  // Simple ARIMA-like prediction (simplified version)
  List<double> predictWithARIMA({
    required List<double> data,
    required int forecastSteps,
  }) {
    return StatisticalModels.predictWithARIMA(
      data: data,
      forecastSteps: forecastSteps,
    );
  }
}
