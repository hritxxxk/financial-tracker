// lib/screens/analytics_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:wealthstats/services/statistical_service.dart';
import 'package:wealthstats/services/advanced_analytics_service.dart';
import 'package:wealthstats/models/transaction.dart';
import 'package:wealthstats/models/investment.dart';
import 'package:wealthstats/utils/formatter.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  final StatisticalService _statisticalService = StatisticalService();
  final AdvancedAnalyticsService _advancedAnalyticsService = AdvancedAnalyticsService();

  List<double> _spendingData = [];
  List<double> _incomeData = [];
  List<double> _returnsData = [];
  
  double _meanSpending = 0;
  double _medianSpending = 0;
  List<double> _modeSpending = [];
  double _stdDevSpending = 0;

  double _meanIncome = 0;
  double _medianIncome = 0;
  List<double> _modeIncome = [];
  double _stdDevIncome = 0;

  Map<String, double> _spendingTrend = {};
  double _incomeSpendingCorrelation = 0;
  
  // New statistical metrics
  double _sharpeRatio = 0;
  double _valueAtRisk = 0;
  double _maxDrawdown = 0;
  List<Map<String, double>> _efficientFrontier = [];
  double _diversificationRatio = 0;
  List<double> _forecastData = [];
  
  // Advanced metrics
  double _ema = 0;
  double _rsi = 0;
  Map<String, List<double>> _bollingerBands = {};
  Map<String, double> _financialRatios = {};
  Map<String, dynamic> _riskAssessment = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadAndCalculateStatistics();
  }

  void _loadAndCalculateStatistics() {
    final financeProvider = Provider.of<FinanceProvider>(context);
    final List<Transaction> transactions = financeProvider.transactions;

    _spendingData = transactions
        .where((t) => t.type == 'expense')
        .map((t) => t.amount)
        .toList();
    _incomeData = transactions
        .where((t) => t.type == 'income')
        .map((t) => t.amount)
        .toList();

    // Ensure data is not empty before calculating statistics
    if (_spendingData.isNotEmpty) {
      _meanSpending = _statisticalService.calculateMean(_spendingData);
      _medianSpending = _statisticalService.calculateMedian(_spendingData);
      _modeSpending = _statisticalService.calculateMode(_spendingData);
      _stdDevSpending = _statisticalService.calculateStandardDeviation(_spendingData);
    } else {
      _meanSpending = 0;
      _medianSpending = 0;
      _modeSpending = [];
      _stdDevSpending = 0;
    }

    if (_incomeData.isNotEmpty) {
      _meanIncome = _statisticalService.calculateMean(_incomeData);
      _medianIncome = _statisticalService.calculateMedian(_incomeData);
      _modeIncome = _statisticalService.calculateMode(_incomeData);
      _stdDevIncome = _statisticalService.calculateStandardDeviation(_incomeData);
    } else {
      _meanIncome = 0;
      _medianIncome = 0;
      _modeIncome = [];
      _stdDevIncome = 0;
    }

    // Trend analysis requires at least 2 data points
    if (_spendingData.length >= 2) {
      List<double> xValues = List.generate(_spendingData.length, (index) => index.toDouble());
      _spendingTrend = _statisticalService.linearRegression(xValues, _spendingData);
    } else {
      _spendingTrend = {'slope': 0, 'intercept': 0};
    }

    // Correlation analysis requires both lists to have data
    if (_incomeData.isNotEmpty && _spendingData.isNotEmpty) {
      _incomeSpendingCorrelation = _statisticalService.calculateCorrelation(_incomeData, _spendingData);
    } else {
      _incomeSpendingCorrelation = 0;
    }
    
    // Calculate advanced statistical metrics
    _calculateAdvancedMetrics(financeProvider);
    
    // Calculate advanced analytics
    _calculateAdvancedAnalytics(financeProvider);
  }
  
  void _calculateAdvancedMetrics(FinanceProvider financeProvider) {
    // For returns data, we'll use a simplified approach
    // In a real app, you would calculate actual investment returns
    _returnsData = _incomeData.map((income) => income > 0 ? (income / 10000) : 0.0).toList().cast<double>();
    
    if (_returnsData.isNotEmpty) {
      // Calculate Sharpe Ratio (assuming 2% risk-free rate)
      _sharpeRatio = _statisticalService.calculateSharpeRatio(
        returns: _returnsData, 
        riskFreeRate: 0.02
      );
      
      // Calculate Value at Risk (95% confidence)
      _valueAtRisk = _statisticalService.calculateVaR(
        returns: _returnsData, 
        confidenceLevel: 0.95
      );
      
      // Calculate Maximum Drawdown
      List<double> cumulativeReturns = [];
      double cumulative = 1.0;
      for (double ret in _returnsData) {
        cumulative *= (1 + ret);
        cumulativeReturns.add(cumulative);
      }
      _maxDrawdown = _statisticalService.calculateMaxDrawdown(cumulativeReturns);
    }
    
    // Calculate Efficient Frontier (simplified)
    if (financeProvider.investments.isNotEmpty) {
      List<double> expectedReturns = financeProvider.investments.map((i) => i.gainLossPercentage / 100).toList();
      // Create a simple covariance matrix for demonstration
      List<List<double>> covarianceMatrix = List.generate(
        expectedReturns.length, 
        (i) => List.filled(expectedReturns.length, i == 0 ? 0.01 : 0.01 * (i + 1))
      );
      
      _efficientFrontier = _statisticalService.calculateEfficientFrontier(
        expectedReturns: expectedReturns,
        covarianceMatrix: covarianceMatrix,
      );
    }
    
    // Calculate Diversification Ratio (simplified)
    if (financeProvider.investments.isNotEmpty) {
      List<double> weights = List.filled(financeProvider.investments.length, 1.0 / financeProvider.investments.length);
      List<double> volatilities = financeProvider.investments.map((i) => i.gainLossPercentage / 100).toList();
      double portfolioVolatility = _returnsData.isNotEmpty ? _statisticalService.calculateStandardDeviation(_returnsData) : 0;
      
      _diversificationRatio = _statisticalService.calculateDiversificationRatio(
        weights: weights,
        volatilities: volatilities,
        portfolioVolatility: portfolioVolatility,
      );
    }
    
    // Forecast future data using ARIMA-like model
    if (_incomeData.isNotEmpty) {
      _forecastData = _statisticalService.predictWithARIMA(
        data: _incomeData,
        forecastSteps: 5,
      );
    }
  }
  
  void _calculateAdvancedAnalytics(FinanceProvider financeProvider) {
    // Calculate EMA (20-period)
    if (_incomeData.isNotEmpty) {
      _ema = AdvancedAnalyticsService.calculateEMA(_incomeData, 20);
    }
    
    // Calculate RSI (14-period)
    if (_incomeData.isNotEmpty) {
      _rsi = AdvancedAnalyticsService.calculateRSI(_incomeData, 14);
    }
    
    // Calculate Bollinger Bands
    if (_incomeData.isNotEmpty) {
      _bollingerBands = AdvancedAnalyticsService.calculateBollingerBands(_incomeData, 20, 2);
    }
    
    // Calculate financial ratios
    _financialRatios = AdvancedAnalyticsService.calculateFinancialRatios(
      transactions: financeProvider.transactions,
      investments: financeProvider.investments,
    );
    
    // Assess financial risk
    _riskAssessment = AdvancedAnalyticsService.assessFinancialRisk(financeProvider.transactions);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Analytics'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Spending Statistics'),
            _buildStatItem('Mean Spending', Formatter.formatCurrency(_meanSpending)),
            _buildStatItem('Median Spending', Formatter.formatCurrency(_medianSpending)),
            _buildStatItem('Mode Spending', _modeSpending.map((e) => Formatter.formatCurrency(e)).join(', ')),
            _buildStatItem('Standard Deviation', Formatter.formatCurrency(_stdDevSpending)),
            const SizedBox(height: 20),
            
            _buildSectionTitle('Income Statistics'),
            _buildStatItem('Mean Income', Formatter.formatCurrency(_meanIncome)),
            _buildStatItem('Median Income', Formatter.formatCurrency(_medianIncome)),
            _buildStatItem('Mode Income', _modeIncome.map((e) => Formatter.formatCurrency(e)).join(', ')),
            _buildStatItem('Standard Deviation', Formatter.formatCurrency(_stdDevIncome)),
            const SizedBox(height: 20),
            
            _buildSectionTitle('Trend Analysis (Spending)'),
            _buildStatItem('Trend Line', 'y = ${_spendingTrend['slope']!.toStringAsFixed(2)}x + ${_spendingTrend['intercept']!.toStringAsFixed(2)}'),
            const SizedBox(height: 20),
            
            _buildSectionTitle('Correlation Analysis'),
            _buildStatItem('Income-Spending Correlation', _incomeSpendingCorrelation.toStringAsFixed(2)),
            const SizedBox(height: 20),
            
            _buildSectionTitle('Risk Metrics'),
            _buildStatItem('Sharpe Ratio', _sharpeRatio.toStringAsFixed(2)),
            _buildStatItem('Value at Risk (95%)', Formatter.formatCurrency(_valueAtRisk)),
            _buildStatItem('Maximum Drawdown', '${(_maxDrawdown * 100).toStringAsFixed(2)}%'),
            const SizedBox(height: 20),
            
            _buildSectionTitle('Diversification Metrics'),
            _buildStatItem('Diversification Ratio', _diversificationRatio.toStringAsFixed(2)),
            const SizedBox(height: 20),
            
            _buildSectionTitle('Forecast (Next 5 periods)'),
            if (_forecastData.isNotEmpty)
              Column(
                children: _forecastData.asMap().entries.map((entry) {
                  return _buildStatItem('Period ${entry.key + 1}', Formatter.formatCurrency(entry.value));
                }).toList(),
              )
            else
              const Text('Not enough data for forecasting'),
            const SizedBox(height: 20),
            
            _buildSectionTitle('Efficient Frontier'),
            if (_efficientFrontier.isNotEmpty)
              SizedBox(
                height: 200,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _efficientFrontier.map((point) {
                      return Container(
                        width: 100,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.blue),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('${(point['return']! * 100).toStringAsFixed(2)}%', 
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text('${(point['risk']! * 100).toStringAsFixed(2)}%', 
                                style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              )
            else
              const Text('Not enough data for efficient frontier calculation'),
            const SizedBox(height: 20),
            
            _buildSectionTitle('Advanced Technical Indicators'),
            _buildStatItem('20-Period EMA', Formatter.formatCurrency(_ema)),
            _buildStatItem('14-Period RSI', _rsi.toStringAsFixed(2)),
            const SizedBox(height: 20),
            
            _buildSectionTitle('Financial Ratios'),
            _buildStatItem('Savings Rate', '${(_financialRatios['savingsRate']! * 100).toStringAsFixed(2)}%'),
            _buildStatItem('Investment/Income Ratio', '${(_financialRatios['investmentToIncomeRatio']! * 100).toStringAsFixed(2)}%'),
            _buildStatItem('Debt/Income Ratio', '${(_financialRatios['debtToIncomeRatio']! * 100).toStringAsFixed(2)}%'),
            const SizedBox(height: 20),
            
            _buildSectionTitle('Risk Assessment'),
            _buildStatItem('Risk Score', _riskAssessment['riskScore'].toStringAsFixed(0)),
            _buildStatItem('Risk Level', _riskAssessment['riskLevel']),
            if ((_riskAssessment['factors'] as List).isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Risk Factors:'),
                  ...(_riskAssessment['factors'] as List).map((factor) => 
                    Text('• $factor', style: const TextStyle(fontSize: 14)))
                ],
              ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall,
    );
  }
  
  Widget _buildStatItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(value),
        ],
      ),
    );
  }
}