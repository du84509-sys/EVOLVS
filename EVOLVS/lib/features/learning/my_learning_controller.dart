import 'package:get/get.dart';

import '../navigation/navigation_controller.dart';

class MyLearningController extends GetxController {
  final selectedPeriodIndex = 0.obs;
  final showAllTopics = true.obs;

  final topics = const [
    'Python', 'Cybersecurity', 'AI/ML', 'UI/UX', '3D', 'Animation',
    'Photography', 'Storytelling', 'Entrepreneurship',
  ];
  final skills = const ['Python', 'AI/ML', 'UI/UX', 'Photography'];

  void selectNav(int index) {
    Get.find<NavigationController>().changeTab(index);
    Get.back();
  }

  void selectPeriod(int index) {
    if (index == 0 || index == 1) selectedPeriodIndex.value = index;
  }

  void toggleTopics() => showAllTopics.toggle();
}
