import 'package:flutter/foundation.dart';
import '../models/auth_models.dart';
import '../repositories/auth_repository.dart';
import '../repository_impl/auth_repository_impl.dart';

class AuthController extends ChangeNotifier {
  final AuthRepository _authRepository;

  AuthController({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepositoryImpl();

  bool isLoading = false;
  String? errorMessage;
  String? resetInfoMessage;
  StaffUser? currentUser;

  Future<bool> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      currentUser = await _authRepository.login(
        email: email,
        password: password,
        rememberMe: rememberMe,
      );
      return true;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadCurrentUser() async {
    try {
      currentUser = await _authRepository.getCurrentUser();
      notifyListeners();
    } catch (_) {
      // Оставляем текущее состояние, если профиль уже получен при входе
    }
  }

  Future<bool> sendResetLink({required String email}) async {
    isLoading = true;
    errorMessage = null;
    resetInfoMessage = null;
    notifyListeners();

    try {
      await _authRepository.requestPasswordReset(email: email);
      resetInfoMessage =
      'Если учётная запись существует, письмо придёт в течение нескольких минут. Ссылка действует 30 минут.';
      return true;
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    currentUser = null;
    notifyListeners();
  }
}