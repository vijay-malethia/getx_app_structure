import 'package:get/get.dart';
import 'root_controller.dart';
import '../home/home_controller.dart';
import '../profile/profile_controller.dart';
import '../settings/settings_controller.dart';
import '../notification/notification_controller.dart';

class RootBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RootController>(() => RootController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<ProfileController>(() => ProfileController());
    Get.lazyPut<SettingsController>(() => SettingsController());
    Get.lazyPut<NotificationsController>(() => NotificationsController());
  }
}