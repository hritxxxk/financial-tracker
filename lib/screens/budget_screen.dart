// lib/screens/budget_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:wealthstats/models/budget.dart';
import 'package:wealthstats/utils/formatter.dart';
import 'package:wealthstats/widgets/budget_card.dart';
import 'package:intl/intl.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  late DateTime _selectedMonth;
  late DateTime _startDate;
  late DateTime _endDate;

  @override
  void initState() {
    super.initState();
    _selectedMonth = DateTime.now();
    _updateDateRange();
  }

  void _updateDateRange() {
    _startDate = DateTime(_selectedMonth.year, _selectedMonth.month, 1);
    _endDate = DateTime(_selectedMonth.year, _selectedMonth.month + 1, 0);
  }

  void _previousMonth() {
    setState(() {
      _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month - 1, 1);
      _updateDateRange();
    });
  }

  void _nextMonth() {
    setState(() {
      _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month + 1, 1);
      _updateDateRange();
    });
  }

  void _showAddBudgetDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AddBudgetDialog(
          startDate: _startDate,
          endDate: _endDate,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budgets'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showAddBudgetDialog,
          ),
        ],
      ),
      body: Consumer<FinanceProvider>(
        builder: (context, financeProvider, child) {
          final budgetVsActual = financeProvider.getBudgetVsActual(_startDate, _endDate);
          
          return Column(
            children: [
              // Month selector
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: _previousMonth,
                    ),
                    Text(
                      DateFormat('MMMM yyyy').format(_selectedMonth),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_forward),
                      onPressed: _nextMonth,
                    ),
                  ],
                ),
              ),
              
              // Summary cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        context,
                        'Total Budgeted',
                        budgetVsActual.fold(0.0, (sum, item) => sum + (item['budgeted'] as double)),
                        Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildSummaryCard(
                        context,
                        'Total Spent',
                        budgetVsActual.fold(0.0, (sum, item) => sum + (item['actual'] as double)),
                        Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Budget items
              if (budgetVsActual.isEmpty)
                const Expanded(
                  child: Center(
                    child: Text('No budgets for this period. Add a budget to get started!'),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: budgetVsActual.length,
                    itemBuilder: (context, index) {
                      final item = budgetVsActual[index];
                      return BudgetCard(
                        category: item['category'] as String,
                        budgeted: item['budgeted'] as double,
                        actual: item['actual'] as double,
                        difference: item['difference'] as double,
                        percentage: item['percentage'] as double,
                        startDate: _startDate,
                        endDate: _endDate,
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
  
  Widget _buildSummaryCard(BuildContext context, String title, double amount, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              Formatter.formatCurrency(amount),
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AddBudgetDialog extends StatefulWidget {
  final DateTime startDate;
  final DateTime endDate;

  const AddBudgetDialog({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  @override
  State<AddBudgetDialog> createState() => _AddBudgetDialogState();
}

class _AddBudgetDialogState extends State<AddBudgetDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  String _selectedCategory = 'Housing';
  
  // Common expense categories
  final List<String> _categories = [
    'Housing',
    'Food',
    'Transportation',
    'Utilities',
    'Insurance',
    'Healthcare',
    'Entertainment',
    'Shopping',
    'Personal',
    'Debt',
    'Savings',
    'Other'
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _submitBudget() {
    if (_formKey.currentState!.validate()) {
      final financeProvider = Provider.of<FinanceProvider>(context, listen: false);
      
      final newBudget = Budget(
        id: '', // Will be set by the provider
        userId: 'current_user', // In a real app, this would come from auth
        name: _nameController.text,
        category: _selectedCategory,
        amount: double.parse(_amountController.text),
        startDate: widget.startDate,
        endDate: widget.endDate,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      financeProvider.addBudget(newBudget);
      
      Navigator.of(context).pop();
      
      // Clear the form
      _nameController.clear();
      _amountController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Budget'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Budget Name',
                hintText: 'e.g., Monthly Groceries',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a budget name';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Category',
              ),
              items: _categories.map((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedCategory = value;
                  });
                }
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select a category';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _amountController,
              decoration: const InputDecoration(
                labelText: 'Amount',
                prefixText: '\$',
              ),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an amount';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                if (double.parse(value) <= 0) {
                  return 'Amount must be greater than zero';
                }
                return null;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submitBudget,
          child: const Text('Add Budget'),
        ),
      ],
    );
  }
}