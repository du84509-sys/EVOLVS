import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../auth_api_service.dart';

import '../../../app/routes/app_routes.dart';

enum AuthMode { login, register, forgotPassword, emailOtp }

class AuthController extends GetxController {
  AuthController({
    required AuthApiService authApi,
    bool initialIsLogin = false,
  })  : _authApi = authApi,
        _isLoginMode = initialIsLogin.obs,
        _mode = (initialIsLogin
            ? AuthMode.login
            : AuthMode.register)
            .obs;

  final AuthApiService _authApi;

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final RxBool _isLoginMode;
  final Rx<AuthMode> _mode;

  final RxBool _obscurePassword = true.obs;
  final RxBool _isLoading = false.obs;
  final RxInt _passwordStrength = 0.obs;

  bool get isLoginMode => _isLoginMode.value;
  AuthMode get mode => _mode.value;
  bool get obscurePassword => _obscurePassword.value;
  bool get isLoading => _isLoading.value;
  int get passwordStrength => _passwordStrength.value;

  @override
  void onInit() {
    super.onInit();
    passwordController.addListener(_updatePasswordStrength);
  }

  @override
  void onClose() {
    passwordController.removeListener(_updatePasswordStrength);

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    _authApi.dispose();

    super.onClose();
  }

  // PASSWORD STRENGTH

  void _updatePasswordStrength() {
    final length = passwordController.text.length;

    _passwordStrength.value = length == 0
        ? 0
        : length < 6
        ? 1
        : length < 10
        ? 2
        : 3;
  }

  // VALIDATION

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your full name.';
    }

    return null;
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';

    if (email.isEmpty ||
        !email.contains('@') ||
        !email.contains('.')) {
      return 'Please enter a valid email address.';
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password.';
    }

    if (!isLoginMode && value.length < 6) {
      return 'Password must contain at least 6 characters.';
    }

    return null;
  }

  // PASSWORD VISIBILITY

  void togglePasswordVisibility() {
    _obscurePassword.toggle();
  }

  // SWITCH LOGIN AND REGISTER

  void toggleMode() {
    if (isClosed || isLoading) return;

    _isLoginMode.value = !isLoginMode;

    _mode.value = isLoginMode
        ? AuthMode.login
        : AuthMode.register;

    formKey.currentState?.reset();
    passwordController.clear();
  }

  // FORGOT PASSWORD

  void resetPassword() {
    if (isClosed || isLoading) return;

    _mode.value = AuthMode.forgotPassword;
  }

  // EMAIL OTP

  void selectEmailOtp() {
    if (isClosed || isLoading) return;

    _mode.value = AuthMode.emailOtp;
  }

  // BACK TO LOGIN

  void backToLogin() {
    if (isClosed || isLoading) return;

    _mode.value = AuthMode.login;
    _isLoginMode.value = true;
  }

  // SUBMIT OTP
  // TODO: Integrate the OTP backend endpoints.

  void submitOtp() {
    if (isClosed ||
        isLoading ||
        formKey.currentState?.validate() != true) {
      return;
    }

    if (mode == AuthMode.forgotPassword) {
      _showMessage(
        'Password reset OTP is not connected to the backend yet.',
      );
    } else if (mode == AuthMode.emailOtp) {
      _showMessage(
        'Email login OTP is not connected to the backend yet.',
      );
    }
  }

  // SHOW MESSAGE

  void _showMessage(String message) {
    if (isClosed) return;

    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }

    Get.rawSnackbar(
      message: message,
      snackPosition: SnackPosition.BOTTOM,
      snackStyle: SnackStyle.FLOATING,
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
      duration: const Duration(seconds: 3),
    );
  }

  // FIREBASE ERROR HANDLING

  String _friendlyAuthError(FirebaseAuthException error) {
    switch (error.code) {
      case 'network-request-failed':
        return 'Network error. Check your internet connection.';

      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';

      default:
        return error.message ??
            'Authentication failed. Please try again.';
    }
  }

  // EMAIL LOGIN AND REGISTER

  Future<void> submitEmailAuth() async {
    if (isClosed ||
        isLoading ||
        formKey.currentState?.validate() != true) {
      return;
    }

    _isLoading.value = true;

    try {
      final email = emailController.text.trim();
      final password = passwordController.text;

      if (isLoginMode) {
        _showMessage('Connecting to server...');

        final response = await _authApi.login(
          email: email,
          password: password,
        );

        if (isClosed) return;

        final token = await _authApi.getToken();

        if (isClosed) return;

        if (token == null || token.isEmpty) {
          _showMessage(
            'Login response received, but no authentication '
                'token was found. Please check your backend login response.',
          );

          return;
        }

        _showMessage(
          response['message']?.toString() ??
              'Login successful!',
        );

        final completed =
        await _authApi.hasCompletedOnboarding();

        if (isClosed) return;

        if (completed) {
          _openMainApp();
        } else {
          _openOnboarding(email);
        }
      } else {
        final response = await _authApi.register(
          email: email,
          password: password,
        );

        if (isClosed) return;

        _showMessage(
          response['message']?.toString() ??
              'Registration successful!',
        );

        _openOnboarding(email);
      }
    } on AuthApiException catch (error) {
      _showMessage(error.message);
    } catch (error) {
      _showMessage('Something went wrong: $error');
    } finally {
      if (!isClosed) {
        _isLoading.value = false;
      }
    }
  }

  // GOOGLE SIGN IN

  Future<void> signInWithGoogle() async {
    if (isClosed || isLoading) return;

    _isLoading.value = true;

    try {
      final googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize();

      if (isClosed) return;

      final googleUser = await googleSignIn.authenticate();

      if (isClosed) return;

      final googleAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      if (isClosed) return;

      _openMainApp();
    } on FirebaseAuthException catch (error) {
      _showMessage(_friendlyAuthError(error));
    } catch (error) {
      _showMessage('Google sign-in failed: $error');
    } finally {
      if (!isClosed) {
        _isLoading.value = false;
      }
    }
  }

  // OPEN ONBOARDING

  void _openOnboarding(String email) {
    if (isClosed) return;

    Get.offNamed(
      '/identity-onboarding',
      arguments: {'userEmail': email},
    );
  }

  // OPEN MAIN APPLICATION

  void _openMainApp() {
    if (isClosed) return;

    Get.offAllNamed(AppRoutes.navigation);
  }
}