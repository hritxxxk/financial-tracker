// lib/screens/predictive_analytics_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:wealthstats/services/statistical_service.dart';
import 'package:wealthstats/services/advanced_analytics_service.dart';
import 'package:wealthstats/models/transaction.dart';
import 'package:wealthstats/utils/formatter.dart';

class PredictiveAnalyticsScreen extends StatefulWidget {
  const PredictiveAnalyticsScreen({super.key});

  @override
  State<PredictiveAnalyticsScreen> createState() => _PredictiveAnalyticsScreenState();
}

class _PredictiveAnalyticsScreenState extends State<PredictiveAnalyticsScreen> {
  final StatisticalService _statisticalService = StatisticalService();
  final AdvancedAnalyticsService _advancedAnalyticsService = AdvancedAnalyticsService();
  
  List<double> _incomeData = [];
  List<double> _spendingData = [];
  List<double> _forecastData = [];
  List<double> _linearRegressionForecast = [];
  Map<String, List<double>> _bollingerBands = {};
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadAndCalculatePredictions();
  }
  
  void _loadAndCalculatePredictions() {
    final financeProvider = Provider.of<FinanceProvider>(context, listen: false);
    
    // Get income and spending data
    _incomeData = financeProvider.transactions
        .where((t) => t.type == 'income')
        .map((t) => t.amount)
        .toList();
        
    _spendingData = financeProvider.transactions
        .where((t) => t.type == 'expense')
        .map((t) => t.amount)
        .toList();
    
    // Generate forecasts
    if (_incomeData.isNotEmpty) {
      // ARIMA-like forecast
      _forecastData = _statisticalService.predictWithARIMA(
        data: _incomeData,
        forecastSteps: 12, // 12 months forecast
      );
      
      // Linear regression forecast
      List<double> xValues = List.generate(_incomeData.length, (index) => index.toDouble());
      _linearRegressionForecast = AdvancedAnalyticsService.linearRegressionForecast(
        xValues, 
        _incomeData, 
        12
      );
    }
    
    // Calculate Bollinger Bands
    if (_incomeData.isNotEmpty) {
      _bollingerBands = AdvancedAnalyticsService.calculateBollingerBands(_incomeData, 20, 2);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Predictive Analytics'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Income Forecast'),
            const SizedBox(height: 10),
            const Text(
              'Based on historical income patterns, here are predictions for the next 12 months:',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            
            // Forecast chart
            if (_incomeData.isNotEmpty)
              SizedBox(
                height: 300,
                child: _buildForecastChart(),
              )
            else
              const Center(
                child: Text('Not enough data for forecasting'),
              ),
            const SizedBox(height: 30),
            
            // Forecast table
            if (_forecastData.isNotEmpty)
              _buildForecastTable()
            else
              const SizedBox.shrink(),
            const SizedBox(height: 30),
            
            _buildSectionTitle('Risk Analysis'),
            const SizedBox(height: 10),
            const Text(
              'Bollinger Bands help identify potential price movements and volatility:',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            
            // Bollinger Bands chart
            if (_bollingerBands.isNotEmpty && _bollingerBands['middle']!.isNotEmpty)
              SizedBox(
                height: 300,
                child: _buildBollingerBandsChart(),
              )
            else
              const Center(
                child: Text('Not enough data for risk analysis'),
              ),
            const SizedBox(height: 30),
            
            _buildSectionTitle('Predictive Insights'),
            const SizedBox(height: 10),
            const Text(
              'AI-powered financial predictions:',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            
            // Insights
            _buildPredictiveInsights(),
          ],
        ),
      ),
    );
  }
  
  Widget _buildForecastChart() {
    // Combine historical and forecast data for charting
    List<FlSpot> historicalSpots = _incomeData.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value);
    }).toList();
    
    List<FlSpot> forecastSpots = _forecastData.asMap().entries.map((entry) {
      return FlSpot((_incomeData.length + entry.key).toDouble(), entry.value);
    }).toList();
    
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: true),
        titlesData: FlTitlesData(show: true),
        borderData: FlBorderData(show: true),
        minX: 0,
        maxX: (_incomeData.length + _forecastData.length - 1).toDouble(),
        minY: 0,
        maxY: _incomeData.isNotEmpty 
            ? (_incomeData + _forecastData).reduce((a, b) => a > b ? a : b) * 1.2
            : 1000,
        lineBarsData: [
          // Historical data
          LineChartBarData(
            spots: historicalSpots,
            isCurved: true,
            color: Colors.blue,
            barWidth: 3,
            belowBarData: BarAreaData(show: true, color: Colors.blue.withOpacity(0.3)),
            dotData: FlDotData(show: false),
          ),
          // Forecast data
          LineChartBarData(
            spots: forecastSpots,
            isCurved: true,
            color: Colors.orange,
            barWidth: 3,
            belowBarData: BarAreaData(show: true, color: Colors.orange.withOpacity(0.3)),
            dotData: FlDotData(show: false),
          ),
        ],
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            // Removed tooltipBgColor as it's not a valid parameter
          ),
        ),
      ),
    );
  }
  
  Widget _buildBollingerBandsChart() {
    if (_bollingerBands.isEmpty) return const SizedBox.shrink();
    
    List<double> middleBand = _bollingerBands['middle']!;
    List<double> upperBand = _bollingerBands['upper']!;
    List<double> lowerBand = _bollingerBands['lower']!;
    
    // Align data to match the length of middle band
    int offset = _incomeData.length - middleBand.length;
    List<double> alignedIncomeData = offset >= 0 
        ? _incomeData.sublist(offset) 
        : _incomeData;
    
    List<FlSpot> incomeSpots = alignedIncomeData.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value);
    }).toList();
    
    List<FlSpot> middleSpots = middleBand.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value);
    }).toList();
    
    List<FlSpot> upperSpots = upperBand.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value);
    }).toList();
    
    List<FlSpot> lowerSpots = lowerBand.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value);
    }).toList();
    
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: true),
        titlesData: FlTitlesData(show: true),
        borderData: FlBorderData(show: true),
        minX: 0,
        maxX: (middleBand.length - 1).toDouble(),
        minY: lowerBand.isNotEmpty 
            ? lowerBand.reduce((a, b) => a < b ? a : b) * 0.9
            : 0,
        maxY: upperBand.isNotEmpty 
            ? upperBand.reduce((a, b) => a > b ? a : b) * 1.1
            : 1000,
        lineBarsData: [
          // Income data
          LineChartBarData(
            spots: incomeSpots,
            isCurved: true,
            color: Colors.blue,
            barWidth: 3,
            dotData: FlDotData(show: false),
          ),
          // Middle band (SMA)
          LineChartBarData(
            spots: middleSpots,
            isCurved: true,
            color: Colors.grey,
            barWidth: 2,
            dashArray: [5, 5],
            dotData: FlDotData(show: false),
          ),
          // Upper band
          LineChartBarData(
            spots: upperSpots,
            isCurved: true,
            color: Colors.red,
            barWidth: 2,
            dotData: FlDotData(show: false),
          ),
          // Lower band
          LineChartBarData(
            spots: lowerSpots,
            isCurved: true,
            color: Colors.green,
            barWidth: 2,
            dotData: FlDotData(show: false),
          ),
        ],
      ),
    );
  }
  
  Widget _buildForecastTable() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '12-Month Income Forecast',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Table(
              columnWidths: const {
                0: FlexColumnWidth(1),
                1: FlexColumnWidth(2),
              },
              children: [
                const TableRow(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey,
                        width: 1,
                      ),
                    ),
                  ),
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Month',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Predicted Income',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                ..._forecastData.asMap().entries.map((entry) {
                  int month = entry.key + 1;
                  double income = entry.value;
                  return TableRow(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey.withOpacity(0.5),
                          width: 1,
                        ),
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text('Month $month'),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(Formatter.formatCurrency(income)),
                      ),
                    ],
                  );
                }).toList(),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildPredictiveInsights() {
    List<InsightItem> insights = [];
    
    // Forecast trend insight
    if (_forecastData.isNotEmpty) {
      double currentIncome = _incomeData.isNotEmpty ? _incomeData.last : 0;
      double forecastIncome = _forecastData.last;
      
      if (forecastIncome > currentIncome * 1.2) {
        insights.add(InsightItem(
          icon: Icons.trending_up,
          title: 'Strong Income Growth Predicted',
          description: 'Forecast indicates significant income growth over the next 12 months',
          color: Colors.green,
        ));
      } else if (forecastIncome > currentIncome) {
        insights.add(InsightItem(
          icon: Icons.trending_up,
          title: 'Moderate Income Growth Predicted',
          description: 'Forecast indicates steady income growth over the next 12 months',
          color: Colors.blue,
        ));
      } else if (forecastIncome < currentIncome * 0.8) {
        insights.add(InsightItem(
          icon: Icons.trending_down,
          title: 'Income Decline Predicted',
          description: 'Forecast indicates potential income decline. Consider diversifying income sources',
          color: Colors.red,
        ));
      } else {
        insights.add(InsightItem(
          icon: Icons.trending_flat,
          title: 'Stable Income Predicted',
          description: 'Income is expected to remain relatively stable over the next 12 months',
          color: Colors.orange,
        ));
      }
    }
    
    // Volatility insight
    if (_bollingerBands.isNotEmpty && _bollingerBands['upper']!.isNotEmpty) {
      List<double> upperBand = _bollingerBands['upper']!;
      List<double> lowerBand = _bollingerBands['lower']!;
      double avgBandWidth = 0;
      
      for (int i = 0; i < upperBand.length; i++) {
        avgBandWidth += (upperBand[i] - lowerBand[i]);
      }
      avgBandWidth /= upperBand.length;
      
      double volatility = avgBandWidth / (_incomeData.isNotEmpty 
          ? _incomeData.reduce((a, b) => a > b ? a : b) 
          : 1);
      
      if (volatility > 0.3) {
        insights.add(InsightItem(
          icon: Icons.flash_on,
          title: 'High Income Volatility',
          description: 'Income shows high variability. Consider building emergency funds',
          color: Colors.red,
        ));
      } else if (volatility > 0.15) {
        insights.add(InsightItem(
          icon: Icons.info,
          title: 'Moderate Income Volatility',
          description: 'Income shows moderate variability. Maintain adequate savings',
          color: Colors.orange,
        ));
      } else {
        insights.add(InsightItem(
          icon: Icons.shield,
          title: 'Low Income Volatility',
          description: 'Income is relatively stable. Good for financial planning',
          color: Colors.green,
        ));
      }
    }
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI-Powered Predictions',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            if (insights.isEmpty)
              const Text('Not enough data for predictions')
            else
              ...insights,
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
}

class InsightItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const InsightItem({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}