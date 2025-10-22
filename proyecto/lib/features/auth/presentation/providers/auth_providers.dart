import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/utils/app_initializer.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/entities/login_credentials.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/auth_token.dart';

// External Dependencies
final dioProvider = Provider<Dio>((ref) {
  return AppInitializer.dio;
});

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  return AppInitializer.prefs;
});

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return AppInitializer.secureStorage;
});

// Data Sources
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthRemoteDataSourceImpl(dio);
});

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>((ref) {
  final secureStorage = ref.watch(secureStorageProvider);
  final prefs = ref.watch(sharedPreferencesProvider);
  return AuthLocalDataSourceImpl(secureStorage, prefs);
});

// Repository
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  final localDataSource = ref.watch(authLocalDataSourceProvider);
  return AuthRepositoryImpl(remoteDataSource, localDataSource);
});

// Use Cases
final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LoginUseCase(repository);
});

// Auth State
class AuthState {
  final bool isLoading;
  final bool isLoggedIn;
  final User? user;
  final AuthToken? token;
  final String? error;
  
  const AuthState({
    this.isLoading = false,
    this.isLoggedIn = false,
    this.user,
    this.token,
    this.error,
  });
  
  AuthState copyWith({
    bool? isLoading,
    bool? isLoggedIn,
    User? user,
    AuthToken? token,
    String? error,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      user: user ?? this.user,
      token: token ?? this.token,
      error: error ?? this.error,
    );
  }
}

// Auth Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;
  final LoginUseCase _loginUseCase;
  
  AuthNotifier(this._repository, this._loginUseCase) : super(const AuthState()) {
    _checkAuthStatus();
  }
  
  Future<void> _checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    
    try {
      final isLoggedIn = await _repository.isLoggedIn();
      if (isLoggedIn) {
        final user = await _repository.getCurrentUser();
        final token = await _repository.getStoredToken();
        state = state.copyWith(
          isLoading: false,
          isLoggedIn: true,
          user: user,
          token: token,
          error: null,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          isLoggedIn: false,
          user: null,
          token: null,
          error: null,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isLoggedIn: false,
        user: null,
        token: null,
        error: e.toString(),
      );
    }
  }
  
  Future<void> login(LoginCredentials credentials) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final result = await _loginUseCase(credentials);
      result.fold(
        (failure) {
          state = state.copyWith(
            isLoading: false,
            isLoggedIn: false,
            user: null,
            token: null,
            error: failure.message,
          );
        },
        (token) async {
          final user = await _repository.getCurrentUser();
          state = state.copyWith(
            isLoading: false,
            isLoggedIn: true,
            user: user,
            token: token,
            error: null,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isLoggedIn: false,
        user: null,
        token: null,
        error: e.toString(),
      );
    }
  }
  
  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    
    try {
      await _repository.logout();
      state = state.copyWith(
        isLoading: false,
        isLoggedIn: false,
        user: null,
        token: null,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
  
  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Auth Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  final loginUseCase = ref.watch(loginUseCaseProvider);
  return AuthNotifier(repository, loginUseCase);
});

// Computed Providers
final isLoggedInProvider = Provider<bool>((ref) {
  final authState = ref.watch(authProvider);
  return authState.isLoggedIn;
});

final currentUserProvider = Provider<User?>((ref) {
  final authState = ref.watch(authProvider);
  return authState.user;
});

final isLoadingProvider = Provider<bool>((ref) {
  final authState = ref.watch(authProvider);
  return authState.isLoading;
});

final authErrorProvider = Provider<String?>((ref) {
  final authState = ref.watch(authProvider);
  return authState.error;
});
