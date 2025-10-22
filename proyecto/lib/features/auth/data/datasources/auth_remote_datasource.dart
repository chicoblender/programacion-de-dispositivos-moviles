import 'package:dio/dio.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';
import '../models/auth_token_model.dart';
import '../../domain/entities/login_credentials.dart';

abstract class AuthRemoteDataSource {
  Future<AuthTokenModel> login(LoginCredentials credentials);
  Future<AuthTokenModel> refreshToken(String refreshToken);
  Future<UserModel> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;
  
  AuthRemoteDataSourceImpl(this._dio);
  
  @override
  Future<AuthTokenModel> login(LoginCredentials credentials) async {
    try {
      final response = await _dio.post(
        '${AppConstants.baseUrl}${AppConstants.apiVersion}/auth/login',
        data: {
          'email': credentials.email,
          'password': credentials.password,
          'rememberMe': credentials.rememberMe,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );
      
      if (response.statusCode == 200) {
        return AuthTokenModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Error en el servidor',
          code: response.data['code'],
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkException(
          message: 'Tiempo de conexión agotado',
          code: 'TIMEOUT',
        );
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException(
          message: 'Sin conexión a internet',
          code: 'NO_INTERNET',
        );
      } else if (e.response?.statusCode == 401) {
        throw AuthenticationException(
          message: 'Credenciales inválidas',
          code: 'INVALID_CREDENTIALS',
        );
      } else if (e.response?.statusCode == 403) {
        throw AuthenticationException(
          message: 'Acceso denegado',
          code: 'ACCESS_DENIED',
        );
      } else {
        throw NetworkException(
          message: e.message ?? 'Error de red',
          code: 'NETWORK_ERROR',
        );
      }
    } catch (e) {
      throw UnknownException(
        message: 'Error desconocido: ${e.toString()}',
        originalException: e,
      );
    }
  }
  
  @override
  Future<AuthTokenModel> refreshToken(String refreshToken) async {
    try {
      final response = await _dio.post(
        '${AppConstants.baseUrl}${AppConstants.apiVersion}/auth/refresh',
        data: {'refreshToken': refreshToken},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );
      
      if (response.statusCode == 200) {
        return AuthTokenModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Error al renovar token',
          code: response.data['code'],
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw AuthenticationException(
          message: 'Token de renovación inválido',
          code: 'INVALID_REFRESH_TOKEN',
        );
      } else {
        throw NetworkException(
          message: e.message ?? 'Error de red',
          code: 'NETWORK_ERROR',
        );
      }
    } catch (e) {
      throw UnknownException(
        message: 'Error desconocido: ${e.toString()}',
        originalException: e,
      );
    }
  }
  
  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await _dio.get(
        '${AppConstants.baseUrl}${AppConstants.apiVersion}/auth/me',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );
      
      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw ServerException(
          message: response.data['message'] ?? 'Error al obtener usuario',
          code: response.data['code'],
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw AuthenticationException(
          message: 'Sesión expirada',
          code: 'SESSION_EXPIRED',
        );
      } else {
        throw NetworkException(
          message: e.message ?? 'Error de red',
          code: 'NETWORK_ERROR',
        );
      }
    } catch (e) {
      throw UnknownException(
        message: 'Error desconocido: ${e.toString()}',
        originalException: e,
      );
    }
  }
}

