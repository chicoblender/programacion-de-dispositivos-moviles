import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';
import '../models/auth_token_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveToken(AuthTokenModel token);
  Future<AuthTokenModel?> getStoredToken();
  Future<void> clearToken();
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getStoredUser();
  Future<void> clearUser();
  Future<bool> isLoggedIn();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage _secureStorage;
  final SharedPreferences _prefs;
  
  AuthLocalDataSourceImpl(this._secureStorage, this._prefs);
  
  @override
  Future<void> saveToken(AuthTokenModel token) async {
    try {
      await _secureStorage.write(
        key: AppConstants.tokenKey,
        value: jsonEncode(token.toJson()),
      );
      await _secureStorage.write(
        key: AppConstants.refreshTokenKey,
        value: token.refreshToken,
      );
    } catch (e) {
      throw DatabaseException(
        message: 'Error al guardar token: ${e.toString()}',
        code: 'SAVE_TOKEN_ERROR',
      );
    }
  }
  
  @override
  Future<AuthTokenModel?> getStoredToken() async {
    try {
      final tokenJson = await _secureStorage.read(key: AppConstants.tokenKey);
      if (tokenJson != null) {
        final tokenData = jsonDecode(tokenJson);
        return AuthTokenModel.fromJson(tokenData);
      }
      return null;
    } catch (e) {
      throw DatabaseException(
        message: 'Error al leer token: ${e.toString()}',
        code: 'READ_TOKEN_ERROR',
      );
    }
  }
  
  @override
  Future<void> clearToken() async {
    try {
      await _secureStorage.delete(key: AppConstants.tokenKey);
      await _secureStorage.delete(key: AppConstants.refreshTokenKey);
    } catch (e) {
      throw DatabaseException(
        message: 'Error al eliminar token: ${e.toString()}',
        code: 'DELETE_TOKEN_ERROR',
      );
    }
  }
  
  @override
  Future<void> saveUser(UserModel user) async {
    try {
      await _prefs.setString('user', jsonEncode(user.toJson()));
    } catch (e) {
      throw DatabaseException(
        message: 'Error al guardar usuario: ${e.toString()}',
        code: 'SAVE_USER_ERROR',
      );
    }
  }
  
  @override
  Future<UserModel?> getStoredUser() async {
    try {
      final userJson = _prefs.getString('user');
      if (userJson != null) {
        final userData = jsonDecode(userJson);
        return UserModel.fromJson(userData);
      }
      return null;
    } catch (e) {
      throw DatabaseException(
        message: 'Error al leer usuario: ${e.toString()}',
        code: 'READ_USER_ERROR',
      );
    }
  }
  
  @override
  Future<void> clearUser() async {
    try {
      await _prefs.remove('user');
    } catch (e) {
      throw DatabaseException(
        message: 'Error al eliminar usuario: ${e.toString()}',
        code: 'DELETE_USER_ERROR',
      );
    }
  }
  
  @override
  Future<bool> isLoggedIn() async {
    try {
      final token = await _secureStorage.read(key: AppConstants.tokenKey);
      return token != null;
    } catch (e) {
      return false;
    }
  }
}

