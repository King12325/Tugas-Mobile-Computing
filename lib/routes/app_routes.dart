class AppRoutes {
  // Authentication
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String otpVerification = '/otp-verification';
  
  // Main App
  static const String home = '/home';
  static const String dashboard = '/dashboard';
  
  // Profile & Account
  static const String accountInfo = '/account-info';
  static const String profileEdit = '/profile-edit';
  static const String changePassword = '/change-password';
  
  // Security
  static const String securitySettings = '/security-settings';
  static const String twoFactorSetup = '/two-factor-setup';
  static const String trustedDevices = '/trusted-devices';
  static const String loginHistory = '/login-history';
  
  // Others
  static const String analytics = '/analytics';
  static const String settings = '/settings';
}