import 'package:flutter/material.dart';
import 'package:wealthstats/widgets/statistical_chart_widget.dart';

class AnalyticsDashboard extends StatelessWidget {
  final Map<String, dynamic> analyticsData;

  const AnalyticsDashboard({super.key, required this.analyticsData});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Financial Analytics Dashboard',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          
          // Spending Trends Chart
          if (analyticsData['spendingTrend'] != null)
            StatisticalChartWidget(
              data: _formatTrendData(analyticsData['spendingTrend']),
              title: 'Spending Trends',
              type: ChartType.line,
            ),
          const SizedBox(height: 20),
          
          // Income vs Expenses Chart
          if (analyticsData['incomeExpenses'] != null)
            StatisticalChartWidget(
              data: _formatIncomeExpensesData(analyticsData['incomeExpenses']),
              title: 'Income vs Expenses',
              type: ChartType.bar,
            ),
          const SizedBox(height: 20),
          
          // Portfolio Allocation Chart
          if (analyticsData['portfolioAllocation'] != null)
            StatisticalChartWidget(
              data: _formatPortfolioData(analyticsData['portfolioAllocation']),
              title: 'Portfolio Allocation',
              type: ChartType.pie,
            ),
          const SizedBox(height: 20),
          
          // Risk Metrics
          if (analyticsData['riskMetrics'] != null)
            _buildRiskMetricsCard(analyticsData['riskMetrics']),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _formatTrendData(Map<String, dynamic> trendData) {
    // Format trend data for charting
    List<Map<String, dynamic>> formattedData = [];
    // This would be implemented based on your actual data structure
    return formattedData;
  }

  List<Map<String, dynamic>> _formatIncomeExpensesData(Map<String, dynamic> data) {
    return [
      {
        'label': 'Income',
        'value': data['income'] ?? 0,
        'color': Colors.green,
      },
      {
        'label': 'Expenses',
        'value': data['expenses'] ?? 0,
        'color': Colors.red,
      },
    ];
  }

  List<Map<String, dynamic>> _formatPortfolioData(Map<String, dynamic> data) {
    List<Map<String, dynamic>> formattedData = [];
    (data['allocations'] as List?)?.forEach((allocation) {
      formattedData.add({
        'label': allocation['name'] ?? '',
        'value': allocation['value'] ?? 0,
        'percentage': allocation['percentage'] ?? 0,
        'color': _getColorForCategory(allocation['name'] ?? ''),
      });
    });
    return formattedData;
  }

  Widget _buildRiskMetricsCard(Map<String, dynamic> riskMetrics) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Risk Metrics',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            _buildMetricItem('Sharpe Ratio', riskMetrics['sharpeRatio']?.toString() ?? 'N/A'),
            _buildMetricItem('Value at Risk', riskMetrics['valueAtRisk']?.toString() ?? 'N/A'),
            _buildMetricItem('Max Drawdown', riskMetrics['maxDrawdown']?.toString() ?? 'N/A'),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          Text(value),
        ],
      ),
    );
  }

  Color _getColorForCategory(String category) {
    final colorMap = {
      'Equity': Colors.blue,
      'Debt': Colors.green,
      'Gold': Colors.orange,
      'Real Estate': Colors.purple,
      'Cash': Colors.grey,
    };
    
    return colorMap[category] ?? Colors.blue;
  }
}