import 'package:get/get.dart';

class MyLearningController extends GetxController {
  final currentNavIndex = 2.obs;
  final selectedPeriodIndex = 0.obs;
  final showAllTopics = true.obs;

  final topics = const [
    'Python', 'Cybersecurity', 'AI/ML', 'UI/UX', '3D', 'Animation',
    'Photography', 'Storytelling', 'Entrepreneurship',
  ];
  final skills = const ['Python', 'AI/ML', 'UI/UX', 'Photography'];

  void selectNav(int index) {
    if (index >= 0 && index < 4) currentNavIndex.value = index;
  }

  void selectPeriod(int index) {
    if (index == 0 || index == 1) selectedPeriodIndex.value = index;
  }

  void toggleTopics() => showAllTopics.toggle();
}
