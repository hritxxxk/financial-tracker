import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'user_profile.g.dart'; // Commenting out for now

@HiveType(typeId: 0)
class UserProfile extends HiveObject with EquatableMixin {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2) // Fixed the annotation
  final String email;

  @HiveField(3)
  final int age;

  @HiveField(4)
  final String riskProfile;

  @HiveField(5)
  final String incomeRange;

  @HiveField(6)
  final String location;

  @HiveField(7)
  final bool isNRI;

  @HiveField(8)
  final DateTime createdAt;

  @HiveField(9)
  final DateTime updatedAt;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.age,
    required this.riskProfile,
    required this.incomeRange,
    required this.location,
    required this.isNRI,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        age,
        riskProfile,
        incomeRange,
        location,
        isNRI,
        createdAt,
        updatedAt,
      ];

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    int? age,
    String? riskProfile,
    String? incomeRange,
    String? location,
    bool? isNRI,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      age: age ?? this.age,
      riskProfile: riskProfile ?? this.riskProfile,
      incomeRange: incomeRange ?? this.incomeRange,
      location: location ?? this.location,
      isNRI: isNRI ?? this.isNRI,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}