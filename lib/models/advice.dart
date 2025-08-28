import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'advice.g.dart'; // Commenting out for now

@HiveType(typeId: 4)
class Advice extends HiveObject with EquatableMixin {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final int age;

  @HiveField(3)
  final String riskProfile;

  @HiveField(4)
  final String introduction;

  @HiveField(5)
  final AssetAllocation assetAllocation;

  @HiveField(6)
  final SpecificRecommendations specificRecommendations;

  @HiveField(7)
  final String rationale;

  @HiveField(8)
  final String disclaimer;

  @HiveField(9)
  final DateTime createdAt;

  Advice({
    required this.id,
    required this.userId,
    required this.age,
    required this.riskProfile,
    required this.introduction,
    required this.assetAllocation,
    required this.specificRecommendations,
    required this.rationale,
    required this.disclaimer,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        age,
        riskProfile,
        introduction,
        assetAllocation,
        specificRecommendations,
        rationale,
        disclaimer,
        createdAt,
      ];
}

@HiveType(typeId: 5)
class AssetAllocation extends HiveObject with EquatableMixin {
  @HiveField(0)
  final String equities;

  @HiveField(1)
  final String debt;

  @HiveField(2)
  final String gold;

  @HiveField(3)
  final String other;

  AssetAllocation({
    required this.equities,
    required this.debt,
    required this.gold,
    required this.other,
  });

  @override
  List<Object?> get props => [equities, debt, gold, other];
}

@HiveType(typeId: 6)
class SpecificRecommendations extends HiveObject with EquatableMixin {
  @HiveField(0)
  final List<String> equities;

  @HiveField(1)
  final List<String> debt;

  SpecificRecommendations({
    required this.equities,
    required this.debt,
  });

  @override
  List<Object?> get props => [equities, debt];
}