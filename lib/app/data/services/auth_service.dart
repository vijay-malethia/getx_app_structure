import 'package:get/get.dart';
import '../models/user_model.dart';
import 'storage_sesrvice.dart';

class AuthService extends GetxService {
  final StorageService _storageService = Get.find<StorageService>();
  final Rxn<UserModel> _currentUser = Rxn<UserModel>();
  final RxBool _isLoggedIn = false.obs;

  UserModel? get currentUser => _currentUser.value;
  bool get isLoggedIn => _isLoggedIn.value;

  Future<AuthService> init() async {
    _loadUserFromStorage();
    return this;
  }

  void _loadUserFromStorage() {
    final userData = _storageService.read('user');
    if (userData != null) {
      _currentUser.value = UserModel.fromJson(userData);
      _isLoggedIn.value = true;
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      // Simulate API call
      await Future.delayed(Duration(seconds: 2));

      // Mock user data
      final user = UserModel(
        id: '1',
        name: 'John Doe',
        email: email,
        createdAt: DateTime.now(),
      );

      _currentUser.value = user;
      _isLoggedIn.value = true;
      _storageService.write('user', user.toJson());

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    try {
      // Simulate API call
      await Future.delayed(Duration(seconds: 2));

      final user = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        createdAt: DateTime.now(),
      );

      _currentUser.value = user;
      _isLoggedIn.value = true;
      _storageService.write('user', user.toJson());

      return true;
    } catch (e) {
      return false;
    }
  }

  void logout() {
    _currentUser.value = null;
    _isLoggedIn.value = false;
    _storageService.remove('user');
  }
}
