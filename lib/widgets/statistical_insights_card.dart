import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:wealthstats/services/statistical_service.dart';
import 'package:wealthstats/services/advanced_analytics_service.dart';
import 'package:wealthstats/utils/formatter.dart';

class StatisticalInsightsCard extends StatelessWidget {
  const StatisticalInsightsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, financeProvider, child) {
        final statisticalService = StatisticalService();
        final advancedAnalyticsService = AdvancedAnalyticsService();
        
        // Calculate spending and income data
        final spendingData = financeProvider.transactions
            .where((t) => t.type == 'expense')
            .map((t) => t.amount)
            .toList();
            
        final incomeData = financeProvider.transactions
            .where((t) => t.type == 'income')
            .map((t) => t.amount)
            .toList();
            
        // Calculate basic statistics
        final meanSpending = spendingData.isNotEmpty 
            ? statisticalService.calculateMean(spendingData) 
            : 0;
            
        final meanIncome = incomeData.isNotEmpty 
            ? statisticalService.calculateMean(incomeData) 
            : 0;
            
        final savingsRate = meanIncome > 0 
            ? ((meanIncome - meanSpending) / meanIncome) * 100 
            : 0;
            
        // Calculate investment statistics
        double totalInvestment = 0;
        double totalCurrentValue = 0;
        List<double> returns = [];
        
        for (var investment in financeProvider.investments) {
          totalInvestment += investment.investedAmount;
          totalCurrentValue += investment.currentValue;
          returns.add(investment.gainLossPercentage / 100);
        }
        
        final totalGainLoss = totalCurrentValue - totalInvestment;
        final gainLossPercentage = totalInvestment > 0 
            ? (totalGainLoss / totalInvestment) * 100 
            : 0;
            
        // Calculate risk metrics
        double sharpeRatio = 0;
        double valueAtRisk = 0;
        
        if (returns.isNotEmpty) {
          sharpeRatio = statisticalService.calculateSharpeRatio(
            returns: returns, 
            riskFreeRate: 0.02
          );
          
          valueAtRisk = statisticalService.calculateVaR(
            returns: returns, 
            confidenceLevel: 0.95
          );
        }
        
        // Advanced analytics
        double ema = 0;
        double rsi = 0;
        Map<String, double> financialRatios = {};
        Map<String, dynamic> riskAssessment = {};
        
        if (incomeData.isNotEmpty) {
          ema = AdvancedAnalyticsService.calculateEMA(incomeData, 20);
          rsi = AdvancedAnalyticsService.calculateRSI(incomeData, 14);
        }
        
        financialRatios = AdvancedAnalyticsService.calculateFinancialRatios(
          transactions: financeProvider.transactions,
          investments: financeProvider.investments,
        );
        
        riskAssessment = AdvancedAnalyticsService.assessFinancialRisk(financeProvider.transactions);
        
        // Generate insights
        List<InsightItem> insights = [];
        
        // Savings rate insight
        if (savingsRate > 30) {
          insights.add(InsightItem(
            icon: Icons.trending_up,
            title: 'Excellent Savings Rate',
            description: 'Your savings rate is above 30% - great financial discipline!',
            color: Colors.green,
          ));
        } else if (savingsRate > 15) {
          insights.add(InsightItem(
            icon: Icons.trending_up,
            title: 'Good Savings Rate',
            description: 'Your savings rate is healthy, consider increasing it slightly',
            color: Colors.blue,
          ));
        } else if (savingsRate > 0) {
          insights.add(InsightItem(
            icon: Icons.warning,
            title: 'Low Savings Rate',
            description: 'Try to reduce expenses or increase income to save more',
            color: Colors.orange,
          ));
        } else {
          insights.add(InsightItem(
            icon: Icons.error,
            title: 'Negative Savings',
            description: "You're spending more than earning. Review your expenses",
            color: Colors.red,
          ));
        }
        
        // Investment insight
        if (financeProvider.investments.isEmpty) {
          insights.add(InsightItem(
            icon: Icons.info,
            title: 'Start Investing',
            description: 'Consider starting to invest to build long-term wealth',
            color: Colors.blue,
          ));
        } else if (totalGainLoss > 0) {
          insights.add(InsightItem(
            icon: Icons.show_chart,
            title: 'Positive Investment Returns',
            description: 'Your investments are performing well with a ${Formatter.formatPercentage(gainLossPercentage.abs().toDouble())} gain',
            color: Colors.green,
          ));
        } else {
          insights.add(InsightItem(
            icon: Icons.show_chart,
            title: 'Investment Review Needed',
            description: 'Your investments are down ${Formatter.formatPercentage(gainLossPercentage.abs().toDouble())}. Consider rebalancing',
            color: Colors.orange,
          ));
        }
        
        // Risk insight
        if (sharpeRatio > 1) {
          insights.add(InsightItem(
            icon: Icons.shield,
            title: 'Good Risk-Adjusted Returns',
            description: 'Your portfolio has a strong Sharpe Ratio of ${sharpeRatio.toStringAsFixed(2)}',
            color: Colors.green,
          ));
        } else if (sharpeRatio > 0) {
          insights.add(InsightItem(
            icon: Icons.shield,
            title: 'Moderate Risk-Adjusted Returns',
            description: 'Your portfolio Sharpe Ratio is ${sharpeRatio.toStringAsFixed(2)}. Could be improved',
            color: Colors.blue,
          ));
        } else {
          insights.add(InsightItem(
            icon: Icons.warning,
            title: 'Poor Risk-Adjusted Returns',
            description: 'Your portfolio has a negative Sharpe Ratio. Review your investments',
            color: Colors.red,
          ));
        }
        
        // Advanced insights
        if (ema > 0 && incomeData.isNotEmpty) {
          double currentIncome = incomeData.last;
          if (currentIncome > ema) {
            insights.add(InsightItem(
              icon: Icons.trending_up,
              title: 'Income Trending Up',
              description: 'Your income is above the 20-period moving average',
              color: Colors.green,
            ));
          } else {
            insights.add(InsightItem(
              icon: Icons.trending_down,
              title: 'Income Trending Down',
              description: 'Your income is below the 20-period moving average',
              color: Colors.orange,
            ));
          }
        }
        
        if (rsi > 0) {
          if (rsi > 70) {
            insights.add(InsightItem(
              icon: Icons.flash_on,
              title: 'Overbought Condition',
              description: 'RSI indicates potential overbought condition (' + rsi.toStringAsFixed(0) + ')',
              color: Colors.red,
            ));
          } else if (rsi < 30) {
            insights.add(InsightItem(
              icon: Icons.flash_off,
              title: 'Oversold Condition',
              description: 'RSI indicates potential oversold condition (' + rsi.toStringAsFixed(0) + ')',
              color: Colors.green,
            ));
          }
        }
        
        // Financial ratio insights
        double debtToIncomeRatio = financialRatios['debtToIncomeRatio'] ?? 0;
        if (debtToIncomeRatio > 0.4) {
          insights.add(InsightItem(
            icon: Icons.money_off,
            title: 'High Debt-to-Income Ratio',
            description: 'Your debt-to-income ratio is high (' + (debtToIncomeRatio * 100).toStringAsFixed(1) + '%)',
            color: Colors.red,
          ));
        }
        
        // Risk assessment insights
        String riskLevel = riskAssessment['riskLevel'] ?? 'Low';
        if (riskLevel == 'High') {
          insights.add(InsightItem(
            icon: Icons.warning_amber,
            title: 'High Financial Risk',
            description: 'Your spending patterns indicate high financial risk',
            color: Colors.red,
          ));
        } else if (riskLevel == 'Medium') {
          insights.add(InsightItem(
            icon: Icons.info,
            title: 'Moderate Financial Risk',
            description: 'Your spending patterns indicate moderate financial risk',
            color: Colors.orange,
          ));
        }

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Statistical Insights',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Based on your financial data:',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 15),
                if (insights.isEmpty)
                  const InsightItem(
                    icon: Icons.analytics,
                    title: 'No Data Yet',
                    description: 'Add transactions to see personalized insights',
                    color: Colors.grey,
                  )
                else
                  ...insights,
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Navigate to full analytics screen
                    },
                    icon: const Icon(Icons.analytics),
                    label: const Text('View Detailed Analytics'),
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