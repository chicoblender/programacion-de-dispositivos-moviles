import '../entities/user.dart';
import '../entities/auth_token.dart';
import '../entities/login_credentials.dart';

abstract class AuthRepository {
  Future<AuthToken> login(LoginCredentials credentials);
  Future<void> logout();
  Future<AuthToken> refreshToken(String refreshToken);
  Future<User> getCurrentUser();
  Future<bool> isLoggedIn();
  Future<void> saveToken(AuthToken token);
  Future<AuthToken?> getStoredToken();
  Future<void> clearToken();
}

