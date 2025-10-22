import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/exceptions.dart';
import '../entities/login_credentials.dart';
import '../entities/auth_token.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;
  
  LoginUseCase(this._repository);
  
  Future<Either<Failure, AuthToken>> call(LoginCredentials credentials) async {
    try {
      if (!credentials.isValid) {
        return const Left(ValidationFailure(
          message: 'Credenciales inválidas',
          code: 'INVALID_CREDENTIALS',
        ));
      }
      
      final token = await _repository.login(credentials);
      await _repository.saveToken(token);
      
      return Right(token);
    } on ServerException catch (e) {
      return Left(ServerFailure(
        message: e.message,
        code: e.code,
      ));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(
        message: e.message,
        code: e.code,
      ));
    } on AuthenticationException catch (e) {
      return Left(AuthenticationFailure(
        message: e.message,
        code: e.code,
      ));
    } catch (e) {
      return Left(UnknownFailure(
        message: 'Error desconocido: ${e.toString()}',
        code: 'UNKNOWN_ERROR',
      ));
    }
  }
}
