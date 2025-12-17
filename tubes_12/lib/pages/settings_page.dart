import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              "Pengaturan",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),

          // MENU
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.black12),
            ),
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.language),
                  title: Text("Bahasa"),
                  subtitle: Text("Indonesia"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.palette),
                  title: Text("Tema Aplikasi"),
                  subtitle: Text("Terang"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.notifications),
                  title: Text("Notifikasi"),
                  subtitle: Text("Aktif"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.lock),
                  title: Text("Privasi & Keamanan"),
                  subtitle: Text("Atur akses akun"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Logout'),
                    content: const Text('Yakin ingin logout?'),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Batal')),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Berhasil logout')),
                          );
                        },
                        child: const Text('Ya'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Logout"),
            ),
          ),
        ],
      ),
    );
  }
}