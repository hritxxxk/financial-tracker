import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/auth_provider.dart';
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:wealthstats/services/gemini_service.dart';
import 'package:wealthstats/services/statistical_service.dart';
import 'package:wealthstats/models/advice.dart';
import 'package:wealthstats/models/investment.dart';
import 'package:wealthstats/utils/formatter.dart';

class AdvisorScreen extends StatefulWidget {
  const AdvisorScreen({super.key});

  @override
  State<AdvisorScreen> createState() => _AdvisorScreenState();
}

class _AdvisorScreenState extends State<AdvisorScreen> {
  bool _isLoading = false;
  Advice? _advice;
  String _error = '';
  Map<String, dynamic>? _statisticalAnalysis;

  Future<void> _getAdvice() async {
    setState(() {
      _isLoading = true;
      _advice = null;
      _error = '';
      _statisticalAnalysis = null;
    });

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final financeProvider = Provider.of<FinanceProvider>(context, listen: false);
      
      if (authProvider.userProfile == null) {
        throw Exception('User profile not found');
      }

      // Calculate statistical analysis
      final statisticalAnalysis = _calculateStatisticalAnalysis(financeProvider);
      
      // Get AI advice
      final advice = await GeminiService.getInvestmentAdvice(
        age: authProvider.userProfile!.age,
        riskProfile: authProvider.userProfile!.riskProfile,
        incomeRange: authProvider.userProfile!.incomeRange,
        location: authProvider.userProfile!.location,
        isNRI: authProvider.userProfile!.isNRI,
      );

      setState(() {
        _advice = advice;
        _statisticalAnalysis = statisticalAnalysis;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to get advice: ${e.toString()}';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
  
  Map<String, dynamic> _calculateStatisticalAnalysis(FinanceProvider financeProvider) {
    final statisticalService = StatisticalService();
    
    // Calculate portfolio metrics
    double totalInvestment = 0;
    double totalCurrentValue = 0;
    List<double> returns = [];
    
    for (var investment in financeProvider.investments) {
      totalInvestment += investment.investedAmount;
      totalCurrentValue += investment.currentValue;
      returns.add(investment.gainLossPercentage / 100);
    }
    
    // Calculate Sharpe Ratio (assuming 2% risk-free rate)
    double sharpeRatio = 0;
    if (returns.isNotEmpty) {
      sharpeRatio = statisticalService.calculateSharpeRatio(
        returns: returns, 
        riskFreeRate: 0.02
      );
    }
    
    // Calculate Value at Risk (95% confidence)
    double valueAtRisk = 0;
    if (returns.isNotEmpty) {
      valueAtRisk = statisticalService.calculateVaR(
        returns: returns, 
        confidenceLevel: 0.95
      );
    }
    
    // Calculate Maximum Drawdown
    double maxDrawdown = 0;
    if (returns.isNotEmpty) {
      List<double> cumulativeReturns = [];
      double cumulative = 1.0;
      for (double ret in returns) {
        cumulative *= (1 + ret);
        cumulativeReturns.add(cumulative);
      }
      maxDrawdown = statisticalService.calculateMaxDrawdown(cumulativeReturns);
    }
    
    // Calculate diversification metrics
    double diversificationRatio = 0;
    if (financeProvider.investments.isNotEmpty) {
      List<double> weights = List.filled(financeProvider.investments.length, 1.0 / financeProvider.investments.length);
      List<double> volatilities = financeProvider.investments.map((i) => i.gainLossPercentage / 100).toList();
      
      diversificationRatio = statisticalService.calculateDiversificationRatio(
        weights: weights,
        volatilities: volatilities,
        portfolioVolatility: returns.isNotEmpty ? statisticalService.calculateStandardDeviation(returns) : 0,
      );
    }
    
    return {
      'totalInvestment': totalInvestment,
      'totalCurrentValue': totalCurrentValue,
      'totalGainLoss': totalCurrentValue - totalInvestment,
      'sharpeRatio': sharpeRatio,
      'valueAtRisk': valueAtRisk,
      'maxDrawdown': maxDrawdown,
      'diversificationRatio': diversificationRatio,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistical Advisor'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI-Powered Statistical Advice',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Get personalized investment recommendations based on advanced statistical analysis',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: _isLoading ? null : _getAdvice,
                icon: const Icon(Icons.auto_graph),
                label: const Text('Get Statistical Advice'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            if (_isLoading)
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 20),
                    Text('Generating your personalized statistical advice...'),
                  ],
                ),
              )
            else if (_error.isNotEmpty)
              Card(
                color: Theme.of(context).colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    _error,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              )
            else if (_advice != null && _statisticalAnalysis != null)
              _FullAdviceDisplay(advice: _advice!, statisticalAnalysis: _statisticalAnalysis!)
            else
              const _WelcomeMessage(),
          ],
        ),
      ),
    );
  }
}

