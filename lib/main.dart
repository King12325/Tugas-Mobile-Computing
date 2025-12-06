import 'package:flutter/material.dart';
import 'package:flutter_mobilecomputing_uas/routes/app_routes.dart'; // Import AppRoutes
import 'package:flutter_mobilecomputing_uas/screens/splash_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/login_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/register_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/forgot_password_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/reset_password_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/otp_verification_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/home_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/account_info_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/ProfileEditScreen.dart';
import 'package:flutter_mobilecomputing_uas/screens/security_settings_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/two_factor_setup_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/trusted_devices_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/login_history_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/change_password_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/analytics_screen.dart';
import 'package:flutter_mobilecomputing_uas/screens/settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Security App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Splash screen sebagai initial route
      initialRoute: AppRoutes.splash,
      
      // Definisikan semua route dengan AppRoutes
      routes: {
        // Authentication
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.register: (context) => const RegisterScreen(),
        AppRoutes.forgotPassword: (context) => const ForgotPasswordScreen(),
        AppRoutes.resetPassword: (context) => const ResetPasswordScreen(),
        
        // OTP Verification dengan builder untuk handle arguments
        AppRoutes.otpVerification: (context) {
          final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
          return OtpVerificationScreen(
            email: args?['email'],
            phone: args?['phone'],
            isForgotPassword: args?['isForgotPassword'] ?? false,
          );
        },
        
        // Home dengan builder untuk handle arguments
        AppRoutes.home: (context) {
          final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
          return HomeScreen(
            username: args?['username'] ?? 'Guest',
          );
        },
        
        AppRoutes.dashboard: (context) {
          final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
          return HomeScreen(
            username: args?['username'] ?? 'Guest',
          );
        },
        
        // Profile & Account
        AppRoutes.accountInfo: (context) => const AccountInfoScreen(),
        AppRoutes.profileEdit: (context) => const ProfileEditScreen(),
        AppRoutes.changePassword: (context) => const ChangePasswordScreen(),
        
        // Security
        AppRoutes.securitySettings: (context) => const SecuritySettingsScreen(),
        AppRoutes.twoFactorSetup: (context) => const TwoFactorSetupScreen(),
        AppRoutes.trustedDevices: (context) => const TrustedDevicesScreen(),
        AppRoutes.loginHistory: (context) => const LoginHistoryScreen(),
        
        // Others
        AppRoutes.analytics: (context) => const AnalyticsScreen(),
        AppRoutes.settings: (context) => const SettingsScreen(),
      },
      
      // Fallback untuk route yang tidak ditemukan
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: Center(
              child: Text('Halaman ${settings.name} tidak ditemukan'),
            ),
          ),
        );
      },
    );
  }
}