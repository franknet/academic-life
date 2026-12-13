import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Connects Firebase Auth and Cloud Firestore to local Firebase Emulators
/// when `USE_FIREBASE_EMULATOR=true` is provided via `--dart-define` /
/// `--dart-define-from-file`.
class FirebaseEmulatorConfig {
  static const bool useEmulator = bool.fromEnvironment(
    'USE_FIREBASE_EMULATOR',
    defaultValue: false,
  );

  static const String _configuredHost = String.fromEnvironment(
    'FIREBASE_EMULATOR_HOST',
    defaultValue: '',
  );

  static const int authPort = int.fromEnvironment(
    'FIREBASE_AUTH_EMULATOR_PORT',
    defaultValue: 9000,
  );

  static const int firestorePort = int.fromEnvironment(
    'FIREBASE_FIRESTORE_EMULATOR_PORT',
    defaultValue: 9001,
  );

  static String get host {
    if (_configuredHost.isNotEmpty) return _configuredHost;
    if (kIsWeb) return 'localhost';
    if (defaultTargetPlatform == TargetPlatform.android) return '10.0.2.2';
    return 'localhost';
  }

  static Future<void> connectIfEnabled() async {
    if (!useEmulator) return;

    final resolvedHost = host;
    await FirebaseAuth.instance.useAuthEmulator(resolvedHost, authPort);
    FirebaseFirestore.instance.useFirestoreEmulator(
      resolvedHost,
      firestorePort,
    );

    log(
      'Connected to Firebase Emulators (host: $resolvedHost, auth: $authPort, firestore: $firestorePort)',
      name: 'FirebaseEmulatorConfig',
    );
  }
}
