import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../auth/auth_api_service.dart';

class SettingsController extends GetxController {
  void openAboutUs() {
    Get.toNamed(AppRoutes.about);
  }

  final isHelpOpen = false.obs;

  void openHelp() {
    isHelpOpen.value = true;
  }

  void closeHelp() {
    isHelpOpen.value = false;
  }

  Future<void> logout() async {
    final authApi = AuthApiService();

    try {
      await authApi.logout();
      await FirebaseAuth.instance.signOut();

      Get.offAllNamed(
        AppRoutes.auth,
        arguments: {'isLogin': true},
      );
    } catch (_) {
      Get.snackbar(
        'Logout Failed',
        'Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      authApi.dispose();
    }
  }

  void deleteAccount() {
    Get.snackbar(
      'Delete Account',
      'API is not connected yet.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}