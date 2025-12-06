import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_colors.dart';
import '../themes/app_styles.dart';
import '../routes/app_routes.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String? email; // Jadikan nullable
  final String? phone; // Tambahkan phone
  final bool? isForgotPassword; // Tambahkan ini

  // Jadikan semua parameter optional
  const OtpVerificationScreen({
    super.key, 
    this.email,
    this.phone,
    this.isForgotPassword = false,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _otpControllers =
      List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  
  bool _isLoading = false;
  int _resendCountdown = 58; // Sesuai Figma: 58s
  
  // Variabel untuk menyimpan data yang akan ditampilkan
  late String _displayEmail;
  late String _displayPhone;
  late bool _isForgotPasswordFlow;

  @override
  void initState() {
    super.initState();
    
    // Ambil data dari arguments JIKA ADA, jika tidak gunakan dari widget
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      
      setState(() {
        _displayEmail = args?['email'] ?? widget.email ?? '';
        _displayPhone = args?['phone'] ?? widget.phone ?? '';
        _isForgotPasswordFlow = args?['isForgotPassword'] ?? widget.isForgotPassword ?? false;
      });
    });
    
    _setupOtpListeners();
    _startResendTimer();
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _setupOtpListeners() {
    for (int i = 0; i < _otpControllers.length; i++) {
      _otpControllers[i].addListener(() {
        if (_otpControllers[i].text.isNotEmpty && i < _otpControllers.length - 1) {
          _focusNodes[i + 1].requestFocus();
        }
        
        // Auto verify jika semua field terisi
        if (_areAllFieldsFilled()) {
          _handleVerify();
        }
      });
    }
  }

  void _startResendTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _resendCountdown > 0) {
        setState(() {
          _resendCountdown--;
        });
        _startResendTimer();
      }
    });
  }

  bool _areAllFieldsFilled() {
    for (var controller in _otpControllers) {
      if (controller.text.isEmpty) return false;
    }
    return true;
  }

  String _getOtpCode() {
    return _otpControllers.map((controller) => controller.text).join();
  }

  void _clearOtpFields() {
    for (var controller in _otpControllers) {
      controller.clear();
    }
    _focusNodes[0].requestFocus();
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xFFF6F7FB),
    body: SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 80),

          // ---------------- ICON BLUE CARD (DARI FIGMA) ----------------
          Container(
            padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6A8BFF), Color(0xFF7BC8FF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: const Icon(
              Icons.shield_outlined,
              size: 50,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 25),

          // ---------------- TITLE CENTER (FIGMA) ----------------
          Text(
            "Verifikasi Identitas Anda",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
          ),

          const SizedBox(height: 5),

          // EMAIL / PHONE (MITEN SESUAI LOGIKA LAMA)
          if (_displayEmail.isNotEmpty)
            Text(
              "Kode dikirim ke: $_displayEmail",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          if (_displayPhone.isNotEmpty)
            Text(
              "Kode dikirim ke: $_displayPhone",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),

          const SizedBox(height: 40),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                // ---------------- OTP BOXES (FIGMA STYLE) ----------------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(6, (index) {
                    return Container(
                      width: 50,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ],
                      ),
                      child: TextField(
                        controller: _otpControllers[index],
                        focusNode: _focusNodes[index],
                        maxLength: 1,
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: const InputDecoration(
                          counterText: "",
                          border: InputBorder.none,
                        ),
                        onChanged: (value) {
                          if (value.isNotEmpty && index < 5) {
                            _focusNodes[index + 1].requestFocus();
                          } else if (value.isEmpty && index > 0) {
                            _focusNodes[index - 1].requestFocus();
                          }
                        },
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 35),

                // ---------------- TIMER BOX (KUNING FIGMA) ----------------
                Container(
                  padding: const EdgeInsets.symmetric(
                      vertical: 12, horizontal: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3D6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.access_time,
                          size: 18, color: Color(0xFFDC9B00)),
                      const SizedBox(width: 8),
                      Text(
                        _resendCountdown > 0
                            ? "Kirim ulang kode dalam ${_resendCountdown}s"
                            : "Kirim ulang kode",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: const Color(0xFFDC9B00),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // ---------------- BUTTON (GRADIENT FIGMA) ----------------
                GestureDetector(
                  onTap: _areAllFieldsFilled() ? _handleVerify : null,
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: _areAllFieldsFilled()
                          ? const LinearGradient(
                              colors: [Color(0xFF6A8BFF), Color(0xFF7BC8FF)],
                            )
                          : const LinearGradient(
                              colors: [Color(0xFFE0E0E0), Color(0xFFE0E0E0)],
                            ),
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
                              "Verifikasi & Lanjutkan",
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: _areAllFieldsFilled()
                                    ? Colors.white
                                    : Colors.grey[500],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // ---------------- RESEND LINK ----------------
                if (_resendCountdown == 0)
                  GestureDetector(
                    onTap: _handleResendOtp,
                    child: Text(
                      "Kirim ulang kode",
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        color: const Color(0xFF6A8BFF),
                        fontWeight: FontWeight.w600,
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


  void _handleVerify() async {
    final otpCode = _getOtpCode();
    
    if (otpCode.length != 6) {
      // TODO: Show error message
      _showSnackBar('Harap masukkan 6 digit kode OTP');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    // TODO: Implement actual OTP verification
    print('Verifying OTP: $otpCode for email: $_displayEmail');

    // Navigate based on flow
    if (_isForgotPasswordFlow) {
      Navigator.pushReplacementNamed(
        context, 
        AppRoutes.resetPassword,
        arguments: {'email': _displayEmail},
      );
    } else {
      Navigator.pushReplacementNamed(
        context, 
        AppRoutes.home,
        arguments: {'email': _displayEmail},
      );
    }
  }

  void _handleResendOtp() async {
    if (_resendCountdown > 0) return;

    setState(() {
      _resendCountdown = 58; // Reset ke 58 detik
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // TODO: Implement actual resend OTP logic
    print('Resending OTP to: $_displayEmail');
    
    // Clear OTP fields
    _clearOtpFields();
    
    // Show success message
    _showSnackBar('Kode OTP telah dikirim ulang');
    
    // Start timer
    _startResendTimer();
  }
  
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}