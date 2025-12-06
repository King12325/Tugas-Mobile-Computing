import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_colors.dart';
import '../themes/app_styles.dart';

class TwoFactorSetupScreen extends StatefulWidget {
  const TwoFactorSetupScreen({super.key});

  @override
  State<TwoFactorSetupScreen> createState() => _TwoFactorSetupScreenState();
}

class _TwoFactorSetupScreenState extends State<TwoFactorSetupScreen> {
  String _selectedMethod = "email"; // "sms", "email", "authenticator"

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------------- HEADER GRADIENT ----------------
            Container(
              width: double.infinity,
              padding: AppStyles.headerPadding,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(45), // PERBAIKAN DI SINI
                  bottomRight: Radius.circular(45), // PERBAIKAN DI SINI
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Pilih Metode MFA",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Pilih metode verifikasi yang Anda inginkan",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.85),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: AppStyles.contentPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ---------------- OPTION 1: SMS ----------------
                  _buildMethodOption(
                    value: "sms",
                    title: "Kode SMS",
                    description: "Terima kode verifikasi\nmelalui pesan SMS",
                    icon: Icons.sms_rounded,
                    isSelected: _selectedMethod == "sms",
                  ),

                  const SizedBox(height: 16),

                  // ---------------- OPTION 2: EMAIL ----------------
                  _buildMethodOption(
                    value: "email",
                    title: "Kode Email",
                    description: "Dapatkan kode verifikasi\nmelalui email",
                    icon: Icons.email_rounded,
                    isSelected: _selectedMethod == "email",
                  ),

                  const SizedBox(height: 16),

                  // ---------------- OPTION 3: AUTHENTICATOR APP ----------------
                  _buildMethodOption(
                    value: "authenticator",
                    title: "Aplikasi Authenticator",
                    description: "Gunakan aplikasi seperti\nGoogle Authenticator",
                    icon: Icons.apps_rounded,
                    isSelected: _selectedMethod == "authenticator",
                  ),

                  const SizedBox(height: 40),

                  // ---------------- BUTTON LANJUT ----------------
                  Material(
                    borderRadius: BorderRadius.circular(22), // PERBAIKAN
                    elevation: 0,
                    child: InkWell(
                      onTap: _handleContinue,
                      borderRadius: BorderRadius.circular(22), // PERBAIKAN
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          gradient: AppColors.buttonGradient,
                          borderRadius: BorderRadius.circular(22), // PERBAIKAN
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.12),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Lanjut ke Verifikasi",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMethodOption({
    required String value,
    required String title,
    required String description,
    required IconData icon,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMethod = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18), // PERBAIKAN
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            // Radio button (sesuai Figma: [x] atau [ ])
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : const Color(0xFFE0E0E0),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  : null,
            ),
            
            const SizedBox(width: 20),
            
            // Icon (sesuai Figma: tidak ada icon, tapi saya tambahkan untuk visual)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 24,
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Text content (SESUAI FIGMA: title + description 2 baris)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleContinue() {
    print('Selected MFA method: $_selectedMethod');
    
    // Navigasi berdasarkan metode yang dipilih
    switch (_selectedMethod) {
      case "sms":
        // Navigator.pushNamed(context, '/otp-sms-verification');
        break;
      case "email":
        // Navigator.pushNamed(context, '/otp-email-verification');
        break;
      case "authenticator":
        // Navigator.pushNamed(context, '/authenticator-setup');
        break;
    }
  }
}