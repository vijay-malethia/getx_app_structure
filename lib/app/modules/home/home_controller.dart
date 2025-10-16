import 'package:get/get.dart';
import '../../data/services/auth_service.dart';

class HomeController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  
  final RxString greeting = ''.obs;
  final RxList<String> recentActivities = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    _setGreeting();
    _loadRecentActivities();
  }

  void _setGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      greeting.value = 'Good Morning';
    } else if (hour < 18) {
      greeting.value = 'Good Afternoon';
    } else {
      greeting.value = 'Good Evening';
    }
  }

  void _loadRecentActivities() {
    // Mock data
    recentActivities.assignAll([
      'Logged in successfully',
      'Profile updated',
      'Settings changed',
      'New notification received',
    ]);
  }

  String get userName => _authService.currentUser?.name ?? 'User';
}