import 'package:dio/dio.dart';
import 'api_client.dart';

class AuthService {
  final ApiClient apiClient;

  AuthService({required this.apiClient});

  Future<bool> login(String email, String password) async {
    try {
      final response = await apiClient.dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      final accessToken = response.data['access_token'];
      final refreshToken = response.data['refresh_token'];

      if (accessToken != null && refreshToken != null) {
        await apiClient.storageService.saveTokens(accessToken, refreshToken);
        return true;
      }
      return false;
    } on DioException catch (e) {
      print('Login error: ${e.response?.data}');
      return false;
    }
  }

  Future<void> logout() async {
    await apiClient.storageService.clearTokens();
  }
}
