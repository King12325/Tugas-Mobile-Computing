import 'package:flutter/material.dart';

class LoginHistoryScreen extends StatelessWidget {
  const LoginHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> loginHistory = [
      {
        "device": "Samsung Galaxy A52",
        "location": "Samarinda",
        "time": "12 Desember 2025, 14:22"
      },
      {
        "device": "Windows 10 - Chrome",
        "location": "Balikpapan",
        "time": "10 Desember 2025, 09:10"
      },
      {
        "device": "iPhone 12",
        "location": "Jakarta",
        "time": "7 Desember 2025, 21:44"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Login"),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: loginHistory.length,
        itemBuilder: (context, index) {
          final history = loginHistory[index];

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: const Icon(Icons.devices, size: 32),
              title: Text(history["device"] ?? "-"),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Lokasi: ${history["location"]}"),
                  Text("Waktu: ${history["time"]}"),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            ),
          );
        },
      ),
    );
  }
}
