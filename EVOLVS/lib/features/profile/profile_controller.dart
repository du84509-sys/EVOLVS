import 'package:get/get.dart';

class ProfileController extends GetxController {
  final selectedTab = 0.obs;

  final name = 'Dhruv Upadhyay';
  final handle = '@dhruvupadhyay';
  final role = 'Student';
  final country = 'India';
  final avatarUrl =
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200';

  final postsCount = 0;
  final connectionsCount = 0;
  final skillsCount = 9;

  final canDoSkills = const ['Python', 'AI/ML', 'UI/UX', 'Photography'];
  final curiositySkills = const [
    'Python', 'Cybersecurity', 'AI/ML', 'UI/UX', '3D', 'Animation',
    'Photography', 'Storytelling', 'Entrepreneurship',
  ];

  void selectTab(int index) {
    if (index >= 0 && index < 3) selectedTab.value = index;
  }
}
