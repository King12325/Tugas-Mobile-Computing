import 'package:flutter/material.dart';
import 'account_info_screen.dart';
import 'security_settings_screen.dart';
import 'trusted_devices_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        title: const Text(
          "Pengaturan",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Pengaturan Akun",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 10),

          _buildMenuTile(
            context,
            icon: Icons.person_outline,
            title: "Informasi Akun",
            subtitle: "Nama, email, password, foto profil",
            page: const AccountInfoScreen(),
          ),

          _buildMenuTile(
            context,
            icon: Icons.security_outlined,
            title: "Keamanan",
            subtitle: "Password, PIN, autentikasi ganda",
            page: const SecuritySettingsScreen(),
          ),

          _buildMenuTile(
            context,
            icon: Icons.devices_other,
            title: "Perangkat Terpercaya",
            subtitle: "Kelola perangkat yang pernah login",
            page: const TrustedDevicesScreen(),
          ),

          const SizedBox(height: 25),
          const Text(
            "Preferensi",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 10),

          _buildPreferenceTile(
            icon: Icons.language_outlined,
            title: "Bahasa",
            subtitle: "Bahasa aplikasi: Indonesia",
            onTap: () {},
          ),

          _buildPreferenceTile(
            icon: Icons.dark_mode_outlined,
            title: "Mode Gelap",
            subtitle: "Tema aplikasi",
            trailing: Switch(
              value: false,
              onChanged: (v) {},
            ),
          ),

          const SizedBox(height: 30),

          Center(
            child: Text(
              "Versi aplikasi 1.0.0",
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ),
        ],
      ),
    );
  }

  // -----------------------
  // MENU TILE (dengan navigasi)
  // -----------------------
  Widget _buildMenuTile(BuildContext context,
      {required IconData icon,
      required String title,
      required String subtitle,
      required Widget page}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF4C6FFF).withOpacity(0.15),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: const Color(0xFF4C6FFF)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.keyboard_arrow_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }

  // -----------------------
  // PREFERENCE TILE (tanpa navigasi)
  // -----------------------
  Widget _buildPreferenceTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: Colors.black87),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: trailing ?? const Icon(Icons.keyboard_arrow_right),
        onTap: onTap,
      ),
    );
  }
}
