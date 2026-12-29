import 'package:get/get.dart';

import '../auth_api_service.dart';
import 'auth_controller.dart';

class AuthBinding extends Bindings {
  AuthBinding({this.isLogin});

  final bool? isLogin;

  @override
  void dependencies() {
    final arguments = Get.arguments;

    final argumentIsLogin =
    arguments is Map ? arguments['isLogin'] : null;

    final initialIsLogin =
        isLogin ??
            (argumentIsLogin is bool ? argumentIsLogin : false);

    Get.lazyPut<AuthController>(
          () => AuthController(
        authApi: AuthApiService(),
        initialIsLogin: initialIsLogin,
      ),
    );
  }
}