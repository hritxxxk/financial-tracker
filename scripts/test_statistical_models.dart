import 'dart:math';
import 'package:wealthstats/services/statistical_models.dart';

void main() {
  print('Testing Statistical Models');
  
  // Test Monte Carlo Simulation
  print('\n1. Testing Monte Carlo Simulation');
  final mcResults = StatisticalModels.monteCarloSimulation(
    initialInvestment: 10000,
    expectedReturn: 0.08,
    volatility: 0.15,
    timePeriods: 10,
    simulations: 1000,
  );
  print('Monte Carlo Simulation completed with ${mcResults.length} simulations');
  print('Average final value: ${mcResults.reduce((a, b) => a + b) / mcResults.length}');
  
  // Test VaR
  print('\n2. Testing Value at Risk (VaR)');
  final returns = List.generate(1000, (_) => (Random().nextDouble() - 0.5) / 10);
  final var95 = StatisticalModels.calculateVaR(returns: returns, confidenceLevel: 0.95);
  print('95% VaR: ${var95.toStringAsFixed(4)}');
  
  // Test Sharpe Ratio
  print('\n3. Testing Sharpe Ratio');
  final sharpeRatio = StatisticalModels.calculateSharpeRatio(returns: returns, riskFreeRate: 0.02);
  print('Sharpe Ratio: ${sharpeRatio.toStringAsFixed(4)}');
  
  // Test Max Drawdown
  print('\n4. Testing Maximum Drawdown');
  final portfolioValues = [100.0, 120.0, 110.0, 130.0, 125.0, 140.0, 135.0, 150.0];
  final maxDrawdown = StatisticalModels.calculateMaxDrawdown(portfolioValues);
  print('Maximum Drawdown: ${(maxDrawdown * 100).toStringAsFixed(2)}%');
  
  // Test Portfolio Metrics
  print('\n5. Testing Portfolio Metrics');
  final expectedReturns = [0.1, 0.15, 0.12];
  final weights = [0.4, 0.3, 0.3];
  final covarianceMatrix = [
    [0.04, 0.01, 0.02],
    [0.01, 0.09, 0.03],
    [0.02, 0.03, 0.16],
  ];
  
  final metrics = StatisticalModels.calculatePortfolioMetrics(
    expectedReturns: expectedReturns,
    weights: weights,
    covarianceMatrix: covarianceMatrix,
  );
  print('Portfolio Return: ${(metrics['return']! * 100).toStringAsFixed(2)}%');
  print('Portfolio Risk: ${(metrics['risk']! * 100).toStringAsFixed(2)}%');
  
  // Test Efficient Frontier
  print('\n6. Testing Efficient Frontier');
  final frontier = StatisticalModels.calculateEfficientFrontier(
    expectedReturns: expectedReturns,
    covarianceMatrix: covarianceMatrix,
    points: 5,
  );
  print('Efficient Frontier Points: ${frontier.length}');
  for (var i = 0; i < frontier.length; i++) {
    print('  Point ${i + 1}: Return=${(frontier[i]['return']! * 100).toStringAsFixed(2)}%, Risk=${(frontier[i]['risk']! * 100).toStringAsFixed(2)}%');
  }
  
  // Test Diversification Ratio
  print('\n7. Testing Diversification Ratio');
  final diversificationRatio = StatisticalModels.calculateDiversificationRatio(
    weights: weights,
    volatilities: [0.2, 0.3, 0.4],
    portfolioVolatility: 0.25,
  );
  print('Diversification Ratio: ${diversificationRatio.toStringAsFixed(4)}');
  
  // Test ARIMA Prediction
  print('\n8. Testing ARIMA Prediction');
  final data = [100.0, 105.0, 110.0, 115.0, 120.0];
  final forecast = StatisticalModels.predictWithARIMA(
    data: data,
    forecastSteps: 3,
  );
  print('Forecast: ${forecast.map((x) => x.toStringAsFixed(2)).join(', ')}');
  
  print('\nAll tests completed successfully!');
}