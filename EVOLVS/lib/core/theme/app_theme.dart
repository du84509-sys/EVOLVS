import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
        scaffoldBackgroundColor: AppColors.appBackground,
        primaryColor: AppColors.accentPurple,
        fontFamily: GoogleFonts.inter().fontFamily,
      );
}
