// lib/widgets/budget_card.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:wealthstats/models/budget.dart';
import 'package:wealthstats/utils/formatter.dart';
import 'package:intl/intl.dart';

class BudgetCard extends StatelessWidget {
  final String category;
  final double budgeted;
  final double actual;
  final double difference;
  final double percentage;
  final DateTime startDate;
  final DateTime endDate;

  const BudgetCard({
    super.key,
    required this.category,
    required this.budgeted,
    required this.actual,
    required this.difference,
    required this.percentage,
    required this.startDate,
    required this.endDate,
  });

  void _showEditBudgetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return EditBudgetDialog(
          category: category,
          budgeted: budgeted,
          startDate: startDate,
          endDate: endDate,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine color based on budget status
    Color progressColor;
    if (actual > budgeted) {
      progressColor = Colors.red;
    } else if (actual > budgeted * 0.9) {
      progressColor = Colors.orange;
    } else {
      progressColor = Colors.green;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  category,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, size: 18),
                  onPressed: () => _showEditBudgetDialog(context),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildAmountItem('Budgeted', budgeted, Colors.blue),
                _buildAmountItem('Spent', actual, Colors.orange),
                _buildAmountItem('Left', budgeted - actual, 
                    actual <= budgeted ? Colors.green : Colors.red),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: budgeted > 0 ? (actual / budgeted).clamp(0.0, 1.0) : 0,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                minHeight: 10,
              ),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${percentage.toStringAsFixed(1)}% of budget',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                if (difference > 0)
                  Text(
                    '${Formatter.formatCurrency(difference)} over budget',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.red,
                    ),
                  )
                else
                  Text(
                    '${Formatter.formatCurrency(difference.abs())} under budget',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.green,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountItem(String label, double amount, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        Text(
          Formatter.formatCurrency(amount),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}

class EditBudgetDialog extends StatefulWidget {
  final String category;
  final double budgeted;
  final DateTime startDate;
  final DateTime endDate;

  const EditBudgetDialog({
    super.key,
    required this.category,
    required this.budgeted,
    required this.startDate,
    required this.endDate,
  });

  @override
  State<EditBudgetDialog> createState() => _EditBudgetDialogState();
}

class _EditBudgetDialogState extends State<EditBudgetDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _amountController;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(text: widget.budgeted.toString());
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _updateBudget() {
    if (_formKey.currentState!.validate()) {
      final financeProvider = Provider.of<FinanceProvider>(context, listen: false);
      
      // Find existing budget for this category and period
      final existingBudgets = financeProvider.budgets.where((budget) {
        return budget.category == widget.category &&
               budget.startDate.isAtSameMomentAs(widget.startDate) &&
               budget.endDate.isAtSameMomentAs(widget.endDate);
      }).toList();
      
      if (existingBudgets.isNotEmpty) {
        final updatedBudget = existingBudgets.first.copyWith(
          amount: double.parse(_amountController.text),
          updatedAt: DateTime.now(),
        );
        
        financeProvider.updateBudget(updatedBudget);
      } else {
        // Create new budget if it doesn't exist
        final newBudget = Budget(
          id: '', // Will be set by the provider
          userId: 'current_user', // In a real app, this would come from auth
          name: '${widget.category} Budget',
          category: widget.category,
          amount: double.parse(_amountController.text),
          startDate: widget.startDate,
          endDate: widget.endDate,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        
        financeProvider.addBudget(newBudget);
      }
      
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit ${widget.category} Budget'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${DateFormat('MMM yyyy').format(widget.startDate)} Period',
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _amountController,
              decoration: const InputDecoration(
                labelText: 'Budget Amount',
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
          onPressed: _updateBudget,
          child: const Text('Update Budget'),
        ),
      ],
    );
  }
}