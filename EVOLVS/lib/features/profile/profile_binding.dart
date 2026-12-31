import 'package:get/get.dart';

import 'profile_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    final data = Get.arguments;
    Get.lazyPut<ProfileController>(
      () => ProfileController(data is ProfileData ? data : const ProfileData()),
    );
  }
}