class _WelcomeMessage extends StatelessWidget {
  const _WelcomeMessage();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            children: [
              Icon(
                Icons.lightbulb_outline,
                size: 50,
                color: Colors.blue,
              ),
              SizedBox(height: 20),
              Text(
                'Advanced Statistical Financial Advice',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Click the button above to get AI-powered investment recommendations based on statistical analysis of your profile and market data.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),
        const Text(
          'How it works:',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        const _FeatureItem(
          icon: Icons.calculate,
          title: 'Statistical Analysis',
          description:
              'We apply Monte Carlo simulations and Modern Portfolio Theory to optimize your investments.',
        ),
        const _FeatureItem(
          icon: Icons.bar_chart,
          title: 'Risk Assessment',
          description:
              'Calculate Value at Risk (VaR), Sharpe Ratio, and other key risk metrics for your portfolio.',
        ),
        const _FeatureItem(
          icon: Icons.trending_up,
          title: 'Predictive Modeling',
          description:
              'Use ARIMA and regression analysis to forecast potential investment outcomes.',
        ),
      ],
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.grey,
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

class _FullAdviceDisplay extends StatelessWidget {
  final Advice advice;
  final Map<String, dynamic> statisticalAnalysis;

  const _FullAdviceDisplay({required this.advice, required this.statisticalAnalysis});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildStatisticalSummary(),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your Statistical Investment Plan',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(advice.introduction),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Statistical Asset Allocation',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _AssetAllocationItem(
                  title: 'Equities',
                  value: advice.assetAllocation.equities,
                  color: Colors.blue,
                ),
                const SizedBox(height: 10),
                _AssetAllocationItem(
                  title: 'Debt',
                  value: advice.assetAllocation.debt,
                  color: Colors.green,
                ),
                const SizedBox(height: 10),
                _AssetAllocationItem(
                  title: 'Gold',
                  value: advice.assetAllocation.gold,
                  color: Colors.orange,
                ),
                const SizedBox(height: 10),
                _AssetAllocationItem(
                  title: 'Other',
                  value: advice.assetAllocation.other,
                  color: Colors.purple,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Statistical Recommendations',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Equity Suggestions',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                ...advice.specificRecommendations.equities
                    .map((item) => _RecommendationItem(item: item))
                    .toList(),
                const SizedBox(height: 20),
                const Text(
                  'Debt Suggestions',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                ...advice.specificRecommendations.debt
                    .map((item) => _RecommendationItem(item: item))
                    .toList(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Statistical Rationale',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(advice.rationale),
          ),
        ),
        const SizedBox(height: 20),
        Card(
          color: Colors.grey.withOpacity(0.2),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              advice.disclaimer,
              style: const TextStyle(
                fontStyle: FontStyle.italic,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildStatisticalSummary() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Portfolio Analysis',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            _StatItem(
              label: 'Total Investment',
              value: Formatter.formatCurrency(statisticalAnalysis['totalInvestment']),
            ),
            _StatItem(
              label: 'Current Value',
              value: Formatter.formatCurrency(statisticalAnalysis['totalCurrentValue']),
            ),
            _StatItem(
              label: 'Total Gain/Loss',
              value: Formatter.formatCurrency(statisticalAnalysis['totalGainLoss']),
              isPositive: statisticalAnalysis['totalGainLoss'] >= 0,
            ),
            const SizedBox(height: 10),
            const Text(
              'Risk Metrics',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            _StatItem(
              label: 'Sharpe Ratio',
              value: statisticalAnalysis['sharpeRatio'].toStringAsFixed(2),
            ),
            _StatItem(
              label: 'Value at Risk (95%)',
              value: Formatter.formatCurrency(statisticalAnalysis['valueAtRisk']),
            ),
            _StatItem(
              label: 'Max Drawdown',
              value: '${(statisticalAnalysis['maxDrawdown'] * 100).toStringAsFixed(2)}%',
            ),
            _StatItem(
              label: 'Diversification Ratio',
              value: statisticalAnalysis['diversificationRatio'].toStringAsFixed(2),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final bool? isPositive;

  const _StatItem({
    required this.label,
    required this.value,
    this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    Color? valueColor;
    if (isPositive != null) {
      valueColor = isPositive! ? Colors.green : Colors.red;
    }
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _AssetAllocationItem extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _AssetAllocationItem({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          color: color,
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _RecommendationItem extends StatelessWidget {
  final String item;

  const _RecommendationItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 16,
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(item)),
        ],
      ),
    );
  }
}