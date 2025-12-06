import 'package:flutter/material.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController oldPassController = TextEditingController();
  final TextEditingController newPassController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();

  bool oldVisible = false;
  bool newVisible = false;
  bool confirmVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ubah Kata Sandi"),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildPasswordField(
              controller: oldPassController,
              label: "Kata Sandi Lama",
              visible: oldVisible,
              onToggle: () {
                setState(() => oldVisible = !oldVisible);
              },
            ),
            const SizedBox(height: 16),
            _buildPasswordField(
              controller: newPassController,
              label: "Kata Sandi Baru",
              visible: newVisible,
              onToggle: () {
                setState(() => newVisible = !newVisible);
              },
            ),
            const SizedBox(height: 16),
            _buildPasswordField(
              controller: confirmPassController,
              label: "Konfirmasi Kata Sandi",
              visible: confirmVisible,
              onToggle: () {
                setState(() => confirmVisible = !confirmVisible);
              },
            ),
            const SizedBox(height: 30),

            // Tombol Simpan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _savePassword,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Simpan Perubahan",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required bool visible,
    required VoidCallback onToggle,
  }) {
    return TextField(
      controller: controller,
      obscureText: !visible,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        suffixIcon: IconButton(
          icon: Icon(visible ? Icons.visibility : Icons.visibility_off),
          onPressed: onToggle,
        ),
      ),
    );
  }

  void _savePassword() {
    final oldPass = oldPassController.text;
    final newPass = newPassController.text;
    final confirmPass = confirmPassController.text;

    if (oldPass.isEmpty || newPass.isEmpty || confirmPass.isEmpty) {
      _showMessage("Semua kolom harus diisi!");
      return;
    }

    if (newPass != confirmPass) {
      _showMessage("Konfirmasi kata sandi tidak cocok!");
      return;
    }

    _showMessage("Kata sandi berhasil diubah!");
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
