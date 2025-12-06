// lib/routes/app_pages.dart

import 'package:flutter/material.dart';
import 'app_routes.dart';

// ============ IMPORT ALL SCREENS ===============

// Auth & Splash
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/otp_verification_screen.dart';
import '../screens/two_factor_setup_screen.dart';
import '../screens/forgot_password_screen.dart';
import '../screens/reset_password_screen.dart';


// Home & Dashboard
import '../screens/home_screen.dart';
import '../screens/analytics_screen.dart'; // TAMBAHKAN INI

// Profile & Account
import '../screens/ProfileEditScreen.dart';
import '../screens/account_info_screen.dart';

// Security
import '../screens/security_settings_screen.dart';
import '../screens/trusted_devices_screen.dart';
import '../screens/login_history_screen.dart';
import '../screens/change_password_screen.dart';

// Settings
import '../screens/settings_screen.dart'; // TAMBAHKAN INI

class AppPages {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _build(const SplashScreen());

      case AppRoutes.login:
        return _build(const LoginScreen());

      case AppRoutes.register:
        return _build(const RegisterScreen());

      case AppRoutes.otpVerification:
        // PERBAIKI: OtpVerificationScreen perlu email parameter
        final args = settings.arguments as Map<String, dynamic>?;
        return _build(OtpVerificationScreen(
          email: args?['email'] ?? '',
        ));

      case AppRoutes.twoFactorSetup:
        return _build(const TwoFactorSetupScreen());

      case AppRoutes.forgotPassword:
        return _build(const ForgotPasswordScreen());

      case AppRoutes.resetPassword:
        return _build(const ResetPasswordScreen());

      case AppRoutes.home:
        final args = settings.arguments as Map<String, dynamic>?;
        return _build(HomeScreen(
          username: args?['username'] ?? "Pengguna",
        ));

      case AppRoutes.analytics: // TAMBAHKAN ROUTE INI
        return _build(const AnalyticsScreen());

      case AppRoutes.profileEdit:
        return _build(const ProfileEditScreen());

      case AppRoutes.accountInfo:
        return _build(const AccountInfoScreen());

      case AppRoutes.securitySettings:
        return _build(const SecuritySettingsScreen());

      case AppRoutes.trustedDevices:
        return _build(const TrustedDevicesScreen());

      case AppRoutes.loginHistory:
        return _build(const LoginHistoryScreen());

      case AppRoutes.changePassword:
        return _build(const ChangePasswordScreen());

      case AppRoutes.settings: // TAMBAHKAN ROUTE INI
        return _build(const SettingsScreen());

      default:
        return _build(const Scaffold(
          body: Center(child: Text("404 - Page Not Found")),
        ));
    }
  }

  static MaterialPageRoute _build(Widget page) {
    return MaterialPageRoute(builder: (_) => page);
  }
}