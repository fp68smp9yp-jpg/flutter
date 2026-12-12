import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../core/storage/token_storage.dart';
import '../models/auth_models.dart';
import '../repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient _apiClient;
  final TokenStorage _tokenStorage;

  AuthRepositoryImpl({
    ApiClient? apiClient,
    TokenStorage? tokenStorage,
  })  : _apiClient = apiClient ?? ApiClient(),
        _tokenStorage = tokenStorage ?? TokenStorage();

  @override
  Future<StaffUser> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    final data = await _apiClient.post(
      ApiConstants.login,
      requiresAuth: false,
      body: {
        'email': email.trim(),
        'password': password,
      },
    );

    if (data is Map<String, dynamic>) {
      final access = data['access']?.toString() ??
          data['access_token']?.toString() ??
          data['token']?.toString();
      final refresh = data['refresh']?.toString() ??
          data['refresh_token']?.toString();

      if (access != null && access.isNotEmpty) {
        await _tokenStorage.saveTokens(
          accessToken: access,
          refreshToken: rememberMe ? refresh : null,
        );
      }

      final profileMap = data['profile'] is Map<String, dynamic>
          ? data['profile'] as Map<String, dynamic>
          : (data['user'] is Map<String, dynamic>
          ? data['user'] as Map<String, dynamic>
          : null);

      if (profileMap != null) {
        return StaffUser.fromJson(profileMap);
      }
    }

    return getCurrentUser();
  }

  @override
  Future<StaffUser> getCurrentUser() async {
    final data = await _apiClient.get(ApiConstants.me);
    if (data is Map<String, dynamic>) {
      return StaffUser.fromJson(data);
    }
    throw ApiException(500, 'Некорректный формат профиля пользователя');
  }

  @override
  Future<void> requestPasswordReset({required String email}) async {
    await _apiClient.post(
      ApiConstants.forgotPassword,
      requiresAuth: false,
      body: {'email': email.trim()},
    );
  }

  @override
  Future<void> logout() async {
    await _tokenStorage.clear();
  }
}