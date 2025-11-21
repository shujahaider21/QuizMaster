import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  static Future<void> init() async {
    // IMPORTANT: Place your platform config files in platform folders.
    // This method relies on firebase_core auto-configuration via the platform files.
    try {
      await Firebase.initializeApp();
      if (kDebugMode) {
        // debug print
        print('Firebase initialized');
      }
    } catch (e) {
      if (kDebugMode) print('Firebase init error: $e');
      rethrow;
    }
  }
}
