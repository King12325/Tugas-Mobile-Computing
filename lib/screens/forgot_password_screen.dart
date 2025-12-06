import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_colors.dart';
import '../themes/app_styles.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;
  bool _linkSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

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
              padding: AppStyles.headerPadding.copyWith(top: 100, bottom: 60),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.only(
                  bottomLeft: AppStyles.radiusXXLarge,
                  bottomRight: AppStyles.radiusXXLarge,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Lupa Kata Sandi?",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Jangan khawatir, kami akan membantu Anda",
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
                  // ---------------- INSTRUCTION TEXT ----------------
                  Text(
                    "Masukkan alamat email yang terdaftar",
                    style: AppStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Kami akan mengirimkan link reset kata sandi ke email Anda.",
                    style: AppStyles.bodyLight.copyWith(
                      color: AppColors.textHint,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ---------------- EMAIL FIELD ----------------
                  Text(
                    "Alamat Email",
                    style: AppStyles.label,
                  ),
                  const SizedBox(height: 8),

                  Container(
                    decoration: AppStyles.cardDecoration.copyWith(
                      boxShadow: AppStyles.softShadow,
                    ),
                    child: TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: AppStyles.inputDecoration(
                        hintText: "email.kamu@example.cc",
                        prefixIcon: Icon(
                          Icons.email_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                      style: AppStyles.body,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ---------------- BUTTON SEND LINK ----------------
                  Material(
                    borderRadius: AppStyles.radiusXLarge,
                    elevation: 0,
                    child: InkWell(
                      onTap: _linkSent ? null : _handleSendLink,
                      borderRadius: AppStyles.radiusXLarge,
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          gradient: _linkSent
                              ? const LinearGradient(
                                  colors: [Colors.grey, Colors.grey])
                              : AppColors.buttonGradient,
                          borderRadius: AppStyles.radiusXLarge,
                          boxShadow: _linkSent
                              ? []
                              : AppStyles.buttonShadow,
                        ),
                        child: Center(
                          child: _isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 3,
                                  ),
                                )
                              : Text(
                                  _linkSent ? "Tautan Terkirim" : "Kirim Tautan Reset",
                                  style: AppStyles.buttonLarge,
                                ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ---------------- SUCCESS MESSAGE ----------------
                  if (_linkSent) _buildSuccessMessage(),

                  const SizedBox(height: 30),

                  // ---------------- BACK TO LOGIN LINK ----------------
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.arrow_back_rounded,
                            color: AppColors.primaryVariant,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Kembali ke Halaman Masuk",
                            style: AppStyles.bodyMedium.copyWith(
                              color: AppColors.primaryVariant,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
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

  Widget _buildSuccessMessage() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(0.1),
        borderRadius: AppStyles.radiusLarge,
        border: Border.all(
          color: AppColors.success.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_rounded,
            color: AppColors.success,
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Tautan reset telah dikirim!",
                  style: AppStyles.bodyMedium.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Cek inbox email Anda dan ikuti instruksi untuk reset kata sandi.",
                  style: AppStyles.small.copyWith(
                    color: AppColors.success.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleSendLink() async {
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      // TODO: Show error message
      return;
    }

    if (!email.contains('@')) {
      // TODO: Show error message
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
      _linkSent = true;
    });

    // Clear email field after sending
    _emailController.clear();
    
    // Auto hide success message after 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _linkSent = false;
        });
      }
    });
  }
}