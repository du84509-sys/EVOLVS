import 'package:get/get.dart';

import 'discover_controller.dart';

class DiscoverBinding extends Bindings {
  DiscoverBinding({this.tag});

  static const learningTag = 'learning-discover';

  final String? tag;

  @override
  void dependencies() {
    Get.lazyPut<DiscoverController>(DiscoverController.new, tag: tag);
  }
}
