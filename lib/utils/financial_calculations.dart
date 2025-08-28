import 'dart:math';

class FinancialCalculations {
  // Calculate Compound Annual Growth Rate (CAGR)
  static double calculateCAGR(double beginningValue, double endingValue, int years) {
    if (beginningValue <= 0 || years <= 0) return 0;
    return (pow(endingValue / beginningValue, 1 / years) - 1) * 100;
  }

  // Calculate Simple Interest
  static double calculateSimpleInterest(double principal, double rate, double time) {
    return principal * rate * time / 100;
  }

  // Calculate Compound Interest
  static double calculateCompoundInterest(double principal, double rate, double time, [int n = 1]) {
    return principal * (pow(1 + (rate / (n * 100)), n * time) - 1);
  }

  // Calculate EMI (Equated Monthly Installment)
  static double calculateEMI(double principal, double annualRate, int months) {
    if (months <= 0) return 0;
    double monthlyRate = annualRate / (12 * 100);
    return (principal * monthlyRate * pow(1 + monthlyRate, months)) /
        (pow(1 + monthlyRate, months) - 1);
  }

  // Calculate Future Value of SIP
  static double calculateSIPFutureValue(double monthlyInvestment, double annualRate, int months) {
    if (months <= 0) return 0;
    double monthlyRate = annualRate / (12 * 100);
    return monthlyInvestment * (pow(1 + monthlyRate, months) - 1) / monthlyRate * (1 + monthlyRate);
  }

  // Calculate required monthly SIP to reach a target amount
  static double calculateRequiredSIP(double targetAmount, double annualRate, int months) {
    if (months <= 0) return 0;
    double monthlyRate = annualRate / (12 * 100);
    return targetAmount * monthlyRate / (pow(1 + monthlyRate, months) - 1) / (1 + monthlyRate);
  }

  // Calculate inflation-adjusted value
  static double calculateInflationAdjustedValue(double presentValue, double inflationRate, int years) {
    return presentValue / pow(1 + inflationRate / 100, years);
  }

  // Calculate Net Present Value (NPV)
  static double calculateNPV(double initialInvestment, List<double> cashFlows, double discountRate) {
    double npv = -initialInvestment;
    for (int i = 0; i < cashFlows.length; i++) {
      npv += cashFlows[i] / pow(1 + discountRate / 100, i + 1);
    }
    return npv;
  }

  // Calculate Internal Rate of Return (IRR) - simplified version
  static double calculateIRR(double initialInvestment, List<double> cashFlows) {
    // This is a simplified implementation. For precise calculations, numerical methods are needed.
    double npv(double rate) {
      double value = -initialInvestment;
      for (int i = 0; i < cashFlows.length; i++) {
        value += cashFlows[i] / pow(1 + rate, i + 1);
      }
      return value;
    }

    // Simple bisection method to find IRR
    double low = -0.99;
    double high = 10.0;
    double epsilon = 0.0001;

    for (int i = 0; i < 1000; i++) {
      double mid = (low + high) / 2;
      double npvMid = npv(mid);
      
      if (npvMid.abs() < epsilon) {
        return mid * 100; // Convert to percentage
      }
      
      if (npvMid > 0) {
        low = mid;
      } else {
        high = mid;
      }
    }
    
    return ((low + high) / 2) * 100; // Convert to percentage
  }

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
    // Sort returns
    returns.sort();
    
    // Calculate percentile index
    int index = (returns.length * (1 - confidenceLevel)).toInt();
    
    // Return VaR (negative because it's a loss)
    return -returns[index];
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
}