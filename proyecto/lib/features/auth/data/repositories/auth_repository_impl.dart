import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/auth_token.dart';
import '../../domain/entities/login_credentials.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../datasources/auth_local_datasource.dart';
import '../models/auth_token_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;
  
  AuthRepositoryImpl(this._remoteDataSource, this._localDataSource);
  
  @override
  Future<AuthToken> login(LoginCredentials credentials) async {
    try {
      final tokenModel = await _remoteDataSource.login(credentials);
      await _localDataSource.saveToken(tokenModel);
      return tokenModel.toEntity();
    } on ServerException catch (e) {
      throw ServerException(
        message: e.message,
        code: e.code,
        statusCode: e.statusCode,
      );
    } on NetworkException catch (e) {
      throw NetworkException(
        message: e.message,
        code: e.code,
      );
    } on AuthenticationException catch (e) {
      throw AuthenticationException(
        message: e.message,
        code: e.code,
      );
    } on DatabaseException catch (e) {
      throw DatabaseException(
        message: e.message,
        code: e.code,
      );
    } catch (e) {
      throw UnknownException(
        message: 'Error desconocido: ${e.toString()}',
        originalException: e,
      );
    }
  }
  
  @override
  Future<void> logout() async {
    try {
      await _localDataSource.clearToken();
      await _localDataSource.clearUser();
    } on DatabaseException catch (e) {
      throw DatabaseException(
        message: e.message,
        code: e.code,
      );
    } catch (e) {
      throw UnknownException(
        message: 'Error desconocido: ${e.toString()}',
        originalException: e,
      );
    }
  }
  
  @override
  Future<AuthToken> refreshToken(String refreshToken) async {
    try {
      final tokenModel = await _remoteDataSource.refreshToken(refreshToken);
      await _localDataSource.saveToken(tokenModel);
      return tokenModel.toEntity();
    } on ServerException catch (e) {
      throw ServerException(
        message: e.message,
        code: e.code,
        statusCode: e.statusCode,
      );
    } on NetworkException catch (e) {
      throw NetworkException(
        message: e.message,
        code: e.code,
      );
    } on AuthenticationException catch (e) {
      throw AuthenticationException(
        message: e.message,
        code: e.code,
      );
    } on DatabaseException catch (e) {
      throw DatabaseException(
        message: e.message,
        code: e.code,
      );
    } catch (e) {
      throw UnknownException(
        message: 'Error desconocido: ${e.toString()}',
        originalException: e,
      );
    }
  }
  
  @override
  Future<User> getCurrentUser() async {
    try {
      // Try to get from local storage first
      final localUser = await _localDataSource.getStoredUser();
      if (localUser != null) {
        return localUser.toEntity();
      }
      
      // If not in local storage, fetch from remote
      final userModel = await _remoteDataSource.getCurrentUser();
      await _localDataSource.saveUser(userModel);
      return userModel.toEntity();
    } on ServerException catch (e) {
      throw ServerException(
        message: e.message,
        code: e.code,
        statusCode: e.statusCode,
      );
    } on NetworkException catch (e) {
      throw NetworkException(
        message: e.message,
        code: e.code,
      );
    } on AuthenticationException catch (e) {
      throw AuthenticationException(
        message: e.message,
        code: e.code,
      );
    } on DatabaseException catch (e) {
      throw DatabaseException(
        message: e.message,
        code: e.code,
      );
    } catch (e) {
      throw UnknownException(
        message: 'Error desconocido: ${e.toString()}',
        originalException: e,
      );
    }
  }
  
  @override
  Future<bool> isLoggedIn() async {
    try {
      return await _localDataSource.isLoggedIn();
    } catch (e) {
      return false;
    }
  }
  
  @override
  Future<void> saveToken(AuthToken token) async {
    try {
      final tokenModel = AuthTokenModel.fromEntity(token);
      await _localDataSource.saveToken(tokenModel);
    } on DatabaseException catch (e) {
      throw DatabaseException(
        message: e.message,
        code: e.code,
      );
    } catch (e) {
      throw UnknownException(
        message: 'Error desconocido: ${e.toString()}',
        originalException: e,
      );
    }
  }
  
  @override
  Future<AuthToken?> getStoredToken() async {
    try {
      final tokenModel = await _localDataSource.getStoredToken();
      return tokenModel?.toEntity();
    } on DatabaseException catch (e) {
      throw DatabaseException(
        message: e.message,
        code: e.code,
      );
    } catch (e) {
      throw UnknownException(
        message: 'Error desconocido: ${e.toString()}',
        originalException: e,
      );
    }
  }
  
  @override
  Future<void> clearToken() async {
    try {
      await _localDataSource.clearToken();
    } on DatabaseException catch (e) {
      throw DatabaseException(
        message: e.message,
        code: e.code,
      );
    } catch (e) {
      throw UnknownException(
        message: 'Error desconocido: ${e.toString()}',
        originalException: e,
      );
    }
  }
}
