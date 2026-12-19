import 'package:dio/dio.dart';

import '../entities/auth_session.dart';

class AuthService {
  final Dio _dio;

  const AuthService(this._dio);

  Future<AuthSession> login({required String email, required String password}) async {
    final response = await _dio.post('/auth/login', data: {'email': email, 'password': password});

    return AuthSession.fromJson(response.data['data'] as Map<String, dynamic>);
  }
}
