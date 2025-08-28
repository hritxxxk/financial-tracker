// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'investment.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class InvestmentAdapter extends TypeAdapter<Investment> {
  @override
  final int typeId = 2;

  @override
  Investment read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Investment(
      id: fields[0] as String,
      userId: fields[1] as String,
      name: fields[2] as String,
      type: fields[3] as String,
      units: fields[4] as double,
      avgPrice: fields[5] as double,
      currentPrice: fields[6] as double,
      investedAmount: fields[7] as double,
      currentValue: fields[8] as double,
      gainLoss: fields[9] as double,
      gainLossPercentage: fields[10] as double,
      category: fields[11] as String,
      purchaseDate: fields[12] as DateTime,
      isSIP: fields[13] as bool,
      sipAmount: fields[14] as double,
      createdAt: fields[15] as DateTime,
      updatedAt: fields[16] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Investment obj) {
    writer
      ..writeByte(17)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.units)
      ..writeByte(5)
      ..write(obj.avgPrice)
      ..writeByte(6)
      ..write(obj.currentPrice)
      ..writeByte(7)
      ..write(obj.investedAmount)
      ..writeByte(8)
      ..write(obj.currentValue)
      ..writeByte(9)
      ..write(obj.gainLoss)
      ..writeByte(10)
      ..write(obj.gainLossPercentage)
      ..writeByte(11)
      ..write(obj.category)
      ..writeByte(12)
      ..write(obj.purchaseDate)
      ..writeByte(13)
      ..write(obj.isSIP)
      ..writeByte(14)
      ..write(obj.sipAmount)
      ..writeByte(15)
      ..write(obj.createdAt)
      ..writeByte(16)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InvestmentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
