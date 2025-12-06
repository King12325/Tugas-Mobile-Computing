import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true;

  // Checkbox MFA
  bool _enableMfa = false;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ============================================================
  // ===============  FUNCTION HANDLE LOGIN  =====================
  // ============================================================
  void _handleLogin() {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Email dan kata sandi tidak boleh kosong."),
        ),
      );
      return;
    }

    // Jika MFA diaktifkan → arahkan ke MFA Method
    if (_enableMfa) {
      Navigator.pushNamed(context, AppRoutes.otpVerification);
      return;
    }

    // Jika tidak → langsung masuk dashboard
    Navigator.pushNamed(context, AppRoutes.dashboard);
  }

  // ============================================================
  // ========================== UI ==============================
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEEF1F7),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------------- HEADER -----------------
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(30, 90, 30, 80),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff6C7BFF),
                        Color(0xff41D8BF),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(55),
                      bottomRight: Radius.circular(55),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Welcome Back!",
                        style: GoogleFonts.poppins(
                          fontSize: 26,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Let's secure your digital world",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.85),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ========================================================
            // ======================= FORM ===========================
            // ========================================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ---------------- EMAIL FIELD ----------------
                  _label("Alamat Email"),
                  _inputField(
                    controller: _emailController,
                    icon: Icons.email_outlined,
                    hint: "email.kamu@example.cc",
                  ),

                  const SizedBox(height: 22),

                  // ---------------- PASSWORD --------------------
                  _label("Kata Sandi"),
                  _passwordField(),

                  const SizedBox(height: 22),

                  // ==================================================
                  // ================ CHECKBOX MFA ====================
                  // ==================================================
                  Row(
                    children: [
                      Checkbox(
                        value: _enableMfa,
                        activeColor: const Color(0xff6C7BFF),
                        onChanged: (value) {
                          setState(() {
                            _enableMfa = value!;
                          });
                        },
                      ),
                      Text(
                        "Aktifkan Autentikasi Multi-Faktor (MFA)",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ---------------- MFA CARD (FIGMA) -----------------
                  if (_enableMfa)
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xff41D8BF),
                            Color(0xff6C7BFF),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.shield_outlined,
                              size: 26, color: Colors.white),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              "MFA aktif! Kamu akan diminta memilih metode verifikasi.",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 14,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 28),

                  // ---------------- LOGIN BUTTON ----------------
                  _loginButton(),

                  const SizedBox(height: 20),

                  // ---------------- FORGOT PASSWORD ---------------
                  Center(
                    child: GestureDetector(
                      onTap: () =>
                          Navigator.pushNamed(context, AppRoutes.forgotPassword),
                      child: Text(
                        "Lupa Kata Sandi?",
                        style: GoogleFonts.poppins(
                          color: const Color(0xff3D5BF6),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // ---------------- REGISTER ------------------------
                  Center(
                    child: GestureDetector(
                      onTap: () =>
                          Navigator.pushNamed(context, AppRoutes.register),
                      child: RichText(
                        text: TextSpan(
                          text: "Belum punya akun? ",
                          style: GoogleFonts.poppins(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text: "Daftar di sini",
                              style: GoogleFonts.poppins(
                                color: const Color(0xff3D5BF6),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // ==================== REUSABLE WIDGETS ======================
  // ============================================================

  Widget _label(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        color: Colors.grey[700],
        fontWeight: FontWeight.w600,
        fontSize: 14,
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required IconData icon,
    required String hint,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: const Color(0xff6C7BFF)),
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(18),
          hintStyle: GoogleFonts.poppins(
            color: Colors.grey[500],
          ),
        ),
        style: GoogleFonts.poppins(),
      ),
    );
  }

  Widget _passwordField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: _passwordController,
        obscureText: _obscurePassword,
        decoration: InputDecoration(
          prefixIcon:
              const Icon(Icons.lock_outline, color: Color(0xff6C7BFF)),
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword
                  ? Icons.visibility_rounded
                  : Icons.visibility_off_rounded,
              color: Colors.grey[500],
            ),
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
          ),
          hintText: "Masukkan kata sandi",
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(18),
          hintStyle: GoogleFonts.poppins(
            color: Colors.grey[500],
          ),
        ),
        style: GoogleFonts.poppins(),
      ),
    );
  }

  Widget _loginButton() {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xff6C7BFF),
            Color(0xff41D8BF),
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _handleLogin,
          borderRadius: BorderRadius.circular(25),
          child: Center(
            child: Text(
              "Masuk dengan Aman",
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
