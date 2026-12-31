import 'package:get/get.dart';

import 'app_routes.dart';
import '../../features/profile/edit_profile/edit_profile_binding.dart';
import '../../features/profile/edit_profile/edit_profile_screen.dart';
import '../../features/about/about_binding.dart';
import '../../features/about/about_us_screen.dart';
import '../../features/landing/landing_screen.dart';
import '../../features/navigation/main_navigation_shell.dart';
import '../../features/navigation/navigation_binding.dart';
import '../../features/auth/auth_flow/auth_binding.dart';
import '../../features/auth/auth_flow/auth_screen.dart';
import '../../features/learning/my_learning_binding.dart';
import '../../features/learning/my_learning_screen.dart';
import '../../features/auth/identity_onboarding/identity_onboarding_binding.dart';
import '../../features/auth/identity_onboarding/identity_onboarding_screen.dart';
import '../../features/notification/notification_binding.dart';
import '../../features/notification/notification_screen.dart';
import '../../features/chat/chat_binding.dart';
import '../../features/chat/chat_screen.dart';

abstract class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.editProfile,
      page: () => const EditProfileScreen(),
      binding: EditProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.about,
      page: () => const AboutUsScreen(),
      binding: AboutBinding(),
    ),
    GetPage(
      name: AppRoutes.learning,
      page: () => const MyLearningScreen(),
      binding: MyLearningBinding(),
    ),
    GetPage(name: AppRoutes.landing, page: () => const LandingScreen()),

    GetPage(
      name: AppRoutes.navigation,
      page: () => const MainNavigationShell(),
      binding: NavigationBinding(),
    ),

    GetPage(
      name: '/auth',
      page: () => const AuthScreen(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: '/identity-onboarding',
      page: () => const IdentityOnboardingScreen(),
      binding: IdentityOnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsScreen(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: AppRoutes.chat,
      page: () => const ChatScreen(),
      binding: ChatBinding(),
    ),
  ];
}
