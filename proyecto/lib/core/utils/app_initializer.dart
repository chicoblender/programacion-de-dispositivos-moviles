import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dio/dio.dart';

import '../network/dio_config.dart';

class AppInitializer {
  static SharedPreferences? _prefs;
  static FlutterSecureStorage? _secureStorage;
  static Dio? _dio;

  static SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('AppInitializer not initialized. Call initialize() first.');
    }
    return _prefs!;
  }

  static FlutterSecureStorage get secureStorage {
    if (_secureStorage == null) {
      throw Exception('AppInitializer not initialized. Call initialize() first.');
    }
    return _secureStorage!;
  }

  static Dio get dio {
    if (_dio == null) {
      throw Exception('AppInitializer not initialized. Call initialize() first.');
    }
    return _dio!;
  }

  static Future<void> initialize() async {
    try {
      // Initialize SharedPreferences
      _prefs = await SharedPreferences.getInstance();
      
      // Initialize FlutterSecureStorage
      _secureStorage = const FlutterSecureStorage(
        aOptions: AndroidOptions(
          encryptedSharedPreferences: true,
        ),
        iOptions: IOSOptions(
          accessibility: KeychainAccessibility.first_unlock_this_device,
        ),
      );
      
      // Initialize Dio
      _dio = DioConfig.createDio();
      
    } catch (e) {
      throw Exception('Failed to initialize app: $e');
    }
  }
}