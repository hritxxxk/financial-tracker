import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'financial_goal.g.dart';

@HiveType(typeId: 3)
class FinancialGoal extends HiveObject with EquatableMixin {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String description;

  @HiveField(4)
  final double targetAmount;

  @HiveField(5)
  final double currentAmount;

  @HiveField(6)
  final DateTime targetDate;

  @HiveField(7)
  final String category; // emergency, retirement, vacation, house, etc.

  @HiveField(8)
  final double monthlyContribution;

  @HiveField(9)
  final bool isCompleted;

  @HiveField(10)
  final DateTime createdAt;

  @HiveField(11)
  final DateTime updatedAt;

  FinancialGoal({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.targetAmount,
    required this.currentAmount,
    required this.targetDate,
    required this.category,
    required this.monthlyContribution,
    required this.isCompleted,
    required this.createdAt,
    required this.updatedAt,
  });

  double get progressPercentage =>
      targetAmount > 0 ? (currentAmount / targetAmount) * 100 : 0;

  bool get isOverdue => !isCompleted && DateTime.now().isAfter(targetDate);

  FinancialGoal copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    double? targetAmount,
    double? currentAmount,
    DateTime? targetDate,
    String? category,
    double? monthlyContribution,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FinancialGoal(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      targetDate: targetDate ?? this.targetDate,
      category: category ?? this.category,
      monthlyContribution: monthlyContribution ?? this.monthlyContribution,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        title,
        description,
        targetAmount,
        currentAmount,
        targetDate,
        category,
        monthlyContribution,
        isCompleted,
        createdAt,
        updatedAt,
      ];
}