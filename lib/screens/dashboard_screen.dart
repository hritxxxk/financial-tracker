import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:wealthstats/utils/formatter.dart';
import 'package:wealthstats/widgets/financial_card.dart';
import 'package:wealthstats/widgets/progress_chart.dart';
import 'package:wealthstats/widgets/portfolio_pie_chart.dart';
import 'package:wealthstats/widgets/statistical_insights_card.dart';
import 'package:wealthstats/widgets/predictive_insights_card.dart';
import 'package:wealthstats/models/transaction.dart';
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WealthStats Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _NetWorthCard(),
              const SizedBox(height: 20),
              const _IncomeExpenseCard(),
              const SizedBox(height: 20),
              const _SavingsRateCard(),
              const SizedBox(height: 20),
              const StatisticalInsightsCard(),
              const SizedBox(height: 20),
              const PredictiveInsightsCard(),
              const SizedBox(height: 20),
              const _RecentTransactions(),
              const SizedBox(height: 20),
              const _PortfolioAllocation(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AddTransactionDialog(),
          );
        },
        label: const Text('Add Transaction'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}

class AddTransactionDialog extends StatefulWidget {
  @override
  _AddTransactionDialogState createState() => _AddTransactionDialogState();
}

class _AddTransactionDialogState extends State<AddTransactionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String _type = 'expense'; // Default to expense
  String _category = 'Food'; // Default category
  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final financeProvider = Provider.of<FinanceProvider>(context, listen: false);
      final newTransaction = Transaction(
        id: const Uuid().v4(),
        userId: 'current_user_id', // TODO: Replace with actual user ID
        title: _titleController.text,
        amount: double.parse(_amountController.text),
        type: _type,
        category: _category,
        subCategory: 'N/A', // TODO: Implement subcategories
        date: _selectedDate,
        description: '', // TODO: Add description field
        accountType: 'Cash', // TODO: Implement account types
        isRecurring: false, // TODO: Implement recurring transactions
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await financeProvider.addTransaction(newTransaction);
      Navigator.of(context).pop(); // Close the dialog
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Transaction'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an amount';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              DropdownButtonFormField<String>(
                value: _type,
                decoration: const InputDecoration(labelText: 'Type'),
                items: const [
                  DropdownMenuItem(value: 'expense', child: Text('Expense')),
                  DropdownMenuItem(value: 'income', child: Text('Income')),
                ],
                onChanged: (value) {
                  setState(() {
                    _type = value!;
                  });
                },
              ),
              DropdownButtonFormField<String>(
                value: _category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: const [
                  DropdownMenuItem(value: 'Food', child: Text('Food')),
                  DropdownMenuItem(value: 'Transport', child: Text('Transport')),
                  DropdownMenuItem(value: 'Housing', child: Text('Housing')),
                  DropdownMenuItem(value: 'Salary', child: Text('Salary')),
                  DropdownMenuItem(value: 'Investment', child: Text('Investment')),
                  DropdownMenuItem(value: 'Utilities', child: Text('Utilities')),
                  DropdownMenuItem(value: 'Entertainment', child: Text('Entertainment')),
                  DropdownMenuItem(value: 'Healthcare', child: Text('Healthcare')),
                  DropdownMenuItem(value: 'Education', child: Text('Education')),
                  DropdownMenuItem(value: 'Other', child: Text('Other')),
                ],
                onChanged: (value) {
                  setState(() {
                    _category = value!;
                  });
                },
              ),
              ListTile(
                title: Text('Date: ${Formatter.formatDate(_selectedDate)}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _selectDate(context),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submitForm,
          child: const Text('Add'),
        ),
      ],
    );
  }
}

class _NetWorthCard extends StatelessWidget {
  const _NetWorthCard();

  @override
  Widget build(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, financeProvider, child) {
        // Calculate net worth from transactions
        double totalIncome = 0;
        double totalExpenses = 0;
        
        for (var transaction in financeProvider.transactions) {
          if (transaction.type == 'income') {
            totalIncome += transaction.amount;
          } else {
            totalExpenses += transaction.amount;
          }
        }
        
        final netWorth = totalIncome - totalExpenses;

        return FinancialCard(
          title: 'Net Worth',
          amount: netWorth,
          icon: Icons.account_balance_wallet,
          iconColor: Colors.white,
          backgroundColor: Colors.blue,
        );
      },
    );
  }
}

class _IncomeExpenseCard extends StatelessWidget {
  const _IncomeExpenseCard();

