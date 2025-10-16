import 'package:get/get.dart';
import '../../data/services/auth_service.dart';
import '../../routes/app_routes.dart';

class SplashController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  @override
  void onInit() {
    super.onInit();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Simulate initialization delay
    await Future.delayed(Duration(seconds: 2));

    if (_authService.isLoggedIn) {
      Get.offAllNamed(Routes.ROOT);
    } else {
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}
