import 'package:dio/dio.dart';
import '../services/storage_service.dart';

class ApiClient {
  static const String baseUrl = 'http://localhost:3000';
  final Dio dio;
  final StorageService storageService;

  ApiClient({required this.storageService}) : dio = Dio(BaseOptions(baseUrl: baseUrl)) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await storageService.getAccessToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
      ),
    );
  }
}
