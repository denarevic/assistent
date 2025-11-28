import 'package:dio/dio.dart';
import 'app_interceptor.dart';

class DioClient {
  static Dio build() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {"Content-Type": "application/json"},
      ),
    );

    dio.interceptors.add(AppInterceptor());
    return dio;
  }
}
