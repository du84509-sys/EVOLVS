import 'package:get/get.dart';

import 'settings_controller.dart';
import 'help_support/help_support_binding.dart';

class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingsController>(
          () => SettingsController(),
    );
    HelpSupportBinding().dependencies();
  }
}