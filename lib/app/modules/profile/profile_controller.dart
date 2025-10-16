import 'package:get/get.dart';
import '../../data/services/auth_service.dart';
import '../../data/models/user_model.dart';

class ProfileController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  
  final RxBool isEditing = false.obs;
  final RxString profileImage = ''.obs;

  UserModel? get currentUser => _authService.currentUser;

  void toggleEditing() {
    isEditing.toggle();
  }

  void updateProfile() {
    // Simulate profile update
    isEditing.value = false;
    Get.snackbar('Success', 'Profile updated successfully');
  }

  void changeProfileImage() {
    // Simulate image picker
    profileImage.value = 'https://via.placeholder.com/150';
    Get.snackbar('Success', 'Profile image updated');
  }
}
