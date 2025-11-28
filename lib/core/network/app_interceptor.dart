import 'package:dio/dio.dart';
import '../utils/app_logger.dart';

class AppInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.i("➡️ ${options.method} ${options.uri}");
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    AppLogger.i("✔️ Response ${response.statusCode} ${response.realUri}");
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.e("❌ Error: ${err.message}");
    handler.next(err);
  }
}
