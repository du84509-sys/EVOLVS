import 'package:get/get.dart';

import '../discover/discover_binding.dart';
import 'my_learning_controller.dart';

class MyLearningBinding extends Bindings {
  @override
  void dependencies() {
    DiscoverBinding(tag: DiscoverBinding.learningTag).dependencies();
    Get.lazyPut<MyLearningController>(() => MyLearningController());
  }
}
