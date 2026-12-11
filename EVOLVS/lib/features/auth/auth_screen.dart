import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../about/about_us_screen.dart';
import '../../core/app_shared.dart';
import '../navigation/main_navigation_shell.dart';

class AuthScreen extends StatefulWidget {
  final bool isLogin;

  const AuthScreen({
    super.key,
    this.isLogin = false,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  late bool _isLoginMode;

  bool _obscurePassword = true;
  bool _isLoading = false;

  static const Color _purple = Color(0xFF9C00F5);
  static const Color _deepPurple = Color(0xFF7100D9);
  static const Color _black = Color(0xFF08060C);
  static const Color _fieldColor = Color(0xFFF0F0F7);

  @override
  void initState() {
    super.initState();
    _isLoginMode = widget.isLogin;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  String _friendlyAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Please use a stronger password.';
      case 'network-request-failed':
        return 'Network error. Check your internet connection.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      default:
        return e.message ?? 'Authentication failed. Please try again.';
    }
  }

  Future<void> _submitEmailAuth() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final auth = FirebaseAuth.instance;
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      if (_isLoginMode) {
        await auth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
      } else {
        final credential = await auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );

        final name = _nameController.text.trim();

        if (name.isNotEmpty) {
          await credential.user?.updateDisplayName(name);
        }
      }