  @override
  Widget build(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, financeProvider, child) {
        // Calculate totals from transactions
        double totalIncome = 0;
        double totalExpenses = 0;
        
        for (var transaction in financeProvider.transactions) {
          if (transaction.type == 'income') {
            totalIncome += transaction.amount;
          } else {
            totalExpenses += transaction.amount;
          }
        }

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Text(
                  'Income vs Expenses',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _IncomeExpenseItem(
                      title: 'Income',
                      amount: totalIncome,
                      color: Colors.green,
                      icon: Icons.arrow_upward,
                    ),
                    _IncomeExpenseItem(
                      title: 'Expenses',
                      amount: totalExpenses,
                      color: Colors.red,
                      icon: Icons.arrow_downward,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _IncomeExpenseItem extends StatelessWidget {
  final String title;
  final double amount;
  final Color color;
  final IconData icon;

  const _IncomeExpenseItem({
    required this.title,
    required this.amount,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 30),
        const SizedBox(height: 5),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          Formatter.formatCurrency(amount),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _SavingsRateCard extends StatelessWidget {
  const _SavingsRateCard();

  @override
  Widget build(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, financeProvider, child) {
        // Calculate totals from transactions
        double totalIncome = 0;
        double totalExpenses = 0;
        
        for (var transaction in financeProvider.transactions) {
          if (transaction.type == 'income') {
            totalIncome += transaction.amount;
          } else {
            totalExpenses += transaction.amount;
          }
        }
        
        final savingsAmount = totalIncome - totalExpenses;
        final savingsRate = totalIncome > 0 ? (savingsAmount / totalIncome) * 100 : 0.0;

        return ProgressChart(
          title: 'Savings Rate',
          currentValue: savingsAmount,
          targetValue: totalIncome,
          color: savingsRate >= 20 ? Colors.green : Colors.orange,
          subtitle: '${Formatter.formatPercentage(savingsRate)} of income',
        );
      },
    );
  }
}

class _RecentTransactions extends StatelessWidget {
  const _RecentTransactions();

  @override
  Widget build(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, financeProvider, child) {
        final recentTransactions = financeProvider.transactions
            .take(5) // Get only the 5 most recent transactions
            .toList();

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Recent Transactions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (financeProvider.transactions.isNotEmpty)
                      TextButton(
                        onPressed: () {
                          // Navigate to full transactions list
                        },
                        child: const Text('View All'),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                if (recentTransactions.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          Icon(
                            Icons.receipt_long,
                            size: 48,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'No transactions yet',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            'Tap the + button to add your first transaction',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  Column(
                    children: recentTransactions.map((transaction) {
                      return _TransactionItem(transaction: transaction);
                    }).toList(),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final Transaction transaction;

  const _TransactionItem({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == 'income';
    final color = isIncome ? Colors.green : Colors.red;
    final icon = isIncome ? Icons.arrow_upward : Icons.arrow_downward;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  Formatter.formatDate(transaction.date),
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${isIncome ? '+' : '-'}${Formatter.formatCurrency(transaction.amount)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _PortfolioAllocation extends StatelessWidget {
  const _PortfolioAllocation();

  @override
  Widget build(BuildContext context) {
    return Consumer<FinanceProvider>(
      builder: (context, financeProvider, child) {
        // Get investment transactions and group by category
        final investmentTransactions = financeProvider.transactions
            .where((t) => t.category.toLowerCase().contains('investment') || 
                         t.category.toLowerCase().contains('mutual') ||
                         t.category.toLowerCase().contains('stock') ||
                         t.category.toLowerCase().contains('bond') ||
                         t.category.toLowerCase().contains('gold'))
            .toList();

        if (investmentTransactions.isEmpty) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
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
                  const Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.pie_chart,
                          size: 48,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'No investment data available',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Add investment transactions to see your portfolio allocation',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        }

        // Group investments by category and calculate totals
        final Map<String, double> portfolioMap = {};
        for (var transaction in investmentTransactions) {
          portfolioMap[transaction.category] = 
              (portfolioMap[transaction.category] ?? 0) + transaction.amount;
        }

        final portfolioData = portfolioMap.entries.map((entry) {
          return {
            'name': entry.key,
            'value': entry.value,
            'color': _getCategoryColor(entry.key),
          };
        }).toList();

        return PortfolioPieChart(portfolioData: portfolioData);
      },
    );
  }

  Color _getCategoryColor(String category) {
    // Assign colors based on category name
    final colorMap = {
      'Investment': Colors.blue,
      'Mutual Fund': Colors.green,
      'Stock': Colors.purple,
      'Bond': Colors.orange,
      'Gold': Colors.amber,
      'PPF': Colors.indigo,
      'ELSS': Colors.teal,
      'FD': Colors.cyan,
    };

    for (var entry in colorMap.entries) {
      if (category.toLowerCase().contains(entry.key.toLowerCase())) {
        return entry.value;
      }
    }

    // Default color if no match found
    return Colors.grey;
  }
}