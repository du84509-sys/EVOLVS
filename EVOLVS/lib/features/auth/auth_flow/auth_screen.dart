import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'auth_controller.dart';
import '../../../app/routes/app_routes.dart';

class AuthScreen extends GetView<AuthController> {
  const AuthScreen({super.key});

  static const Color _purple = Color(0xFF9C00F5);
  static const Color _deepPurple = Color(0xFF7100D9);
  static const Color _black = Color(0xFF08060C);
  static const Color _fieldColor = Color(0xFFF0F0F7);

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: Container(
                color: _purple,
                child: Column(
                  children: [
                    _buildTopInformation(),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(
                          14,
                          20,
                          14,
                          20,
                        ),
                        child: Column(
                          children: [
                            Text(
                              "DON'T JUST SCROLL. EVOLV.",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.bebasNeue(
                                color: Colors.white,
                                fontSize: 40.0,
                                height: 0.95,
                                letterSpacing: 0.8,
                                fontWeight: FontWeight.w700,
                                shadows: [
                                  const Shadow(
                                    offset: Offset(0, 0.5),
                                    blurRadius: 0.5,
                                    color: Colors.white,
                                  ),
                                  const Shadow(
                                    offset: Offset(0.5, 0),
                                    blurRadius: 0.5,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            _buildAuthenticationCard(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // TOP INFORMATION BAR

  Widget _buildTopInformation() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _black,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: 'About us',
            icon: const Icon(
              Icons.info_outline,
              color: _black,
              size: 25,
            ),
            onPressed: controller.isLoading
                ? null
                : () => Get.toNamed(AppRoutes.about),
          ),

          const Spacer(),

          ElevatedButton.icon(
            onPressed: controller.isLoading
                ? null
                : controller.toggleMode,
            icon: const Icon(
              Icons.person_outline,
              size: 19,
            ),
            label: Text(
              controller.isLoginMode
                  ? 'Create Account'
                  : 'Sign In',
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: _deepPurple,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 11,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(13),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // AUTHENTICATION CARD

  Widget _buildAuthenticationCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.13),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildWelcomeHeader(),

          Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              22,
              20,
              22,
            ),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  if (controller.mode ==
                      AuthMode.forgotPassword ||
                      controller.mode == AuthMode.emailOtp) ...[
                    _buildInputField(
                      controller: controller.emailController,
                      hint: controller.mode ==
                          AuthMode.forgotPassword
                          ? 'Enter registered email'
                          : 'Email address',
                      icon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                      validator: controller.validateEmail,
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: controller.isLoading
                            ? null
                            : controller.submitOtp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          controller.mode ==
                              AuthMode.forgotPassword
                              ? 'Send OTP →'
                              : 'Send Email OTP →',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    TextButton(
                      onPressed: controller.isLoading
                          ? null
                          : controller.backToLogin,
                      child: Text(
                        '← Back to Login',
                        style: GoogleFonts.inter(
                          color: _deepPurple,
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ] else ...[
                    if (!controller.isLoginMode) ...[
                      _buildInputField(
                        controller: controller.nameController,
                        hint: 'Enter your full name',
                        icon: Icons.person_outline,
                        validator: controller.validateName,
                      ),

                      const SizedBox(height: 10),
                    ],

                    // EMAIL FIELD

                    _buildInputField(
                      controller: controller.emailController,
                      hint: 'Enter your email',
                      icon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                      validator: controller.validateEmail,
                    ),

                    const SizedBox(height: 10),

                    // PASSWORD FIELD

                    _buildInputField(
                      controller: controller.passwordController,
                      hint: controller.isLoginMode
                          ? 'Enter your password'
                          : 'Create a password',
                      icon: Icons.lock_outline,
                      obscureText: controller.obscurePassword,
                      suffix: IconButton(
                        onPressed:
                        controller.togglePasswordVisibility,
                        icon: Icon(
                          controller.obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      validator: controller.validatePassword,
                    ),

                    if (!controller.isLoginMode) ...[
                      const SizedBox(height: 10),
                      _buildPasswordStrength(),
                    ],

                    // FORGOT PASSWORD

                    if (controller.isLoginMode)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: controller.isLoading
                              ? null
                              : controller.resetPassword,
                          child: const Text(
                            'Forgot password?',
                            style: TextStyle(
                              color: _deepPurple,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),

                    const SizedBox(height: 12),

                    _buildPrimaryButton(),
                  ],

                  const SizedBox(height: 18),

                  _buildDivider(),

                  const SizedBox(height: 16),

                  _buildSocialButtons(),

                  const SizedBox(height: 18),

                  _buildBottomLoginText(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WELCOME HEADER

  Widget _buildWelcomeHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        22,
        28,
        22,
        30,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFB000F5),
            Color(0xFF9200ED),
            Color(0xFF7900E7),
          ],
        ),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(26),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            controller.mode == AuthMode.forgotPassword ||
                controller.mode == AuthMode.emailOtp
                ? 'WELCOME'
                : (controller.isLoginMode
                ? 'WELCOME BACK'
                : 'WELCOME'),
            style: GoogleFonts.inter(
              fontSize: 25,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -1.3,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            controller.mode == AuthMode.forgotPassword ||
                controller.mode == AuthMode.emailOtp
                ? 'Your feed is waiting.\nBut this time, make it count.'
                : (controller.isLoginMode
                ? 'Your journey continues here.\nKeep learning. Keep evolving.'
                : 'Your feed is waiting.\nBut this time, make it count.'),
            style: GoogleFonts.inter(
              color: Colors.white.withOpacity(0.95),
              fontSize: 14,
              height: 1.45,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // REUSABLE INPUT FIELD

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffix,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
      style: GoogleFonts.inter(
        fontSize: 14,
        color: _black,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: _fieldColor,
        hintText: hint,
        hintStyle: GoogleFonts.inter(
          color: const Color(0xFF888895),
          fontSize: 14,
        ),
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF666672),
          size: 22,
        ),
        suffixIcon: suffix,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 17,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: _purple,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Colors.redAccent,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Colors.redAccent,
          ),
        ),
      ),
    );
  }

  // PASSWORD STRENGTH INDICATOR

  Widget _buildPasswordStrength() {
    return Obx(() {
      final strength = controller.passwordStrength;

      return Row(
        children: List.generate(3, (index) {
          return Expanded(
            child: Container(
              height: 5,
              margin: EdgeInsets.only(
                right: index == 2 ? 0 : 6,
              ),
              decoration: BoxDecoration(
                color: index < strength
                    ? _purple
                    : const Color(0xFFE2E2E8),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }),
      );
    });
  }

  // PRIMARY BUTTON

  Widget _buildPrimaryButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: controller.isLoading
            ? null
            : controller.submitEmailAuth,
        style: ElevatedButton.styleFrom(
          backgroundColor: _black,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: controller.isLoading
            ? const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 2,
          ),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              controller.isLoginMode
                  ? 'Login'
                  : 'Create Account',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(width: 10),
            const Icon(
              Icons.arrow_forward,
              size: 21,
            ),
          ],
        ),
      ),
    );
  }

  // DIVIDER

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(
          child: Divider(
            color: Color(0xFFD9D9DF),
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Or continue with',
            style: GoogleFonts.inter(
              color: Colors.grey.shade600,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const Expanded(
          child: Divider(
            color: Color(0xFFD9D9DF),
            thickness: 1,
          ),
        ),
      ],
    );
  }

  // SOCIAL BUTTONS

  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 52,
            child: OutlinedButton(
              onPressed: controller.isLoading
                  ? null
                  : controller.signInWithGoogle,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 4,
                ),
                side: const BorderSide(
                  color: Color(0xFFE0E0E5),
                  width: 1.3,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        'G',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF4285F4),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 4),

                  Flexible(
                    child: Text(
                      'Google',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        color: _black,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: SizedBox(
            height: 52,
            child: OutlinedButton(
              onPressed: controller.isLoading
                  ? null
                  : controller.selectEmailOtp,
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: controller.mode == AuthMode.emailOtp
                      ? _deepPurple
                      : const Color(0xFFE0E0E5),
                  width: controller.mode == AuthMode.emailOtp
                      ? 1.8
                      : 1.3,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.mail_outline,
                    color: Color(0xFF55555D),
                    size: 22,
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'Email OTP',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      color: _black,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // BOTTOM LOGIN / REGISTER TEXT

  Widget _buildBottomLoginText() {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          controller.isLoginMode
              ? "Don't have an account? "
              : 'Already have an account? ',
          style: GoogleFonts.inter(
            color: Colors.grey.shade600,
            fontSize: 13,
          ),
        ),

        GestureDetector(
          onTap: controller.toggleMode,
          child: Text(
            controller.isLoginMode ? 'Sign up' : 'Login',
            style: GoogleFonts.inter(
              color: _deepPurple,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }
}
