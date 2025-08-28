// lib/widgets/predictive_insights_card.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:wealthstats/services/statistical_service.dart';
import 'package:wealthstats/services/advanced_analytics_service.dart';
import 'package:wealthstats/utils/formatter.dart';

class PredictiveInsightsCard extends StatelessWidget {
  const PredictiveInsightsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, financeProvider, child) {
        final statisticalService = StatisticalService();
        final advancedAnalyticsService = AdvancedAnalyticsService();
        
        // Calculate income data
        final incomeData = financeProvider.transactions
            .where((t) => t.type == 'income')
            .map((t) => t.amount)
            .toList();
            
        // Calculate spending data
        final spendingData = financeProvider.transactions
            .where((t) => t.type == 'expense')
            .map((t) => t.amount)
            .toList();
            
        // Generate forecasts
        List<double> incomeForecast = [];
        List<double> spendingForecast = [];
        
        if (incomeData.isNotEmpty) {
          incomeForecast = statisticalService.predictWithARIMA(
            data: incomeData,
            forecastSteps: 3, // 3 month forecast
          );
        }
        
        if (spendingData.isNotEmpty) {
          spendingForecast = statisticalService.predictWithARIMA(
            data: spendingData,
            forecastSteps: 3, // 3 month forecast
          );
        }
        
        // Calculate savings forecast
        double currentSavings = 0;
        if (incomeData.isNotEmpty && spendingData.isNotEmpty) {
          double avgIncome = incomeData.reduce((a, b) => a + b) / incomeData.length;
          double avgSpending = spendingData.reduce((a, b) => a + b) / spendingData.length;
          currentSavings = avgIncome - avgSpending;
        }
        
        // Predictive insights
        List<InsightItem> insights = [];
        
        if (incomeForecast.isNotEmpty && spendingForecast.isNotEmpty) {
          double forecastedSavings = incomeForecast.first - spendingForecast.first;
          
          if (forecastedSavings > currentSavings * 1.2) {
            insights.add(InsightItem(
              icon: Icons.trending_up,
              title: 'Financial Growth Ahead',
              description: 'Forecast shows strong improvement in your financial position',
              color: Colors.green,
            ));
          } else if (forecastedSavings > currentSavings) {
            insights.add(InsightItem(
              icon: Icons.trending_up,
              title: 'Steady Financial Growth',
              description: 'Your financial position is expected to improve gradually',
              color: Colors.blue,
            ));
          } else if (forecastedSavings < currentSavings * 0.8) {
            insights.add(InsightItem(
              icon: Icons.trending_down,
              title: 'Financial Challenge Ahead',
              description: 'Forecast indicates potential financial difficulties. Review spending',
              color: Colors.red,
            ));
          } else {
            insights.add(InsightItem(
              icon: Icons.trending_flat,
              title: 'Stable Financial Outlook',
              description: 'Your finances are expected to remain stable',
              color: Colors.orange,
            ));
          }
        }
        
        // Risk insights
        if (incomeData.isNotEmpty) {
          double rsi = AdvancedAnalyticsService.calculateRSI(incomeData, 14);
          
          if (rsi > 70) {
            insights.add(InsightItem(
              icon: Icons.flash_on,
              title: 'Income Volatility High',
              description: 'Income shows high variability. Consider diversifying sources',
              color: Colors.red,
            ));
          } else if (rsi < 30) {
            insights.add(InsightItem(
              icon: Icons.flash_off,
              title: 'Income Stability',
              description: 'Income is relatively stable, providing good foundation',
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
                  'Predictive Insights',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'What AI predicts for your finances:',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 15),
                if (insights.isEmpty)
                  const InsightItem(
                    icon: Icons.auto_graph,
                    title: 'No Data Yet',
                    description: 'Add more transactions to see predictive insights',
                    color: Colors.grey,
                  )
                else
                  ...insights,
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Navigate to full predictive analytics screen
                    },
                    icon: const Icon(Icons.auto_graph),
                    label: const Text('View Full Forecast'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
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