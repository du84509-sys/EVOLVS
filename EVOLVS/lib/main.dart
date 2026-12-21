import 'package:flutter/material.dart';
import 'app.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    Future<void> main() async {
      WidgetsFlutterBinding.ensureInitialized();

      runApp(const EvolvsApp());
    }
  } catch (e) {
    debugPrint('Firebase initialization warning: $e');
  }
  runApp(const EvolvsApp());
}
