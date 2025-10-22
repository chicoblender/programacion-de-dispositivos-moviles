import 'package:equatable/equatable.dart';

enum UserRole {
  admin,
  operador,
  repartidor,
}

class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? phone;
  final String? address;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? profileImageUrl;
  final DateTime? lastLogin;
  final String? profileImage;
  final String? fcmToken;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.phone,
    this.address,
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
    this.profileImageUrl,
    this.lastLogin,
    this.profileImage,
    this.fcmToken,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        role,
        phone,
        address,
        isActive,
        createdAt,
        updatedAt,
        profileImageUrl,
        lastLogin,
        profileImage,
        fcmToken,
      ];

  User copyWith({
    String? id,
    String? name,
    String? email,
    UserRole? role,
    String? phone,
    String? address,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? profileImageUrl,
    DateTime? lastLogin,
    String? profileImage,
    String? fcmToken,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      lastLogin: lastLogin ?? this.lastLogin,
      profileImage: profileImage ?? this.profileImage,
      fcmToken: fcmToken ?? this.fcmToken,
    );
  }

  String get roleDisplayName {
    switch (role) {
      case UserRole.admin:
        return 'Administrador';
      case UserRole.operador:
        return 'Operador';
      case UserRole.repartidor:
        return 'Repartidor';
    }
  }

  bool get isAdmin => role == UserRole.admin;
  bool get isOperador => role == UserRole.operador;
  bool get isRepartidor => role == UserRole.repartidor;
}