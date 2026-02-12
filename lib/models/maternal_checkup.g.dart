// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maternal_checkup.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MaternalCheckupAdapter extends TypeAdapter<MaternalCheckup> {
  @override
  final int typeId = 3;

  @override
  MaternalCheckup read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MaternalCheckup(
      maatriId: fields[0] as String,
      checkupDate: fields[1] as DateTime,
      age: fields[2] as int,
      gestationalWeeks: fields[3] as int,
      trimester: fields[4] as String,
      bmi: fields[5] as String,
      hb: fields[6] as double,
      systolic: fields[7] as int,
      diastolic: fields[8] as int,
      proteinuria: fields[9] as String,
      diabetes: fields[10] as bool,
      parity: fields[11] as int,
      gravida: fields[12] as int,
      abortion: fields[13] as int,
      conceptionMethod: fields[14] as String,
      fetusType: fields[15] as String,
      illness: fields[16] as String,
      ongoingMedicine: fields[17] as bool,
      habits: fields[18] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MaternalCheckup obj) {
    writer
      ..writeByte(19)
      ..writeByte(0)
      ..write(obj.maatriId)
      ..writeByte(1)
      ..write(obj.checkupDate)
      ..writeByte(2)
      ..write(obj.age)
      ..writeByte(3)
      ..write(obj.gestationalWeeks)
      ..writeByte(4)
      ..write(obj.trimester)
      ..writeByte(5)
      ..write(obj.bmi)
      ..writeByte(6)
      ..write(obj.hb)
      ..writeByte(7)
      ..write(obj.systolic)
      ..writeByte(8)
      ..write(obj.diastolic)
      ..writeByte(9)
      ..write(obj.proteinuria)
      ..writeByte(10)
      ..write(obj.diabetes)
      ..writeByte(11)
      ..write(obj.parity)
      ..writeByte(12)
      ..write(obj.gravida)
      ..writeByte(13)
      ..write(obj.abortion)
      ..writeByte(14)
      ..write(obj.conceptionMethod)
      ..writeByte(15)
      ..write(obj.fetusType)
      ..writeByte(16)
      ..write(obj.illness)
      ..writeByte(17)
      ..write(obj.ongoingMedicine)
      ..writeByte(18)
      ..write(obj.habits);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MaternalCheckupAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
