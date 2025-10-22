class ServerException implements Exception {
  final String message;
  final String? code;
  final int? statusCode;
  
  const ServerException({
    required this.message,
    this.code,
    this.statusCode,
  });
  
  @override
  String toString() => 'ServerException: $message';
}

class CacheException implements Exception {
  final String message;
  final String? code;
  
  const CacheException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'CacheException: $message';
}

class NetworkException implements Exception {
  final String message;
  final String? code;
  
  const NetworkException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'NetworkException: $message';
}

class AuthenticationException implements Exception {
  final String message;
  final String? code;
  
  const AuthenticationException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'AuthenticationException: $message';
}

class DatabaseException implements Exception {
  final String message;
  final String? code;
  
  const DatabaseException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'DatabaseException: $message';
}

class UnknownException implements Exception {
  final String message;
  final String? code;
  final dynamic originalException;
  
  const UnknownException({
    required this.message,
    this.code,
    this.originalException,
  });
  
  @override
  String toString() => 'UnknownException: $message';
}

class InvalidTypeException implements Exception {
  final String message;
  final String? code;
  
  const InvalidTypeException({
    required this.message,
    this.code,
  });
  
  @override
  String toString() => 'InvalidTypeException: $message';
}