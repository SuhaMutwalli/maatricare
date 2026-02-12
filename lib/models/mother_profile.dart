import 'package:hive/hive.dart';

part 'mother_profile.g.dart';

@HiveType(typeId: 2)
class MotherProfile extends HiveObject {

  @HiveField(0)
  final String maatriId;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final int age;

  @HiveField(3)
  final String phone;

  @HiveField(4)
  final String guardianName;

  @HiveField(5)
  final DateTime lmpDate;

  @HiveField(6)
  final int gravida;

  @HiveField(7)
  final int parity;

  @HiveField(8)
  final DateTime registeredDate;

  @HiveField(9)
  final String address;

  MotherProfile({
    required this.maatriId,
    required this.name,
    required this.age,
    required this.phone,
    required this.guardianName,
    required this.lmpDate,
    required this.gravida,
    required this.parity,
    required this.registeredDate,
    required this.address,
  });
}
