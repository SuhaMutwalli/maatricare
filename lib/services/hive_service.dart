import 'package:hive/hive.dart';
import 'package:maatricare/models/user_model.dart';
//import 'package:maatricare/models/maternal_record.dart';

class HiveService {

  static const String appBox = "app_box";
  static const String usersBox = "users_box";
  static const String maternalRecordsBox = "maternal_records_box";
  static const String mothersBox = "mothers_box";


  // -------------------------
  // USER STORAGE (AppUser)
  // -------------------------
  Future<void> saveUser(AppUser user) async {
    if (!Hive.isBoxOpen(usersBox)) {
      await Hive.openBox<AppUser>(usersBox);
    }

    final box = Hive.box<AppUser>(usersBox);
    await box.put(user.mobile, user);
  }

  AppUser? getUser(String mobile) {
    final box = Hive.box<AppUser>(usersBox);
    return box.get(mobile);
  }

  Future<void> deleteUser(String mobile) async {
    final box = Hive.box<AppUser>(usersBox);
    await box.delete(mobile);
  }

  // -------------------------
  // MATERNAL RECORDS STORAGE
  // -------------------------

 }
