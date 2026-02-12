// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mother_profile.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MotherProfileAdapter extends TypeAdapter<MotherProfile> {
  @override
  final int typeId = 2;

  @override
  MotherProfile read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MotherProfile(
      maatriId: fields[0] as String,
      name: fields[1] as String,
      age: fields[2] as int,
      phone: fields[3] as String,
      guardianName: fields[4] as String,
      lmpDate: fields[5] as DateTime,
      gravida: fields[6] as int,
      parity: fields[7] as int,
      registeredDate: fields[8] as DateTime,
      address: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MotherProfile obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.maatriId)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.age)
      ..writeByte(3)
      ..write(obj.phone)
      ..writeByte(4)
      ..write(obj.guardianName)
      ..writeByte(5)
      ..write(obj.lmpDate)
      ..writeByte(6)
      ..write(obj.gravida)
      ..writeByte(7)
      ..write(obj.parity)
      ..writeByte(8)
      ..write(obj.registeredDate)
      ..writeByte(9)
      ..write(obj.address);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MotherProfileAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
