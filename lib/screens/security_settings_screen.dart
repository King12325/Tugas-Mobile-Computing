import 'package:flutter/material.dart';

class SecuritySettingsScreen extends StatelessWidget {
  const SecuritySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        title: const Text(
          "Keamanan Akun",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Header
          const Text(
            "Pengaturan Keamanan",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          // MFA Card
          _buildSecurityCard(
            icon: Icons.shield_outlined,
            title: "Multi-Factor Authentication",
            subtitle: "Tambahkan lapisan keamanan tambahan",
            trailing: Switch(
              value: true,
              onChanged: (value) {},
              activeThumbColor: const Color(0xFF4C6FFF),
            ),
          ),

          const SizedBox(height: 16),

          // Change Password
          _buildSecurityCard(
            icon: Icons.lock_outline,
            title: "Ubah Kata Sandi",
            subtitle: "Perbarui kata sandi akun Anda",
            onTap: () {},
          ),

          const SizedBox(height: 16),

          // Trusted Devices
          _buildSecurityCard(
            icon: Icons.devices_other,
            title: "Perangkat Terpercaya",
            subtitle: "Kelola perangkat yang pernah login",
            onTap: () {},
          ),

          const SizedBox(height: 16),

          // Login History
          _buildSecurityCard(
            icon: Icons.history,
            title: "Riwayat Login",
            subtitle: "Lihat aktivitas login terakhir",
            onTap: () {},
          ),

          const SizedBox(height: 30),

          // Danger Zone
          const Text(
            "Zona Berbahaya",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 12),

          _buildSecurityCard(
            icon: Icons.delete_forever,
            title: "Hapus Akun",
            subtitle: "Menghapus akun secara permanen",
            iconColor: Colors.red,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  // Card Widget
  Widget _buildSecurityCard({
    required IconData icon,
    required String title,
    required String subtitle,
    Color iconColor = const Color(0xFF4C6FFF),
    Widget? trailing,
    void Function()? onTap,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 3),
                blurRadius: 12,
                color: Colors.black.withOpacity(0.06),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: iconColor, size: 26),
              ),

              const SizedBox(width: 16),

              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              // Trailing Widget
              if (trailing != null) trailing,
              if (trailing == null)
                Icon(Icons.chevron_right,
                    color: Colors.grey.shade600, size: 26),
            ],
          ),
        ),
      ),
    );
  }
}
