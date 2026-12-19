import 'package:dio/dio.dart';

abstract final class ApiClient {
  static final dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.100.31:5011',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
  );
}
