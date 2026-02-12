import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:maatricare/models/user_model.dart';
import 'package:maatricare/services/hive_service.dart';
import 'package:hive/hive.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  // ---------------------------------------------------------------
  // REGISTER USER
  // ---------------------------------------------------------------
  static Future<String> registerUser(AppUser user) async {
    try {
      // 🔐 Create account in Firebase Auth
      UserCredential cred =
          await _auth.createUserWithEmailAndPassword(
        email: user.email!,
        password: user.password,
      );

      String uid = cred.user!.uid;

      // ☁️ Store user profile in Firestore
      await _firestore.collection("health_workers").doc(uid).set({
        "uid": uid,
        "name": user.name,
        "mobile": user.mobile,
        "email": user.email,
        "workerId": user.workerId,
        "role": user.role,
        "district": user.district,
        "phcLocality": user.phcLocality,
        "phcArea": user.phcArea,
        "createdAt": FieldValue.serverTimestamp(),
      });

      // 📦 Save locally for offline login
      await HiveService().saveUser(user);

      return "success";
    } on FirebaseAuthException catch (e) {
      return e.message ?? "Signup failed";
    } catch (e) {
      return "Something went wrong";
    }
  }

  // ---------------------------------------------------------------
  // FIREBASE LOGIN
  // ---------------------------------------------------------------
  static Future<AppUser?> loginFirebase(
      String email, String password) async {
    try {
      // 🔐 Sign in via Firebase Auth
      UserCredential cred =
          await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      String uid = cred.user!.uid;

      // ☁️ Fetch user profile from Firestore
      DocumentSnapshot snap = await _firestore
          .collection("health_workers")
          .doc(uid)
          .get();

      if (!snap.exists) return null;

      final data =
          snap.data() as Map<String, dynamic>;

      AppUser user = AppUser(
        name: data["name"] ?? "",
        mobile: data["mobile"] ?? "",
        password: password,
        email: data["email"] ?? "",
        workerId: data["workerId"] ?? "",
        role: data["role"] ?? "",
        district: data["district"] ?? "",
        phcLocality: data["phcLocality"] ?? "",
        phcArea: data["phcArea"] ?? "",
      );

      // 📦 Save locally for offline login
      await HiveService().saveUser(user);

      return user;
    } on FirebaseAuthException {
      return null;
    } catch (_) {
      return null;
    }
  }

  // ---------------------------------------------------------------
  // OFFLINE LOGIN (Hive)
  // ---------------------------------------------------------------
  static AppUser? loginOffline(
      String email, String password) {
    try {
      final box =
          Hive.box<AppUser>(HiveService.usersBox);

      for (var u in box.values) {
        if ((u.email?.trim() == email.trim()) &&
            (u.password.trim() == password.trim())) {
          return u;
        }
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  // ---------------------------------------------------------------
  // LOGOUT
  // ---------------------------------------------------------------
  static Future<void> logout() async {
    await _auth.signOut();

    final box = Hive.box(HiveService.appBox);
    await box.put('isLoggedIn', false);
  }
}
