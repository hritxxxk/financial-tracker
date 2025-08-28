// lib/services/local_storage_manager.dart

import 'package:hive_flutter/hive_flutter.dart';
import 'package:wealthstats/models/transaction.dart';
import 'package:wealthstats/models/investment.dart';
import 'package:wealthstats/models/financial_goal.dart';
import 'package:wealthstats/models/budget.dart';

class LocalStorageManager {
  // Use lazy singletons for the boxes
  late final Box<Transaction> _transactionsBox;
  late final Box<Investment> _investmentsBox;
  late final Box<FinancialGoal> _goalsBox;
  late final Box<Budget> _budgetsBox;

  // --- NEW: A proper initialization method ---
  // This will be called from the FinanceProvider after Hive is ready.
  Future<void> init() async {
    _transactionsBox = await Hive.openBox<Transaction>('transactions');
    _investmentsBox = await Hive.openBox<Investment>('investments');
    _goalsBox = await Hive.openBox<FinancialGoal>('financial_goals');
    _budgetsBox = await Hive.openBox<Budget>('budgets');
  }

  // Transaction methods
  Future<void> addTransaction(Transaction transaction) async {
    print('Saving transaction: ${transaction.id} - ${transaction.title}');
    // Use `put` with a key. Hive is a key-value store.
    await _transactionsBox.put(transaction.id, transaction);
    print('Transaction saved. Total transactions: ${_transactionsBox.length}');
  }

  Future<void> updateTransaction(Transaction transaction) async {
    print('Updating transaction: ${transaction.id} - ${transaction.title}');
    await _transactionsBox.put(transaction.id, transaction);
  }

  Future<void> deleteTransaction(String id) async {
    print('Deleting transaction: $id');
    await _transactionsBox.delete(id);
    print('Transaction deleted. Total transactions: ${_transactionsBox.length}');
  }

  List<Transaction> getTransactions() {
    print('Loading transactions. Count: ${_transactionsBox.length}');
    return _transactionsBox.values.toList();
  }

  // Investment methods
  Future<void> addInvestment(Investment investment) async {
    print('Saving investment: ${investment.id} - ${investment.name}');
    await _investmentsBox.put(investment.id, investment);
    print('Investment saved. Total investments: ${_investmentsBox.length}');
  }

  Future<void> updateInvestment(Investment investment) async {
    print('Updating investment: ${investment.id} - ${investment.name}');
    await _investmentsBox.put(investment.id, investment);
  }

  Future<void> deleteInvestment(String id) async {
    print('Deleting investment: $id');
    await _investmentsBox.delete(id);
    print('Investment deleted. Total investments: ${_investmentsBox.length}');
  }

  List<Investment> getInvestments() {
    print('Loading investments. Count: ${_investmentsBox.length}');
    return _investmentsBox.values.toList();
  }

  // Financial Goal methods
  Future<void> addFinancialGoal(FinancialGoal goal) async {
    print('Saving financial goal: ${goal.id} - ${goal.title}');
    await _goalsBox.put(goal.id, goal);
    print('Financial goal saved. Total goals: ${_goalsBox.length}');
  }

  Future<void> updateFinancialGoal(FinancialGoal goal) async {
    print('Updating financial goal: ${goal.id} - ${goal.title}');
    await _goalsBox.put(goal.id, goal);
  }

  Future<void> deleteFinancialGoal(String id) async {
    print('Deleting financial goal: $id');
    await _goalsBox.delete(id);
    print('Financial goal deleted. Total goals: ${_goalsBox.length}');
  }

  List<FinancialGoal> getFinancialGoals() {
    print('Loading financial goals. Count: ${_goalsBox.length}');
    return _goalsBox.values.toList();
  }

  // Budget methods
  Future<void> addBudget(Budget budget) async {
    print('Saving budget: ${budget.id} - ${budget.name}');
    await _budgetsBox.put(budget.id, budget);
    print('Budget saved. Total budgets: ${_budgetsBox.length}');
  }

  Future<void> updateBudget(Budget budget) async {
    print('Updating budget: ${budget.id} - ${budget.name}');
    await _budgetsBox.put(budget.id, budget);
  }

  Future<void> deleteBudget(String id) async {
    print('Deleting budget: $id');
    await _budgetsBox.delete(id);
    print('Budget deleted. Total budgets: ${_budgetsBox.length}');
  }

  List<Budget> getBudgets() {
    print('Loading budgets. Count: ${_budgetsBox.length}');
    return _budgetsBox.values.toList();
  }

  // Close all boxes (useful for logout or testing)
  Future<void> closeBoxes() async {
    await _transactionsBox.close();
    await _investmentsBox.close();
    await _goalsBox.close();
    await _budgetsBox.close();
  }
}