import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/app_shared.dart';
import 'features/landing/landing_screen.dart';

class EvolvsApp extends StatelessWidget {
const EvolvsApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'evolvs',
debugShowCheckedModeBanner: false,
theme: ThemeData(
scaffoldBackgroundColor: AppColors.appBackground,
primaryColor: AppColors.accentPurple,
fontFamily: GoogleFonts.inter().fontFamily,
),
home: const LandingScreen(),
);
}
}

/// ==============================================================
/// 5. LANDING SCREEN (First screen on app open)
/// ==============================================================
