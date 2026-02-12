import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 1)
class AppUser extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String mobile;

  @HiveField(2)
  String password;

  // NEW FIELDS for Healthcare Worker Registration
  @HiveField(3)
  String? email;

  @HiveField(4)
  String? workerId;

  @HiveField(5)
  String? role;

  @HiveField(6)
  String? district;

  @HiveField(7)
  String? phcLocality;

  @HiveField(8)
  String? phcArea;

  AppUser({
    required this.name,
    required this.mobile,
    required this.password,

    // Updated constructor to include all new fields
    this.email,
    this.workerId,
    this.role,
    this.district,
    this.phcLocality,
    this.phcArea,
  });
}
