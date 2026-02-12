import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'hive_service.dart';

class SyncService {
  final _firestore = FirebaseFirestore.instance;

  // Check if internet is available
  Future<bool> _hasInternet() async {
    final connectivity = await Connectivity().checkConnectivity();
    return connectivity == ConnectivityResult.mobile ||
        connectivity == ConnectivityResult.wifi;
  }

  // Upload unsynced Hive records → Firestore
  Future<void> syncMaternalRecords() async {
    if (!await _hasInternet()) return;
  }
}
