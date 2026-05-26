import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/network/dio_client.dart';
import '../core/storage/secure_storage.dart';
import '../core/constants/api_endpoints.dart';
import '../core/errors/exceptions.dart';

final dioClientProvider = Provider<DioClient>((ref) => DioClient());
final secureStorageProvider = Provider<SecureStorage>((ref) => SecureStorage());
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref.watch(dioClientProvider), ref.watch(secureStorageProvider));
});

class AuthService {
  final DioClient _dioClient;
  final SecureStorage _storage;

  AuthService(this._dioClient, this._storage);

  Future<Map<String, dynamic>> sendOtp(String phone) async {
    try {
      final response = await _dioClient.dio.post(
        ApiEndpoints.sendOtp,
        data: {'phone': phone},
      );
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'Failed to send OTP',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<Map<String, dynamic>> verifyOtp(String phone, String otp) async {
    try {
      final response = await _dioClient.dio.post(
        ApiEndpoints.verifyOtp,
        data: {'phone': phone, 'otp': otp},
      );
      final data = response.data as Map<String, dynamic>;
      await _saveAuthData(data);
      return data;
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'OTP verification failed',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<Map<String, dynamic>> workerLogin(String workerId, String password) async {
    try {
      final response = await _dioClient.dio.post(
        ApiEndpoints.workerLogin,
        data: {'workerId': workerId, 'password': password},
      );
      final data = response.data as Map<String, dynamic>;
      await _saveAuthData(data);
      return data;
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'Login failed',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<void> refreshToken() async {
    try {
      final refreshTok = await _storage.getRefreshToken();
      if (refreshTok == null) throw const AuthException('No refresh token');

      final response = await _dioClient.dio.post(
        ApiEndpoints.refreshToken,
        data: {'refreshToken': refreshTok},
      );
      final data = response.data as Map<String, dynamic>;
      await _saveAuthData(data);
    } on DioException catch (e) {
      await _storage.clearAuth();
      throw ServerException(
        e.response?.data['message'] ?? 'Token refresh failed',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<void> logout() async {
    try {
      final token = await _storage.getAccessToken();
      if (token != null) {
        await _dioClient.dio.post(
          ApiEndpoints.logout,
          options: Options(headers: {'Authorization': 'Bearer $token'}),
        );
      }
    } catch (_) {}
    await _storage.clearAuth();
  }

  Future<void> _saveAuthData(Map<String, dynamic> data) async {
    await _storage.setAccessToken(data['accessToken'] as String);
    if (data['refreshToken'] != null) {
      await _storage.setRefreshToken(data['refreshToken'] as String);
    }
    if (data['user'] != null) {
      final user = data['user'] as Map<String, dynamic>;
      await _storage.setUserId(user['id'] as String);
      await _storage.setUserRole(user['role'] as String);
    } else if (data['worker'] != null) {
      final worker = data['worker'] as Map<String, dynamic>;
      await _storage.setUserId(worker['id'] as String);
      await _storage.setUserRole('WORKER');
    }
  }

  Future<bool> isAuthenticated() async {
    final token = await _storage.getAccessToken();
    return token != null && token.isNotEmpty;
  }
}
