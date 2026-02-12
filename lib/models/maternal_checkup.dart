import 'package:hive/hive.dart';

part 'maternal_checkup.g.dart';

@HiveType(typeId: 3)
class MaternalCheckup extends HiveObject {

  @HiveField(0)
  final String maatriId;   // 🔗 links to specific mother

  @HiveField(1)
  final DateTime checkupDate;

  @HiveField(2)
  final int age;

  @HiveField(3)
  final int gestationalWeeks;

  @HiveField(4)
  final String trimester;

  @HiveField(5)
  final String bmi;   // calculated internally

  @HiveField(6)
  final double hb;

  @HiveField(7)
  final int systolic;

  @HiveField(8)
  final int diastolic;

  @HiveField(9)
  final String proteinuria;

  @HiveField(10)
  final bool diabetes;

  @HiveField(11)
  final int parity;

  @HiveField(12)
  final int gravida;

  @HiveField(13)
  final int abortion;

  @HiveField(14)
  final String conceptionMethod;

  @HiveField(15)
  final String fetusType;

  @HiveField(16)
  final String illness;

  @HiveField(17)
  final bool ongoingMedicine;

  @HiveField(18)
  final String habits;

  MaternalCheckup({
    required this.maatriId,
    required this.checkupDate,
    required this.age,
    required this.gestationalWeeks,
    required this.trimester,
    required this.bmi,
    required this.hb,
    required this.systolic,
    required this.diastolic,
    required this.proteinuria,
    required this.diabetes,
    required this.parity,
    required this.gravida,
    required this.abortion,
    required this.conceptionMethod,
    required this.fetusType,
    required this.illness,
    required this.ongoingMedicine,
    required this.habits,
  });
}
