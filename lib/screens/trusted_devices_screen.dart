import 'package:flutter/material.dart';

class TrustedDevicesScreen extends StatelessWidget {
  const TrustedDevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final devices = [
      {
        "name": "Samsung Galaxy A52",
        "location": "Samarinda, Indonesia",
        "date": "Login terakhir: 12 Jan 2025",
        "icon": Icons.smartphone,
        "active": true,
      },
      {
        "name": "Windows 11 Laptop",
        "location": "Samarinda, Indonesia",
        "date": "Login terakhir: 08 Jan 2025",
        "icon": Icons.laptop_mac,
        "active": false,
      },
      {
        "name": "iPad Air",
        "location": "Surabaya, Indonesia",
        "date": "Login terakhir: 20 Des 2024",
        "icon": Icons.tablet_mac,
        "active": false,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        title: const Text(
          "Perangkat Terpercaya",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Daftar perangkat yang pernah login ke akun Anda.",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 20),

          // LIST DEVICES
          for (var device in devices)
            _buildDeviceCard(
              name: device["name"] as String,
              location: device["location"] as String,
              date: device["date"] as String,
              icon: device["icon"] as IconData,
              active: device["active"] as bool,
              onRemove: () {},
            ),
        ],
      ),
    );
  }

  Widget _buildDeviceCard({
    required String name,
    required String location,
    required String date,
    required IconData icon,
    required bool active,
    required VoidCallback onRemove,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon DEVICE
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF4C6FFF).withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, size: 32, color: const Color(0xFF4C6FFF)),
          ),

          const SizedBox(width: 16),

          // DEVICE INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(location,
                    style: TextStyle(
                        color: Colors.grey.shade600, fontSize: 13)),
                const SizedBox(height: 4),
                Text(date,
                    style: TextStyle(
                        color: Colors.grey.shade500, fontSize: 12)),
                if (active) ...[
                  const SizedBox(height: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      "Perangkat Aktif",
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ]
              ],
            ),
          ),

          // REMOVE BUTTON
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.delete_outline, color: Colors.red),
          ),
        ],
      ),
    );
  }
}
