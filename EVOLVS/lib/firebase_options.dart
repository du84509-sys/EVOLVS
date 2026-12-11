// File generated for Evolvs App.
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return const FirebaseOptions(
        apiKey: 'AIzaSyMockKeyForEvolvsAppWeb12345',
        appId: '1:1234567890:web:abcdef1234567890',
        messagingSenderId: '1234567890',
        projectId: 'evolvs-app',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return const FirebaseOptions(
          apiKey: 'AIzaSyMockKeyForEvolvsAppAndroid12345',
          appId: '1:1234567890:android:abcdef1234567890',
          messagingSenderId: '1234567890',
          projectId: 'evolvs-app',
        );
      case TargetPlatform.iOS:
        return const FirebaseOptions(
          apiKey: 'AIzaSyMockKeyForEvolvsAppIOS12345',
          appId: '1:1234567890:ios:abcdef1234567890',
          messagingSenderId: '1234567890',
          projectId: 'evolvs-app',
        );
      case TargetPlatform.macOS:
        return const FirebaseOptions(
          apiKey: 'AIzaSyMockKeyForEvolvsAppMac12345',
          appId: '1:1234567890:web:abcdef1234567890',
          messagingSenderId: '1234567890',
          projectId: 'evolvs-app',
        );
      case TargetPlatform.windows:
        return const FirebaseOptions(
          apiKey: 'AIzaSyMockKeyForEvolvsAppWin12345',
          appId: '1:1234567890:web:abcdef1234567890',
          messagingSenderId: '1234567890',
          projectId: 'evolvs-app',
        );
      case TargetPlatform.linux:
        return const FirebaseOptions(
          apiKey: 'AIzaSyMockKeyForEvolvsAppLinux12345',
          appId: '1:1234567890:web:abcdef1234567890',
          messagingSenderId: '1234567890',
          projectId: 'evolvs-app',
        );
      case TargetPlatform.fuchsia:
        return const FirebaseOptions(
          apiKey: 'AIzaSyMockKeyForEvolvsAppFuchsia12345',
          appId: '1:1234567890:web:abcdef1234567890',
          messagingSenderId: '1234567890',
          projectId: 'evolvs-app',
        );
    }
  }
}
