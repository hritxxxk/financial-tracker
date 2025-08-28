import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import 'package:wealthstats/models/financial_goal.dart';
import 'package:wealthstats/models/investment.dart';
import 'package:wealthstats/models/transaction.dart';
import 'package:wealthstats/models/budget.dart';
import 'package:wealthstats/services/local_storage_manager.dart';

class FinanceProvider with ChangeNotifier {
  final LocalStorageManager _localStorageManager = LocalStorageManager();
  final Uuid _uuid = const Uuid();

  // Private state variables
  List<Transaction> _transactions = [];
  List<Investment> _investments = [];
  List<FinancialGoal> _financialGoals = [];
  List<Budget> _budgets = [];

  bool _isLoading = true; // Start in a loading state
  String? _error;

  // Public getters for the UI to consume
  List<Transaction> get transactions => _transactions;
  List<Investment> get investments => _investments;
  List<FinancialGoal> get financialGoals => _financialGoals;
  List<Budget> get budgets => _budgets;
  bool get isLoading => _isLoading;
  String? get error => _error;

  double get totalIncome => _transactions.where((t) => t.type == 'income').fold(0.0, (sum, t) => sum + t.amount);
  double get totalExpenses => _transactions.where((t) => t.type == 'expense').fold(0.0, (sum, t) => sum + t.amount);
  double get netWorth => totalIncome - totalExpenses + _investments.fold(0.0, (sum, i) => sum + i.currentValue);

  // Constructor: Kicks off the initialization process
  FinanceProvider() {
    _initialize();
  }

