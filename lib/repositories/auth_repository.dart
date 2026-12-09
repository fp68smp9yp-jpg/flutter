import '../models/auth_models.dart';

abstract class AuthRepository {
  Future<StaffUser> login({
    required String email,
    required String password,
    required bool rememberMe,
  });

  Future<StaffUser> getCurrentUser();

  Future<void> requestPasswordReset({required String email});

  Future<void> logout();
}