import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'investment.g.dart';

@HiveType(typeId: 2)
class Investment extends HiveObject with EquatableMixin {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String name;

  @HiveField(3)
  final String type; // mutual_fund, stock, gold, ppf, nps, etc.

  @HiveField(4)
  final double units;

  @HiveField(5)
  final double avgPrice;

  @HiveField(6)
  final double currentPrice;

  @HiveField(7)
  final double investedAmount;

  @HiveField(8)
  final double currentValue;

  @HiveField(9)
  final double gainLoss;

  @HiveField(10)
  final double gainLossPercentage;

  @HiveField(11)
  final String category; // equity, debt, gold, international

  @HiveField(12)
  final DateTime purchaseDate;

  @HiveField(13)
  final bool isSIP;

  @HiveField(14)
  final double sipAmount;

  @HiveField(15)
  final DateTime createdAt;

  @HiveField(16)
  final DateTime updatedAt;

  Investment({
    required this.id,
    required this.userId,
    required this.name,
    required this.type,
    required this.units,
    required this.avgPrice,
    required this.currentPrice,
    required this.investedAmount,
    required this.currentValue,
    required this.gainLoss,
    required this.gainLossPercentage,
    required this.category,
    required this.purchaseDate,
    required this.isSIP,
    required this.sipAmount,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        name,
        type,
        units,
        avgPrice,
        currentPrice,
        investedAmount,
        currentValue,
        gainLoss,
        gainLossPercentage,
        category,
        purchaseDate,
        isSIP,
        sipAmount,
        createdAt,
        updatedAt,
      ];

  Investment copyWith({
    String? id,
    String? userId,
    String? name,
    String? type,
    double? units,
    double? avgPrice,
    double? currentPrice,
    double? investedAmount,
    double? currentValue,
    double? gainLoss,
    double? gainLossPercentage,
    String? category,
    DateTime? purchaseDate,
    bool? isSIP,
    double? sipAmount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Investment(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      type: type ?? this.type,
      units: units ?? this.units,
      avgPrice: avgPrice ?? this.avgPrice,
      currentPrice: currentPrice ?? this.currentPrice,
      investedAmount: investedAmount ?? this.investedAmount,
      currentValue: currentValue ?? this.currentValue,
      gainLoss: gainLoss ?? this.gainLoss,
      gainLossPercentage: gainLossPercentage ?? this.gainLossPercentage,
      category: category ?? this.category,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      isSIP: isSIP ?? this.isSIP,
      sipAmount: sipAmount ?? this.sipAmount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}