  // Initializes the storage and loads all data from the database
  Future<void> _initialize() async {
    try {
      await _localStorageManager.init();
      await _loadDataFromStorage();
      print('FinanceProvider initialized with ${_transactions.length} transactions, ${_investments.length} investments, ${_financialGoals.length} goals, ${_budgets.length} budgets');
    } catch (e) {
      _setError('Initialization failed: ${e.toString()}');
      print('FinanceProvider initialization error: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Helper to fetch all data from Hive and update the local state
  Future<void> _loadDataFromStorage() async {
    _transactions = _localStorageManager.getTransactions();
    _investments = _localStorageManager.getInvestments();
    _financialGoals = _localStorageManager.getFinancialGoals();
    _budgets = _localStorageManager.getBudgets();
    // No need to call notifyListeners() here as it's part of _initialize's finally block
  }

  // --- State Management Helpers ---
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String? errorMessage) {
    _error = errorMessage;
    notifyListeners();
  }

  // --- Transaction CRUD Operations ---

  Future<void> addTransaction(Transaction transaction) async {
    _setLoading(true);
    try {
      print('FinanceProvider: Adding transaction - ${transaction.title}');
      final newTransaction = transaction.copyWith(
        id: _uuid.v4(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await _localStorageManager.addTransaction(newTransaction);
      _transactions.add(newTransaction);
      print('FinanceProvider: Transaction added. Total transactions: ${_transactions.length}');
    } catch (e) {
      _setError('Failed to add transaction: ${e.toString()}');
      print('FinanceProvider: Error adding transaction: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateTransaction(Transaction transaction) async {
    _setLoading(true);
    try {
      final updatedTransaction = transaction.copyWith(updatedAt: DateTime.now());
      await _localStorageManager.updateTransaction(updatedTransaction);
      final index = _transactions.indexWhere((t) => t.id == transaction.id);
      if (index != -1) {
        _transactions[index] = updatedTransaction;
      }
    } catch (e) {
      _setError('Failed to update transaction: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteTransaction(String transactionId) async {
    _setLoading(true);
    try {
      await _localStorageManager.deleteTransaction(transactionId);
      _transactions.removeWhere((t) => t.id == transactionId);
    } catch (e) {
      _setError('Failed to delete transaction: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  // --- Investment CRUD Operations ---

  Future<void> addInvestment(Investment investment) async {
    _setLoading(true);
    try {
      final newInvestment = investment.copyWith(
        id: _uuid.v4(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await _localStorageManager.addInvestment(newInvestment);
      _investments.add(newInvestment);
    } catch (e) {
      _setError('Failed to add investment: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateInvestment(Investment investment) async {
    _setLoading(true);
    try {
      final updatedInvestment = investment.copyWith(updatedAt: DateTime.now());
      await _localStorageManager.updateInvestment(updatedInvestment);
      final index = _investments.indexWhere((i) => i.id == investment.id);
      if (index != -1) {
        _investments[index] = updatedInvestment;
      }
    } catch (e) {
      _setError('Failed to update investment: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteInvestment(String investmentId) async {
    _setLoading(true);
    try {
      await _localStorageManager.deleteInvestment(investmentId);
      _investments.removeWhere((i) => i.id == investmentId);
    } catch (e) {
      _setError('Failed to delete investment: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  // --- Financial Goal CRUD Operations ---

  Future<void> addFinancialGoal(FinancialGoal goal) async {
    _setLoading(true);
    try {
      final newGoal = goal.copyWith(
        id: _uuid.v4(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await _localStorageManager.addFinancialGoal(newGoal);
      _financialGoals.add(newGoal);
    } catch (e) {
      _setError('Failed to add financial goal: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateFinancialGoal(FinancialGoal goal) async {
    _setLoading(true);
    try {
      final updatedGoal = goal.copyWith(updatedAt: DateTime.now());
      await _localStorageManager.updateFinancialGoal(updatedGoal);
      final index = _financialGoals.indexWhere((g) => g.id == goal.id);
      if (index != -1) {
        _financialGoals[index] = updatedGoal;
      }
    } catch (e) {
      _setError('Failed to update financial goal: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteFinancialGoal(String goalId) async {
    _setLoading(true);
    try {
      await _localStorageManager.deleteFinancialGoal(goalId);
      _financialGoals.removeWhere((g) => g.id == goalId);
    } catch (e) {
      _setError('Failed to delete financial goal: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  // --- Budget CRUD Operations ---

  Future<void> addBudget(Budget budget) async {
    _setLoading(true);
    try {
      final newBudget = budget.copyWith(
        id: _uuid.v4(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await _localStorageManager.addBudget(newBudget);
      _budgets.add(newBudget);
    } catch (e) {
      _setError('Failed to add budget: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateBudget(Budget budget) async {
    _setLoading(true);
    try {
      final updatedBudget = budget.copyWith(updatedAt: DateTime.now());
      await _localStorageManager.updateBudget(updatedBudget);
      final index = _budgets.indexWhere((b) => b.id == budget.id);
      if (index != -1) {
        _budgets[index] = updatedBudget;
      }
    } catch (e) {
      _setError('Failed to update budget: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteBudget(String budgetId) async {
    _setLoading(true);
    try {
      await _localStorageManager.deleteBudget(budgetId);
      _budgets.removeWhere((b) => b.id == budgetId);
    } catch (e) {
      _setError('Failed to delete budget: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  // --- Budget Helper Methods ---

  // Get budgets for a specific period
  List<Budget> getBudgetsForPeriod(DateTime startDate, DateTime endDate) {
    return _budgets.where((budget) {
      return (budget.startDate.isBefore(endDate) || budget.startDate.isAtSameMomentAs(endDate)) &&
             (budget.endDate.isAfter(startDate) || budget.endDate.isAtSameMomentAs(startDate));
    }).toList();
  }

  // Get total budgeted amount for a category in a period
  double getBudgetedAmountForCategory(String category, DateTime startDate, DateTime endDate) {
    return getBudgetsForPeriod(startDate, endDate)
        .where((budget) => budget.category == category)
        .fold(0.0, (sum, budget) => sum + budget.amount);
  }

  // Get actual spending for a category in a period
  double getActualSpendingForCategory(String category, DateTime startDate, DateTime endDate) {
    return _transactions
        .where((t) => 
            t.type == 'expense' &&
            t.category == category &&
            t.date.isAfter(startDate.subtract(Duration(days: 1))) &&
            t.date.isBefore(endDate.add(Duration(days: 1))))
        .fold(0.0, (sum, transaction) => sum + transaction.amount);
  }

  // Get budget vs actual comparison for a period
  List<Map<String, dynamic>> getBudgetVsActual(DateTime startDate, DateTime endDate) {
    final budgetVsActual = <Map<String, dynamic>>[];
    
    // Get all unique categories with budgets or spending in the period
    final budgetCategories = getBudgetsForPeriod(startDate, endDate).map((b) => b.category).toSet();
    final spendingCategories = _transactions
        .where((t) => 
            t.type == 'expense' &&
            t.date.isAfter(startDate.subtract(Duration(days: 1))) &&
            t.date.isBefore(endDate.add(Duration(days: 1))))
        .map((t) => t.category)
        .toSet();
    
    final allCategories = budgetCategories.union(spendingCategories);
    
    for (var category in allCategories) {
      final budgeted = getBudgetedAmountForCategory(category, startDate, endDate);
      final actual = getActualSpendingForCategory(category, startDate, endDate);
      
      budgetVsActual.add({
        'category': category,
        'budgeted': budgeted,
        'actual': actual,
        'difference': actual - budgeted,
        'percentage': budgeted > 0 ? (actual / budgeted) * 100 : 0,
      });
    }
    
    return budgetVsActual;
  }
}