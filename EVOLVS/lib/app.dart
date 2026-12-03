import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'modules/shell/main_navigation_shell.dart';

class EvolvsApp extends StatelessWidget {
  const EvolvsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'evolvs',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const MainNavigationShell(),
    );
  }
}
