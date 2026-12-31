import 'package:get/get.dart';

import '../profile_controller.dart';
import 'edit_profile_controller.dart';

class EditProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditProfileController(Get.find<ProfileController>()));
  }
}
