import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'dart:developer' as developer;

import '../constants/app_constants.dart';
import '../utils/app_initializer.dart';

class DioConfig {
  static Dio createDio() {
    final dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl + AppConstants.apiVersion,
      connectTimeout: AppConstants.requestTimeout,
      receiveTimeout: AppConstants.requestTimeout,
      sendTimeout: AppConstants.requestTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    // Add interceptors
    dio.interceptors.addAll([
      _AuthInterceptor(),
      _LogInterceptor(),
      _ErrorInterceptor(),
    ]);

    return dio;
  }
}

class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final token = await AppInitializer.secureStorage.read(key: AppConstants.tokenKey);
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (e) {
      developer.log('Error reading token: $e');
    }
    
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Token expired, try to refresh
      try {
        final refreshToken = await AppInitializer.secureStorage.read(key: AppConstants.refreshTokenKey);
        if (refreshToken != null) {
          // Try to refresh token
          final dio = Dio();
          final refreshResponse = await dio.post(
            '${AppConstants.baseUrl}${AppConstants.apiVersion}/auth/refresh',
            data: {'refresh_token': refreshToken},
          );
          
          if (refreshResponse.statusCode == 200) {
            final newToken = refreshResponse.data['access_token'];
            await AppInitializer.secureStorage.write(key: AppConstants.tokenKey, value: newToken);
            
            // Retry original request
            final options = err.requestOptions;
            options.headers['Authorization'] = 'Bearer $newToken';
            final response = await Dio().fetch(options);
            handler.resolve(response);
            return;
          }
        }
      } catch (e) {
        developer.log('Error refreshing token: $e');
      }
      
      // If refresh fails, clear tokens and redirect to login
      await AppInitializer.secureStorage.deleteAll();
    }
    
    handler.next(err);
  }
}

class _LogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      developer.log('REQUEST[${options.method}] => PATH: ${options.path}');
      developer.log('Headers: ${options.headers}');
      developer.log('Data: ${options.data}');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      developer.log('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
      developer.log('Data: ${response.data}');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      developer.log('ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');
      developer.log('Message: ${err.message}');
      developer.log('Data: ${err.response?.data}');
    }
    handler.next(err);
  }
}

class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    String message;
    
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message = 'Tiempo de espera agotado. Verifica tu conexión.';
        break;
      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        switch (statusCode) {
          case 400:
            message = 'Solicitud inválida. Revisa los datos enviados.';
            break;
          case 401:
            message = 'No autorizado. Inicia sesión nuevamente.';
            break;
          case 403:
            message = 'Acceso denegado. No tienes permisos para esta acción.';
            break;
          case 404:
            message = 'Recurso no encontrado.';
            break;
          case 500:
            message = 'Error interno del servidor. Intenta más tarde.';
            break;
          default:
            message = 'Error del servidor ($statusCode).';
        }
        break;
      case DioExceptionType.cancel:
        message = 'Solicitud cancelada.';
        break;
      case DioExceptionType.connectionError:
        message = 'Error de conexión. Verifica tu internet.';
        break;
      case DioExceptionType.badCertificate:
        message = 'Error de certificado SSL.';
        break;
      case DioExceptionType.unknown:
        message = 'Error desconocido. Contacta soporte.';
        break;
    }
    
    err = err.copyWith(message: message);
    handler.next(err);
  }
}