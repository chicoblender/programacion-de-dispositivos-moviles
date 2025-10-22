class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://api.transportadora-cta.com';
  static const String apiVersion = '/api/v1';
  static const Duration requestTimeout = Duration(seconds: 30);
  
  // Authentication
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const Duration tokenExpiration = Duration(hours: 24);
  
  // Database
  static const String databaseName = 'transportadora_cta.db';
  static const int databaseVersion = 1;
  
  // GPS Configuration
  static const Duration gpsUpdateInterval = Duration(seconds: 10);
  static const double gpsAccuracy = 10.0; // meters
  static const Duration gpsTimeout = Duration(seconds: 30);
  
  // Notifications
  static const String fcmTokenKey = 'fcm_token';
  static const Duration notificationTimeout = Duration(seconds: 5);
  
  // QR Code
  static const int qrCodeSize = 200;
  static const String qrCodeErrorCorrectionLevel = 'M';
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // File Upload
  static const int maxFileSize = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'webp'];
  
  // Business Rules
  static const double maxWeight = 1000.0; // kg
  static const double maxVolume = 10.0; // m³
  static const double baseRate = 5.0; // Bs
  static const double ratePerKg = 2.0; // Bs/kg
  static const double ratePerKm = 1.5; // Bs/km
  
  // UI Configuration
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const double borderRadius = 12.0;
  static const double cardElevation = 4.0;
  
  // Error Messages
  static const String networkErrorMessage = 'Error de conexión. Verifica tu internet.';
  static const String serverErrorMessage = 'Error del servidor. Intenta más tarde.';
  static const String unknownErrorMessage = 'Error desconocido. Contacta soporte.';
  static const String validationErrorMessage = 'Datos inválidos. Revisa los campos.';
}