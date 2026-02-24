class ApiConfig {
  // Configured for the existing running instance on localhost:8050
  // For production or Android emulator, adjust accordingly (e.g., 10.0.2.2 for Android emulator)
  static const String baseUrl = 'http://localhost:8050'; 
  static const String loginEndpoint = '/auth/login';
  static const String generateOtpEndpoint = '/otp/generate';
}
