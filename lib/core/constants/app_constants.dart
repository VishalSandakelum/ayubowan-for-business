class AppConstants {
  // API Endpoints
  static const String baseUrl = 'https://api.ayubowan.com';
  static const String usersEndpoint = '/users';
  static const String listingsEndpoint = '/listings';
  static const String reviewsEndpoint = '/reviews';
  
  // App Colors (Sri Lankan inspired)
  static const int primaryColor = 0xFF1B5E20; // Deep Green
  static const int secondaryColor = 0xFFFF8F00; // Golden Yellow
  static const int accentColor = 0xFFD32F2F; // Red
  static const int backgroundColor = 0xFFF5F5F5; // Light Gray
  
  // App Dimensions
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 8.0;
  static const double defaultElevation = 4.0;
  
  // Animation Durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration fastAnimationDuration = Duration(milliseconds: 150);
  
  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String themeKey = 'app_theme';
}
