import 'package:equatable/equatable.dart';

class LoginCredentials extends Equatable {
  final String email;
  final String password;
  final bool rememberMe;

  const LoginCredentials({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  @override
  List<Object?> get props => [email, password, rememberMe];

  LoginCredentials copyWith({
    String? email,
    String? password,
    bool? rememberMe,
  }) {
    return LoginCredentials(
      email: email ?? this.email,
      password: password ?? this.password,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }

  bool get isValidEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  bool get isValidPassword {
    return password.length >= 6;
  }

  bool get isValid {
    return isValidEmail && isValidPassword;
  }
}