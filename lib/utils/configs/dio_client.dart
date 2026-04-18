import 'package:dwaya/providers/auth_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(
    baseUrl: 'http://10.0.2.2:8080', 
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
    extra: {'withCredentials': true}, 
  ));

  dio.interceptors.add(CookieInterceptor());

  dio.interceptors.add(GlobalAppInterceptor(dio, ref));

  if (kDebugMode) {
    dio.interceptors.add(SafeLogInterceptor());
  }

  return dio;
});

/// --- COOKIE INTERCEPTOR ---
class CookieInterceptor extends Interceptor {
  CookieManager? _cookieManager;

  Future<void> _init() async {
    if (_cookieManager == null) {
      final appDocDir = await getApplicationDocumentsDirectory();
      final cookieJar = PersistCookieJar(
        ignoreExpires: true,
        storage: FileStorage("${appDocDir.path}/.cookies/"),
      );
      _cookieManager = CookieManager(cookieJar);
    }
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    await _init();
    _cookieManager!.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    await _init();
    _cookieManager!.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    await _init();
    _cookieManager!.onError(err, handler);
  }
}

class GlobalAppInterceptor extends Interceptor {
  final Dio dio;
  final Ref ref;
  
  GlobalAppInterceptor(this.dio, this.ref);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    
    if (err.response?.statusCode == 401 && !err.requestOptions.path.contains('/refresh')) {
      try {
        await ref.read(authServiceProvider).refreshToken();        
        final response = await dio.fetch(err.requestOptions);
        return handler.resolve(response);
      } catch (_) {
        ref.read(authProvider.notifier).logout();
        throw Exception('Session expired. Please log in again.');
      }
    }

    String message = 'Network error. Please check your connection.';
    final data = err.response?.data;

    if (data is Map && data.containsKey('error')) {
      message = data['error'];
    } else if (err.type == DioExceptionType.connectionTimeout) {
      message = 'Connection timed out. The server might be down.';
    }

    throw Exception(message);
  }
}

class SafeLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      print('--> ${options.method} ${options.uri}');
      try {
        if (options.data != null) print('Body: ${options.data}');
      } catch (_) {}
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      print('<-- ${response.statusCode} ${response.requestOptions.uri}');
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('<-- ERROR ${err.type} : ${err.message}');
    }
    super.onError(err, handler);
  }
}