import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../storage/token_storage.dart';

class ApiException implements Exception {
  final int statusCode;
  final String message;

  ApiException(this.statusCode, this.message);

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class ApiClient {
  final http.Client _client;
  final TokenStorage _tokenStorage;

  ApiClient({
    http.Client? client,
    TokenStorage? tokenStorage,
  })  : _client = client ?? http.Client(),
        _tokenStorage = tokenStorage ?? TokenStorage();

  Future<Map<String, String>> _headers({bool requiresAuth = true}) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (requiresAuth) {
      final token = await _tokenStorage.getAccessToken();
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    return headers;
  }

  Future<dynamic> get(
      String path, {
        Map<String, String>? queryParameters,
        bool requiresAuth = true,
      }) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}$path').replace(
      queryParameters: queryParameters,
    );
    final response = await _client.get(
      uri,
      headers: await _headers(requiresAuth: requiresAuth),
    );
    return _handleResponse(response);
  }

  Future<dynamic> post(
      String path, {
        Map<String, dynamic>? body,
        bool requiresAuth = true,
      }) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}$path');
    final response = await _client.post(
      uri,
      headers: await _headers(requiresAuth: requiresAuth),
      body: body != null ? jsonEncode(body) : null,
    );
    return _handleResponse(response);
  }

  dynamic _handleResponse(http.Response response) {
    final decoded = response.body.isNotEmpty ? jsonDecode(response.body) : null;
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }
    String message = 'Ошибка запроса (${response.statusCode})';
    if (decoded is Map<String, dynamic>) {
      message = decoded['detail']?.toString() ??
          decoded['message']?.toString() ??
          message;
    }
    throw ApiException(response.statusCode, message);
  }
}