import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'transaction.g.dart';

@HiveType(typeId: 1)
class Transaction extends HiveObject with EquatableMixin {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final double amount;

  @HiveField(4)
  final String type; // income, expense

  @HiveField(5)
  final String category;

  @HiveField(6)
  final String subCategory;

  @HiveField(7)
  final DateTime date;

  @HiveField(8)
  final String description;

  @HiveField(9)
  final String accountType; // savings, credit, cash, etc.

  @HiveField(10)
  final bool isRecurring;

  @HiveField(11)
  final DateTime createdAt;

  @HiveField(12)
  final DateTime updatedAt;

  Transaction({
    required this.id,
    required this.userId,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.subCategory,
    required this.date,
    required this.description,
    required this.accountType,
    required this.isRecurring,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        title,
        amount,
        type,
        category,
        subCategory,
        date,
        description,
        accountType,
        isRecurring,
        createdAt,
        updatedAt,
      ];

  Transaction copyWith({
    String? id,
    String? userId,
    String? title,
    double? amount,
    String? type,
    String? category,
    String? subCategory,
    DateTime? date,
    String? description,
    String? accountType,
    bool? isRecurring,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Transaction(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      category: category ?? this.category,
      subCategory: subCategory ?? this.subCategory,
      date: date ?? this.date,
      description: description ?? this.description,
      accountType: accountType ?? this.accountType,
      isRecurring: isRecurring ?? this.isRecurring,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}