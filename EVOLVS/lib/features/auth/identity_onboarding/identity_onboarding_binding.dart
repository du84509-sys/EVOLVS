import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../auth_api_service.dart';
import 'identity_onboarding_controller.dart';

class IdentityOnboardingBinding extends Bindings {
  IdentityOnboardingBinding({this.userEmail});

  final String? userEmail;

  @override
  void dependencies() {
    final arguments = Get.arguments;

    final emailArgument =
    arguments is Map ? arguments['userEmail'] : null;

    final email = userEmail ??
        (emailArgument is String ? emailArgument : '');

    Get.lazyPut<IdentityOnboardingController>(
          () => IdentityOnboardingController(
        userEmail: email,
        authApi: AuthApiService(),
        imagePicker: ImagePicker(),
      ),
    );
  }
}
