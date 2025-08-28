import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:wealthstats/utils/formatter.dart';

class PortfolioPieChart extends StatelessWidget {
  final List<Map<String, dynamic>> portfolioData;

  const PortfolioPieChart({super.key, required this.portfolioData});

  double get totalValue =>
      portfolioData.fold(0.0, (sum, item) => sum + (item['value'] as double));

  List<PieChartSectionData> get sections {
    final List<PieChartSectionData> result = [];

    for (int i = 0; i < portfolioData.length; i++) {
      final item = portfolioData[i];
      final percentage = totalValue > 0 ? ((item['value'] as double) / totalValue) * 100 : 0;

      result.add(
        PieChartSectionData(
          color: item['color'] as Color,
          value: percentage.toDouble(), // Ensure it's a double
          title: '${percentage.toStringAsFixed(1)}%',
          radius: 50,
          titleStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Portfolio Allocation',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            if (sections.isEmpty)
              const Center(
                child: Text(
                  'No investments yet',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              )
            else
              Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: PieChart(
                            PieChartData(
                              sections: sections,
                              centerSpaceRadius: 40,
                              sectionsSpace: 2,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: portfolioData.map((item) {
                            final percentage = totalValue > 0
                                ? ((item['value'] as double) / totalValue) * 100
                                : 0;
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Row(
                                children: [
                                  Container(
                                    width: 12,
                                    height: 12,
                                    color: item['color'] as Color,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      item['name'] as String,
                                      style: const TextStyle(
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${percentage.toStringAsFixed(1)}%',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildPortfolioStats(),
                ],
              ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildPortfolioStats() {
    // Calculate diversification metrics
    int categoryCount = portfolioData.length;
    double maxAllocation = 0;
    String largestCategory = '';
    
    for (var item in portfolioData) {
      final percentage = totalValue > 0 ? ((item['value'] as double) / totalValue) * 100 : 0;
      if (percentage > maxAllocation) {
        maxAllocation = percentage.toDouble();
        largestCategory = item['name'] as String;
      }
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Portfolio Insights',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        _StatRow(
          label: 'Total Value',
          value: Formatter.formatCurrency(totalValue),
        ),
        _StatRow(
          label: 'Categories',
          value: categoryCount.toString(),
        ),
        _StatRow(
          label: 'Largest Allocation',
          value: '$largestCategory (${maxAllocation.toStringAsFixed(1)}%)',
        ),
        const SizedBox(height: 10),
        if (categoryCount > 1)
          LinearProgressIndicator(
            value: (100 - maxAllocation) / 100,
            backgroundColor: Colors.grey[300],
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
          )
        else
          const LinearProgressIndicator(
            value: 0.2,
            backgroundColor: Colors.grey,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
          ),
        const SizedBox(height: 5),
        Text(
          categoryCount > 1 
              ? 'Diversification: Good' 
              : 'Diversification: Needs improvement',
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;

  const _StatRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}