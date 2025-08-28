// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'advice.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AdviceAdapter extends TypeAdapter<Advice> {
  @override
  final int typeId = 4;

  @override
  Advice read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Advice(
      id: fields[0] as String,
      userId: fields[1] as String,
      age: fields[2] as int,
      riskProfile: fields[3] as String,
      introduction: fields[4] as String,
      assetAllocation: fields[5] as AssetAllocation,
      specificRecommendations: fields[6] as SpecificRecommendations,
      rationale: fields[7] as String,
      disclaimer: fields[8] as String,
      createdAt: fields[9] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Advice obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.age)
      ..writeByte(3)
      ..write(obj.riskProfile)
      ..writeByte(4)
      ..write(obj.introduction)
      ..writeByte(5)
      ..write(obj.assetAllocation)
      ..writeByte(6)
      ..write(obj.specificRecommendations)
      ..writeByte(7)
      ..write(obj.rationale)
      ..writeByte(8)
      ..write(obj.disclaimer)
      ..writeByte(9)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AdviceAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AssetAllocationAdapter extends TypeAdapter<AssetAllocation> {
  @override
  final int typeId = 5;

  @override
  AssetAllocation read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AssetAllocation(
      equities: fields[0] as String,
      debt: fields[1] as String,
      gold: fields[2] as String,
      other: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AssetAllocation obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.equities)
      ..writeByte(1)
      ..write(obj.debt)
      ..writeByte(2)
      ..write(obj.gold)
      ..writeByte(3)
      ..write(obj.other);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AssetAllocationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SpecificRecommendationsAdapter
    extends TypeAdapter<SpecificRecommendations> {
  @override
  final int typeId = 6;

  @override
  SpecificRecommendations read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SpecificRecommendations(
      equities: (fields[0] as List).cast<String>(),
      debt: (fields[1] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, SpecificRecommendations obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.equities)
      ..writeByte(1)
      ..write(obj.debt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpecificRecommendationsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
