// lib/services/advanced_analytics_service.dart

import 'dart:math';
import 'package:wealthstats/models/transaction.dart';
import 'package:wealthstats/models/investment.dart';

class AdvancedAnalyticsService {
  // Exponential Moving Average
  static double calculateEMA(List<double> data, int period) {
    if (data.isEmpty) return 0;
    if (data.length < period) return data.last;
    
    double multiplier = 2.0 / (period + 1);
    double ema = data.take(period).reduce((a, b) => a + b) / period;
    
    for (int i = period; i < data.length; i++) {
      ema = (data[i] - ema) * multiplier + ema;
    }
    
    return ema;
  }
  
  // Relative Strength Index (RSI)
  static double calculateRSI(List<double> data, int period) {
    if (data.length <= period) return 50; // Neutral RSI
    
    double gains = 0;
    double losses = 0;
    
    // Calculate initial average gain and loss
    for (int i = 1; i <= period; i++) {
      double change = data[i] - data[i - 1];
      if (change > 0) {
        gains += change;
      } else {
        losses -= change; // Losses are positive values
      }
    }
    
    double avgGain = gains / period;
    double avgLoss = losses / period;
    
    // Calculate subsequent values using Wilder's smoothing method
    for (int i = period + 1; i < data.length; i++) {
      double change = data[i] - data[i - 1];
      if (change > 0) {
        avgGain = (avgGain * (period - 1) + change) / period;
        avgLoss = (avgLoss * (period - 1)) / period;
      } else {
        avgGain = (avgGain * (period - 1)) / period;
        avgLoss = (avgLoss * (period - 1) - change) / period; // change is negative
      }
    }
    
    if (avgLoss == 0) return 100; // No losses, RSI = 100
    double rs = avgGain / avgLoss;
    return 100 - (100 / (1 + rs));
  }
  
  // Bollinger Bands
  static Map<String, List<double>> calculateBollingerBands(
    List<double> data, 
    int period, 
    double stdDevMultiplier
  ) {
    if (data.length < period) {
      return {
        'middle': List.filled(data.length, 0),
        'upper': List.filled(data.length, 0),
        'lower': List.filled(data.length, 0),
      };
    }
    
    List<double> middleBand = [];
    List<double> upperBand = [];
    List<double> lowerBand = [];
    
    for (int i = period - 1; i < data.length; i++) {
      List<double> slice = data.sublist(i - period + 1, i + 1);
      double mean = slice.reduce((a, b) => a + b) / period;
      double variance = slice.map((x) => pow(x - mean, 2)).reduce((a, b) => a + b) / period;
      double stdDev = sqrt(variance);
      
      middleBand.add(mean);
      upperBand.add(mean + stdDevMultiplier * stdDev);
      lowerBand.add(mean - stdDevMultiplier * stdDev);
    }
    
    return {
      'middle': middleBand,
      'upper': upperBand,
      'lower': lowerBand,
    };
  }
  
  // Linear Regression Forecast
  static List<double> linearRegressionForecast(List<double> x, List<double> y, int forecastSteps) {
    if (x.length != y.length || x.isEmpty) {
      return List.filled(forecastSteps, y.isEmpty ? 0 : y.last);
    }
    
    double xMean = x.reduce((a, b) => a + b) / x.length;
    double yMean = y.reduce((a, b) => a + b) / y.length;
    
    double numerator = 0;
    double denominator = 0;
    
    for (int i = 0; i < x.length; i++) {
      numerator += (x[i] - xMean) * (y[i] - yMean);
      denominator += pow(x[i] - xMean, 2);
    }
    
    if (denominator == 0) {
      return List.filled(forecastSteps, y.last);
    }
    
    double slope = numerator / denominator;
    double intercept = yMean - slope * xMean;
    
    List<double> forecast = [];
    double lastX = x.last;
    
    for (int i = 1; i <= forecastSteps; i++) {
      forecast.add(slope * (lastX + i) + intercept);
    }
    
    return forecast;
  }
  
  // Seasonal Decomposition (simplified)
  static Map<String, List<double>> seasonalDecomposition(List<double> data, int seasonLength) {
    if (data.length < seasonLength * 2) {
      return {
        'trend': List.filled(data.length, 0),
        'seasonal': List.filled(data.length, 0),
        'residual': List.filled(data.length, 0),
      };
    }
    
    // Calculate trend using moving average
    List<double> trend = [];
    int window = seasonLength;
    
    for (int i = 0; i < data.length; i++) {
      int start = (i - window ~/ 2).clamp(0, data.length - 1);
      int end = (i + window ~/ 2).clamp(0, data.length - 1);
      double avg = data.sublist(start, end + 1).reduce((a, b) => a + b) / (end - start + 1);
      trend.add(avg);
    }
    
    // Calculate seasonal component
    List<double> seasonal = List.filled(data.length, 0);
    List<double> detrended = [];
    
    for (int i = 0; i < data.length; i++) {
      detrended.add(data[i] - trend[i]);
    }
    
    // Average seasonal pattern
    List<double> seasonalPattern = List.filled(seasonLength, 0);
    List<int> seasonalCounts = List.filled(seasonLength, 0);
    
    for (int i = 0; i < detrended.length; i++) {
      int seasonIndex = i % seasonLength;
      seasonalPattern[seasonIndex] += detrended[i];
      seasonalCounts[seasonIndex]++;
    }
    
    for (int i = 0; i < seasonLength; i++) {
      if (seasonalCounts[i] > 0) {
        seasonalPattern[i] /= seasonalCounts[i];
      }
    }
    
    // Apply seasonal pattern
    for (int i = 0; i < data.length; i++) {
      seasonal[i] = seasonalPattern[i % seasonLength];
    }
    
    // Calculate residual
    List<double> residual = [];
    for (int i = 0; i < data.length; i++) {
      residual.add(data[i] - trend[i] - seasonal[i]);
    }
    
    return {
      'trend': trend,
      'seasonal': seasonal,
      'residual': residual,
    };
  }
  
