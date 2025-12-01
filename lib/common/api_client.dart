import 'package:dio/dio.dart';
import '../common/config.dart';

class ApiClient {
  final Dio _dio = Dio();

  ApiClient() {
    _dio.options.baseUrl = AppConfig.apiUrl;
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // 添加 token
        final token = 'your_token_from_shared_preferences';
        options.headers['Authorization'] = 'Bearer $token';
        return handler.next(options);
      },
      onResponse: (response, handler) => handler.next(response),
      onError: (DioException e, handler) {
        // 全局错误处理
        return handler.next(e);
      },
    ));
  }

  Dio get dio => _dio;
}