      if (!mounted) return;
      _openMainApp();
    } on FirebaseAuthException catch (e) {
      _showMessage(_friendlyAuthError(e));
    } catch (_) {
      _showMessage('Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    setState(() => _isLoading = true);

    try {
      final googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) return;

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      if (!mounted) return;
      _openMainApp();
    } on FirebaseAuthException catch (e) {
      _showMessage(_friendlyAuthError(e));
    } catch (_) {
      _showMessage(
        'Google sign-in failed. Check your Firebase and Google OAuth setup.',
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _resetPassword() async {
    final email = _emailController.text.trim();

    if (email.isEmpty || !email.contains('@')) {
      _showMessage('Enter your email address first.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: email,
      );

      _showMessage('Password reset email sent. Check your inbox.');
    } on FirebaseAuthException catch (e) {
      _showMessage(_friendlyAuthError(e));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _openMainApp() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const MainNavigationShell(),
      ),
          (_) => false,
    );
  }

  void _toggleMode() {
    if (_isLoading) return;

    setState(() {
      _isLoginMode = !_isLoginMode;
      _formKey.currentState?.reset();
      _passwordController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _purple,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFB51BFA),
              Color(0xFF8A00E8),
              Color(0xFF6900C8),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
            child: Column(
              children: [
                _buildTopInformation(),

                const SizedBox(height: 42),

                Text(
                  "DON'T JUST SCROLL. EVOLV.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -1.2,
                  ),
                ),

                const SizedBox(height: 12),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'Discover skills, share what you know, and connect '
                        'with people who help you grow.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.92),
                      fontSize: 15,
                      height: 1.45,
                    ),
                  ),
                ),

                const SizedBox(height: 62),

                _buildAuthenticationCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // TOP INFORMATION BANNER

  Widget _buildTopInformation() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _black,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(
              Icons.info_outline,
              color: _black,
              size: 27,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AboutUsScreen(),
                ),
              );
            },
          ),

          const Spacer(),

          ElevatedButton.icon(
            onPressed: _isLoading ? null : _toggleMode,
            icon: const Icon(
              Icons.person_outline,
              size: 20,
            ),
            label: Text(
              _isLoginMode ? 'Start Evolving' : 'Create Account',
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w800,
                fontSize: 14,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8435E9),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 13,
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

  // MAIN AUTHENTICATION CARD

  Widget _buildAuthenticationCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.13),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildWelcomeHeader(),

          Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  if (!_isLoginMode) ...[
                    _buildInputField(
                      controller: _nameController,
                      hint: 'Enter your full name',
                      icon: Icons.person_outline,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your full name.';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                  ],

                  _buildInputField(
                    controller: _emailController,
                    hint: 'Enter your email',
                    icon: Icons.mail_outline,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      final email = value?.trim() ?? '';

                      if (email.isEmpty ||
                          !email.contains('@') ||
                          !email.contains('.')) {
                        return 'Please enter a valid email address.';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  _buildInputField(
                    controller: _passwordController,
                    hint: _isLoginMode
                        ? 'Enter your password'
                        : 'Create a password',
                    icon: Icons.lock_outline,
                    obscureText: _obscurePassword,
                    suffix: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password.';
                      }

                      if (!_isLoginMode && value.length < 6) {
                        return 'Password must contain at least 6 characters.';
                      }

                      return null;
                    },
                  ),

                  if (!_isLoginMode) ...[
                    const SizedBox(height: 10),
                    _buildPasswordStrength(),
                  ],

                  if (_isLoginMode) ...[
                    const SizedBox(height: 4),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: _isLoading ? null : _resetPassword,
                        child: const Text(
                          'Forgot password?',
                          style: TextStyle(
                            color: _deepPurple,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 22),

                  _buildPrimaryButton(),

                  const SizedBox(height: 28),

                  _buildDivider(),

                  const SizedBox(height: 22),

                  _buildSocialButtons(),

                  const SizedBox(height: 26),

                  _buildBottomLoginText(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PURPLE WELCOME HEADER

  Widget _buildWelcomeHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(28, 55, 28, 82),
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
          top: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _isLoginMode ? 'WELCOME BACK' : 'WELCOME',
            style: GoogleFonts.inter(
              fontSize: 38,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -1.6,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            _isLoginMode
                ? 'Your journey continues here.\nKeep learning. Keep evolving.'
                : 'Your feed is waiting.\nBut this time, make it count.',
            style: GoogleFonts.inter(
              color: Colors.white.withOpacity(0.95),
              fontSize: 15,
              height: 1.7,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // INPUT FIELD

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
        fontSize: 15,
        color: _black,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: _fieldColor,
        hintText: hint,
        hintStyle: GoogleFonts.inter(
          color: const Color(0xFF888895),
          fontSize: 15,
        ),
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF666672),
          size: 25,
        ),
        suffixIcon: suffix,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 22,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: _purple,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: Colors.redAccent,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: Colors.redAccent,
          ),
        ),
      ),
    );
  }

  // PASSWORD STRENGTH INDICATOR

  Widget _buildPasswordStrength() {
    final password = _passwordController.text;

    final strength = password.isEmpty
        ? 0
        : password.length < 6
        ? 1
        : password.length < 10
        ? 2
        : 3;

    return Row(
      children: List.generate(3, (index) {
        return Expanded(
          child: Container(
            height: 6,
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
  }

  // MAIN BUTTON

  Widget _buildPrimaryButton() {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _submitEmailAuth,
        style: ElevatedButton.styleFrom(
          backgroundColor: _black,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
          width: 23,
          height: 23,
          child: CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 2,
          ),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _isLoginMode ? 'Login' : 'Create Account',
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(width: 12),
            const Icon(
              Icons.arrow_forward,
              size: 23,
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
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            'Or continue with',
            style: GoogleFonts.inter(
              color: Colors.grey.shade600,
              fontSize: 14,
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

  // GOOGLE AND EMAIL OPTIONS

  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 78,
            child: OutlinedButton(
              onPressed: _isLoading ? null : _signInWithGoogle,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(
                  color: Color(0xFFE0E0E5),
                  width: 1.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'G',
                    style: TextStyle(
                      fontSize: 31,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF4285F4),
                    ),
                  ),
                  Text(
                    'Continue with Google',
                    textAlign: TextAlign.center,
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

        const SizedBox(width: 10),

        Expanded(
          child: SizedBox(
            height: 78,
            child: OutlinedButton(
              onPressed: _isLoading
                  ? null
                  : () {
                _showMessage(
                  'Email OTP sign-in is not configured yet. '
                      'Use email and password for now.',
                );
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(
                  color: Color(0xFFE0E0E5),
                  width: 1.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.mail_outline,
                    color: Color(0xFF55555D),
                    size: 28,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Email OTP',
                    style: GoogleFonts.inter(
                      color: _black,
                      fontSize: 13,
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

  // LOGIN / SIGNUP SWITCH

  Widget _buildBottomLoginText() {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          _isLoginMode
              ? "Don't have an account? "
              : 'Already have an account? ',
          style: GoogleFonts.inter(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
        ),
        GestureDetector(
          onTap: _toggleMode,
          child: Text(
            _isLoginMode ? 'Sign up' : 'Login',
            style: GoogleFonts.inter(
              color: _deepPurple,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }
}