  // Calculate financial ratios
  static Map<String, double> calculateFinancialRatios({
    required List<Transaction> transactions,
    required List<Investment> investments,
  }) {
    // Calculate total income
    double totalIncome = transactions
        .where((t) => t.type == 'income')
        .map((t) => t.amount)
        .fold(0, (a, b) => a + b);
    
    // Calculate total expenses
    double totalExpenses = transactions
        .where((t) => t.type == 'expense')
        .map((t) => t.amount)
        .fold(0, (a, b) => a + b);
    
    // Calculate total investments value
    double totalInvestments = investments
        .map((i) => i.currentValue)
        .fold(0, (a, b) => a + b);
    
    // Calculate savings rate
    double savingsRate = totalIncome > 0 ? (totalIncome - totalExpenses) / totalIncome : 0;
    
    // Calculate investment to income ratio
    double investmentToIncomeRatio = totalIncome > 0 ? totalInvestments / totalIncome : 0;
    
    // Calculate debt to income ratio (assuming any negative transaction is debt)
    double totalDebt = transactions
        .where((t) => t.amount < 0)
        .map((t) => t.amount.abs())
        .fold(0, (a, b) => a + b);
    
    double debtToIncomeRatio = totalIncome > 0 ? totalDebt / totalIncome : 0;
    
    return {
      'savingsRate': savingsRate,
      'investmentToIncomeRatio': investmentToIncomeRatio,
      'debtToIncomeRatio': debtToIncomeRatio,
      'totalIncome': totalIncome,
      'totalExpenses': totalExpenses,
      'totalInvestments': totalInvestments,
      'totalDebt': totalDebt,
    };
  }
  
  // Risk assessment based on transaction patterns
  static Map<String, dynamic> assessFinancialRisk(List<Transaction> transactions) {
    if (transactions.isEmpty) {
      return {
        'riskScore': 0,
        'riskLevel': 'Low',
        'factors': [],
      };
    }
    
    // Categorize transactions by type
    Map<String, double> categoryTotals = {};
    double totalExpenses = 0;
    
    for (var transaction in transactions.where((t) => t.type == 'expense')) {
      totalExpenses += transaction.amount;
      if (categoryTotals.containsKey(transaction.category)) {
        categoryTotals[transaction.category] = 
            categoryTotals[transaction.category]! + transaction.amount;
      } else {
        categoryTotals[transaction.category] = transaction.amount;
      }
    }
    
    // Calculate risk factors
    List<String> riskFactors = [];
    double riskScore = 0;
    
    // High spending in risky categories
    const riskyCategories = ['Entertainment', 'Dining Out', 'Shopping'];
    double riskySpending = 0;
    for (var category in riskyCategories) {
      if (categoryTotals.containsKey(category)) {
        riskySpending += categoryTotals[category]!;
      }
    }
    
    if (totalExpenses > 0) {
      double riskySpendingRatio = riskySpending / totalExpenses;
      if (riskySpendingRatio > 0.3) {
        riskFactors.add('High discretionary spending');
        riskScore += 30;
      } else if (riskySpendingRatio > 0.2) {
        riskFactors.add('Moderate discretionary spending');
        riskScore += 15;
      }
    }
    
    // Volatility in monthly spending
    Map<String, double> monthlySpending = {};
    for (var transaction in transactions.where((t) => t.type == 'expense')) {
      String month = '${transaction.date.year}-${transaction.date.month.toString().padLeft(2, '0')}';
      if (monthlySpending.containsKey(month)) {
        monthlySpending[month] = monthlySpending[month]! + transaction.amount;
      } else {
        monthlySpending[month] = transaction.amount;
      }
    }
    
    if (monthlySpending.length > 1) {
      List<double> monthlyAmounts = monthlySpending.values.toList();
      double mean = monthlyAmounts.reduce((a, b) => a + b) / monthlyAmounts.length;
      double variance = monthlyAmounts.map((x) => pow(x - mean, 2)).reduce((a, b) => a + b) / monthlyAmounts.length;
      double stdDev = sqrt(variance);
      double coefficientOfVariation = mean > 0 ? stdDev / mean : 0;
      
      if (coefficientOfVariation > 0.5) {
        riskFactors.add('High spending volatility');
        riskScore += 25;
      } else if (coefficientOfVariation > 0.3) {
        riskFactors.add('Moderate spending volatility');
        riskScore += 10;
      }
    }
    
    // Determine risk level
    String riskLevel;
    if (riskScore >= 50) {
      riskLevel = 'High';
    } else if (riskScore >= 25) {
      riskLevel = 'Medium';
    } else {
      riskLevel = 'Low';
    }
    
    return {
      'riskScore': riskScore.clamp(0, 100),
      'riskLevel': riskLevel,
      'factors': riskFactors,
    };
  }
}