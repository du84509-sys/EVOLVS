import 'package:get/get.dart';

import '../discover/discover_binding.dart';
import '../home/home_binding.dart';
import '../profile/profile_binding.dart';
import 'navigation_controller.dart';

class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    HomeBinding().dependencies();
    DiscoverBinding().dependencies();
    ProfileBinding().dependencies();
    Get.lazyPut<NavigationController>(() => NavigationController());
  }
}
