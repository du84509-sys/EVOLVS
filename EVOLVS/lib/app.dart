import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

import 'core/app_shared.dart';
import 'features/auth/auth_api_service.dart';
import 'features/landing/landing_screen.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';

class EvolvsApp extends StatelessWidget {
  const EvolvsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'evolvs',
      debugShowCheckedModeBanner: false,
      getPages: AppPages.pages,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.appBackground,
        primaryColor: AppColors.primaryBrand,
        fontFamily: GoogleFonts.dmSans().fontFamily,
        textTheme: TextTheme(
          displayLarge: GoogleFonts.bebasNeue(),
          displayMedium: GoogleFonts.bebasNeue(),
          displaySmall: GoogleFonts.bebasNeue(),
          headlineLarge: GoogleFonts.bebasNeue(),
          headlineMedium: GoogleFonts.bebasNeue(),
          headlineSmall: GoogleFonts.bebasNeue(),
          bodyLarge: GoogleFonts.dmSans(),
          bodyMedium: GoogleFonts.dmSans(),
          bodySmall: GoogleFonts.dmSans(),
        ),
      ),
      home: const AuthCheckScreen(),
    );
  }
}

class AuthCheckScreen extends StatefulWidget {
  const AuthCheckScreen({super.key});

  @override
  State<AuthCheckScreen> createState() => _AuthCheckScreenState();
}

class _AuthCheckScreenState extends State<AuthCheckScreen> {
  bool _isLoggedIn = false;
  bool _isChecked = false;

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    try {
      final token = await AuthApiService().getToken();

      if (!mounted) return;

      setState(() {
        _isLoggedIn = token != null && token.isNotEmpty;
        _isChecked = true;
      });

      if (_isLoggedIn) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            Get.offAllNamed(AppRoutes.navigation);
          }
        });
      }
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _isLoggedIn = false;
        _isChecked = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isChecked) {
      return Scaffold(
        backgroundColor: AppColors.appBackground,
        body: Center(
          child: CircularProgressIndicator(
            color: AppColors.accentPurple,
          ),
        ),
      );
    }

    if (_isLoggedIn) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return const LandingScreen();
  }
}