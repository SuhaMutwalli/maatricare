// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AppUserAdapter extends TypeAdapter<AppUser> {
  @override
  final int typeId = 1;

  @override
  AppUser read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AppUser(
      name: fields[0] as String,
      mobile: fields[1] as String,
      password: fields[2] as String,
      email: fields[3] as String?,
      workerId: fields[4] as String?,
      role: fields[5] as String?,
      district: fields[6] as String?,
      phcLocality: fields[7] as String?,
      phcArea: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, AppUser obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.mobile)
      ..writeByte(2)
      ..write(obj.password)
      ..writeByte(3)
      ..write(obj.email)
      ..writeByte(4)
      ..write(obj.workerId)
      ..writeByte(5)
      ..write(obj.role)
      ..writeByte(6)
      ..write(obj.district)
      ..writeByte(7)
      ..write(obj.phcLocality)
      ..writeByte(8)
      ..write(obj.phcArea);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppUserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
