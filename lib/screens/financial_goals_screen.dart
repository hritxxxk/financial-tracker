import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:wealthstats/utils/formatter.dart';
import 'package:wealthstats/models/financial_goal.dart';

class FinancialGoalsScreen extends StatefulWidget {
  const FinancialGoalsScreen({super.key});

  @override
  State<FinancialGoalsScreen> createState() => _FinancialGoalsScreenState();
}

class _FinancialGoalsScreenState extends State<FinancialGoalsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Goals'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddFinancialGoalScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: const _FinancialGoalsList(),
    );
  }
}

class _FinancialGoalsList extends StatelessWidget {
  const _FinancialGoalsList();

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
            itemCount: financeProvider.financialGoals.length,
            itemBuilder: (context, index) {
              final goal = financeProvider.financialGoals[index];
              final progress = goal.progressPercentage;
              final isOverdue = goal.isOverdue;
              final color = isOverdue ? Colors.red : (goal.isCompleted ? Colors.green : Colors.blue);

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
                              goal.title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (goal.isCompleted)
                            const Icon(Icons.check_circle, color: Colors.green)
                          else if (isOverdue)
                            const Icon(Icons.warning, color: Colors.red)
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        goal.description,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Target',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                Formatter.formatCurrency(goal.targetAmount),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                'Current',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                Formatter.formatCurrency(goal.currentAmount),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: (progress / 100).clamp(0.0, 1.0),
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${Formatter.formatPercentage(progress)} complete',
                            style: TextStyle(
                              color: color,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            'Due: ${Formatter.formatDate(goal.targetDate)}',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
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
                              _formatCategory(goal.category),
                              style: const TextStyle(
                                color: Colors.blue,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          if (!goal.isCompleted)
                            Text(
                              'Monthly: ${Formatter.formatCurrency(goal.monthlyContribution)}',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                        ],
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

  String _formatCategory(String category) {
    switch (category) {
      case 'emergency':
        return 'Emergency Fund';
      case 'retirement':
        return 'Retirement';
      case 'vacation':
        return 'Vacation';
      case 'house':
        return 'House';
      case 'car':
        return 'Car';
      case 'education':
        return 'Education';
      default:
        return category;
    }
  }
}

class AddFinancialGoalScreen extends StatefulWidget {
  const AddFinancialGoalScreen({super.key});

  @override
  State<AddFinancialGoalScreen> createState() => _AddFinancialGoalScreenState();
}

class _AddFinancialGoalScreenState extends State<AddFinancialGoalScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _title;
  late String _description = '';
  late double _targetAmount;
  late double _currentAmount = 0;
  late DateTime _targetDate = DateTime.now().add(const Duration(days: 365));
  late String _category = 'emergency';
  late double _monthlyContribution = 0;

  final List<String> _categories = [
    'emergency',
    'retirement',
    'vacation',
    'house',
    'car',
    'education',
    'other',
  ];

  Future<void> _saveGoal() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      final financeProvider = Provider.of<FinanceProvider>(context, listen: false);
      
      final success = await financeProvider.addFinancialGoal(
        userId: 'user1', // In a real app, this would be the actual user ID
        title: _title,
        description: _description,
        targetAmount: _targetAmount,
        currentAmount: _currentAmount,
        targetDate: _targetDate,
        category: _category,
        monthlyContribution: _monthlyContribution,
      );
      
      if (success) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Financial goal saved successfully')),
          );
          
          Navigator.pop(context);
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(financeProvider.errorMessage ?? 'Failed to save financial goal')),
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
        title: const Text('Add Financial Goal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: financeProvider.isLoading ? null : _saveGoal,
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
                      labelText: 'Goal Title',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a goal title';
                      }
                      return null;
                    },
                    onSaved: (value) => _title = value!,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Description (optional)',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                    onSaved: (value) => _description = value ?? '',
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Target Amount',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter target amount';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                          onSaved: (value) => _targetAmount = double.parse(value!),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Current Amount',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter current amount';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                          onSaved: (value) => _currentAmount = double.parse(value!),
                        ),
                      ),
                    ],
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
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Monthly Contribution',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter monthly contribution';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      return null;
                    },
                    onSaved: (value) => _monthlyContribution = double.parse(value!),
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    title: const Text('Target Date'),
                    subtitle: Text(Formatter.formatDate(_targetDate)),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: _targetDate,
                        firstDate: DateTime.now().add(const Duration(days: 1)),
                        lastDate: DateTime.now().add(const Duration(days: 3650)),
                      );
                      if (date != null) {
                        setState(() {
                          _targetDate = date;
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

  String _formatCategory(String category) {
    switch (category) {
      case 'emergency':
        return 'Emergency Fund';
      case 'retirement':
        return 'Retirement';
      case 'vacation':
        return 'Vacation';
      case 'house':
        return 'House';
      case 'car':
        return 'Car';
      case 'education':
        return 'Education';
      default:
        return category;
    }
  }
}