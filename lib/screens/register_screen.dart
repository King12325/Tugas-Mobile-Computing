// File: register_screen.dart (versi final)
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_colors.dart';
import '../themes/app_styles.dart';
import '../routes/app_routes.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreeToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
              padding: AppStyles.headerPadding,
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
                    "Buat Akun Baru",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Daftar untuk mulai mengamankan dunia digitalmu",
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
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---------------- NAMA LENGKAP ----------------
                    _buildLabel("Nama Lengkap"),
                    _buildTextField(
                      controller: _nameController,
                      hintText: "Masukkan nama lengkap",
                      icon: Icons.person_rounded,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama lengkap wajib diisi';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // ---------------- EMAIL ----------------
                    _buildLabel("Alamat Email"),
                    _buildTextField(
                      controller: _emailController,
                      hintText: "email.kamu@example.cc",
                      icon: Icons.email_rounded,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Email wajib diisi';
                        }
                        if (!value.contains('@')) {
                          return 'Email tidak valid';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // ---------------- PASSWORD ----------------
                    _buildLabel("Kata Sandi"),
                    _buildPasswordField(
                      controller: _passwordController,
                      hintText: "Masukkan kata sandi",
                      obscureText: _obscurePassword,
                      onToggleVisibility: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Kata sandi wajib diisi';
                        }
                        if (value.length < 8) {
                          return 'Minimal 8 karakter';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // ---------------- KONFIRMASI PASSWORD ----------------
                    _buildLabel("Konfirmasi Kata Sandi"),
                    _buildPasswordField(
                      controller: _confirmPasswordController,
                      hintText: "Masukkan ulang kata sandi",
                      obscureText: _obscureConfirmPassword,
                      onToggleVisibility: () {
                        setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Konfirmasi kata sandi wajib diisi';
                        }
                        if (value != _passwordController.text) {
                          return 'Kata sandi tidak cocok';
                        }
                        return null;
                      },
                      icon: Icons.lock_reset_rounded,
                    ),

                    const SizedBox(height: 20),

                    // ---------------- TERMS CHECKBOX ----------------
                    _buildTermsCheckbox(),

                    const SizedBox(height: 30),

                    // ---------------- BUTTON DAFTAR ----------------
                    _buildRegisterButton(),

                    const SizedBox(height: 25),

                    // ---------------- SUDAH PUNYA AKUN? ----------------
                    _buildLoginLink(),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------- HELPER WIDGETS --------------------

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: AppStyles.label,
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: AppStyles.cardDecoration.copyWith(
        boxShadow: AppStyles.softShadow,
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: AppStyles.inputDecoration(
          hintText: hintText,
          prefixIcon: Icon(icon, color: AppColors.primary),
        ),
        style: AppStyles.body,
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hintText,
    required bool obscureText,
    required VoidCallback onToggleVisibility,
    String? Function(String?)? validator,
    IconData icon = Icons.lock_rounded,
  }) {
    return Container(
      decoration: AppStyles.cardDecoration.copyWith(
        boxShadow: AppStyles.softShadow,
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        validator: validator,
        decoration: AppStyles.inputDecoration(
          hintText: hintText,
          prefixIcon: Icon(icon, color: AppColors.primary),
          suffixIcon: IconButton(
            icon: Icon(
              obscureText ? Icons.visibility_rounded : Icons.visibility_off_rounded,
              color: AppColors.textHint,
            ),
            onPressed: onToggleVisibility,
          ),
        ),
        style: AppStyles.body,
      ),
    );
  }

  Widget _buildTermsCheckbox() {
    return Container(
      padding: AppStyles.paddingMedium,
      decoration: AppStyles.cardDecoration.copyWith(
        boxShadow: AppStyles.softShadow,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Checkbox(
              value: _agreeToTerms,
              onChanged: (value) {
                setState(() {
                  _agreeToTerms = value ?? false;
                });
              },
              activeColor: AppColors.primary,
              checkColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  const TextSpan(
                    text: "Saya menyetujui ",
                    style: AppStyles.small,
                  ),
                  TextSpan(
                    text: "Syarat & Ketentuan",
                    style: AppStyles.small.copyWith(
                      color: AppColors.primaryVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const TextSpan(
                    text: " dan ",
                    style: AppStyles.small,
                  ),
                  TextSpan(
                    text: "Kebijakan Privasi",
                    style: AppStyles.small.copyWith(
                      color: AppColors.primaryVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegisterButton() {
    return Material(
      borderRadius: AppStyles.radiusXLarge,
      elevation: 0,
      child: InkWell(
        onTap: _handleRegister,
        borderRadius: AppStyles.radiusXLarge,
        child: Container(
          height: 55,
          decoration: BoxDecoration(
            gradient: AppColors.buttonGradient,
            borderRadius: AppStyles.radiusXLarge,
            boxShadow: AppStyles.buttonShadow,
          ),
          child: Center(
            child: Text(
              "Daftar Sekarang",
              style: AppStyles.buttonLarge,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Center(
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Sudah punya akun? ",
                style: AppStyles.body.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              TextSpan(
                text: "Masuk di sini",
                style: AppStyles.bodyMedium.copyWith(
                  color: AppColors.primaryVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleRegister() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!_agreeToTerms) {
      // TODO: Show snackbar about terms agreement
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap setujui Syarat & Ketentuan'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    // TODO: Implement actual register logic
    print('Register: $name, $email');

    // Navigate to OTP verification
    Navigator.pushReplacementNamed(context, AppRoutes.otpVerification, arguments: {'email': email});
  }
}