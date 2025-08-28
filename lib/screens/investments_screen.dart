import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:wealthstats/utils/formatter.dart';
import 'package:wealthstats/models/investment.dart';

class InvestmentsScreen extends StatefulWidget {
  const InvestmentsScreen({super.key});

  @override
  State<InvestmentsScreen> createState() => _InvestmentsScreenState();
}

class _InvestmentsScreenState extends State<InvestmentsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Investments'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // Navigate to add investment screen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddInvestmentScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: const _InvestmentsList(),
    );
  }
}

class _InvestmentsList extends StatelessWidget {
  const _InvestmentsList();

  @override
  Widget build(BuildContext context) {
    final financeProvider = Provider.of<FinanceProvider>(context);

    return RefreshIndicator(
      onRefresh: () async {
        // In a real implementation, this would fetch from a data source
        // For now, we'll just trigger a rebuild
        financeProvider.notifyListeners();
      },
      child: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: financeProvider.investments.length,
            itemBuilder: (context, index) {
              final investment = financeProvider.investments[index];
              final isPositive = investment.gainLoss >= 0;
              final color = isPositive ? Colors.green : Colors.red;

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              investment.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            Formatter.formatCurrency(investment.currentValue),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            investment.type,
                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              investment.category,
                              style: const TextStyle(
                                color: Colors.blue,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Invested',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                Formatter.formatCurrency(investment.investedAmount),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                isPositive ? 'Gain' : 'Loss',
                                style: TextStyle(
                                  color: color,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                '${isPositive ? '+' : ''}${Formatter.formatCurrency(investment.gainLoss)} (${Formatter.formatPercentage(investment.gainLossPercentage)})',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: color,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: investment.investedAmount > 0
                            ? (investment.currentValue / investment.investedAmount)
                                .clamp(0.0, 2.0)
                            : 0,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          isPositive ? Colors.green : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          if (financeProvider.isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}

class AddInvestmentScreen extends StatefulWidget {
  const AddInvestmentScreen({super.key});

  @override
  State<AddInvestmentScreen> createState() => _AddInvestmentScreenState();
}

class _AddInvestmentScreenState extends State<AddInvestmentScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late String _type = 'mutual_fund';
  late String _category = 'equity';
  late double _units;
  late double _avgPrice;
  late double _currentPrice;
  late double _investedAmount;
  late double _currentValue;
  late double _sipAmount = 0;
  late bool _isSIP = false;
  late DateTime _purchaseDate = DateTime.now();

  final List<String> _types = [
    'mutual_fund',
    'stock',
    'gold',
    'ppf',
    'nps',
    'fd',
    'rd',
    'other',
  ];

  final List<String> _categories = [
    'equity',
    'debt',
    'gold',
    'international',
    'hybrid',
  ];

  Future<void> _saveInvestment() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      // Calculate derived values
      final gainLoss = _currentValue - _investedAmount;
      final gainLossPercentage = _investedAmount > 0 ? (gainLoss / _investedAmount) * 100 : 0;
      
      final financeProvider = Provider.of<FinanceProvider>(context, listen: false);
      
      final success = await financeProvider.addInvestment(
        userId: 'user1', // In a real app, this would be the actual user ID
        name: _name,
        type: _type,
        units: _units,
        avgPrice: _avgPrice,
        currentPrice: _currentPrice,
        investedAmount: _investedAmount,
        currentValue: _currentValue,
        gainLoss: gainLoss,
        gainLossPercentage: gainLossPercentage,
        category: _category,
        purchaseDate: _purchaseDate,
        isSIP: _isSIP,
        sipAmount: _sipAmount,
      );
      
      if (success) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Investment saved successfully')),
          );
          
          Navigator.pop(context);
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(financeProvider.errorMessage ?? 'Failed to save investment')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final financeProvider = Provider.of<FinanceProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Investment'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: financeProvider.isLoading ? null : _saveInvestment,
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  if (financeProvider.errorMessage != null)
                    Card(
                      color: Theme.of(context).colorScheme.errorContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          financeProvider.errorMessage!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onErrorContainer,
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Investment Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter an investment name';
                      }
                      return null;
                    },
                    onSaved: (value) => _name = value!,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _type,
                    decoration: const InputDecoration(
                      labelText: 'Investment Type',
                      border: OutlineInputBorder(),
                    ),
                    items: _types
                        .map((type) => DropdownMenuItem(
                              value: type,
                              child: Text(_formatInvestmentType(type)),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _type = value!;
                      });
                    },
                    onSaved: (value) => _type = value!,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _category,
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(),
                    ),
                    items: _categories
                        .map((category) => DropdownMenuItem(
                              value: category,
                              child: Text(_formatCategory(category)),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _category = value!;
                      });
                    },
                    onSaved: (value) => _category = value!,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Units',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter units';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                          onSaved: (value) => _units = double.parse(value!),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Avg. Price',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter average price';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                          onSaved: (value) => _avgPrice = double.parse(value!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Current Price',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter current price';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                          onSaved: (value) => _currentPrice = double.parse(value!),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Invested Amount',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter invested amount';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                          onSaved: (value) => _investedAmount = double.parse(value!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Current Value',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter current value';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      return null;
                    },
                    onSaved: (value) => _currentValue = double.parse(value!),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Checkbox(
                        value: _isSIP,
                        onChanged: (value) {
                          setState(() {
                            _isSIP = value!;
                          });
                        },
                      ),
                      const Text('Is this a SIP investment?'),
                    ],
                  ),
                  if (_isSIP)
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'SIP Amount',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (_isSIP && (value == null || value.isEmpty)) {
                          return 'Please enter SIP amount';
                        }
                        if (value != null && value.isNotEmpty && double.tryParse(value) == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                      onSaved: (value) => _sipAmount = value != null && value.isNotEmpty ? double.parse(value) : 0,
                    ),
                  const SizedBox(height: 16),
                  ListTile(
                    title: const Text('Purchase Date'),
                    subtitle: Text(Formatter.formatDate(_purchaseDate)),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: _purchaseDate,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                      );
                      if (date != null) {
                        setState(() {
                          _purchaseDate = date;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          if (financeProvider.isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }

  String _formatInvestmentType(String type) {
    switch (type) {
      case 'mutual_fund':
        return 'Mutual Fund';
      case 'stock':
        return 'Stock';
      case 'gold':
        return 'Gold';
      case 'ppf':
        return 'PPF';
      case 'nps':
        return 'NPS';
      case 'fd':
        return 'Fixed Deposit';
      case 'rd':
        return 'Recurring Deposit';
      default:
        return type;
    }
  }

  String _formatCategory(String category) {
    switch (category) {
      case 'equity':
        return 'Equity';
      case 'debt':
        return 'Debt';
      case 'gold':
        return 'Gold';
      case 'international':
        return 'International';
      case 'hybrid':
        return 'Hybrid';
      default:
        return category;
    }
  }
}