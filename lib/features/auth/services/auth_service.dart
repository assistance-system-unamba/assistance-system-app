import 'package:assistance_system_app/features/auth/entities/user.dart';
import 'package:dio/dio.dart';

import '../entities/auth_session.dart';

class AuthService {
  final Dio _dio;

  const AuthService({required this._dio});

  Future<AuthSession> login({required String email, required String password}) async {
    final response = await _dio.post('/auth/login', data: {'email': email, 'password': password});

    return AuthSession.fromJson(response.data['data'] as Map<String, dynamic>);
  }

  Future<User> me(String accessToken) async {
    final response = await _dio.get(
      '/auth/me',
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );

    return User.fromJson(response.data['data']);
  }

  Future<void> logout(String refreshToken) async {
    await _dio.post('/auth/logout', data: {'refreshToken': refreshToken});
  }
}
