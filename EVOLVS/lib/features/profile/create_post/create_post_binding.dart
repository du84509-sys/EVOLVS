import 'package:get/get.dart';

import '../profile_controller.dart';
import 'create_post_controller.dart';

class CreatePostBinding extends Bindings {
  @override
  void dependencies() {
    final profile = Get.find<ProfileController>();
    Get.lazyPut<CreatePostController>(
      () => CreatePostController(
        {...profile.canDoSkills, ...profile.curiositySkills}.toList(),
      ),
    );
  }
}
