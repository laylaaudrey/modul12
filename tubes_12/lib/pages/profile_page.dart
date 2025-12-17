import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // TITLE + SETTINGS ICON
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Profil",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.settings, size: 30),
              ],
            ),
          ),

          // PROFILE AVATAR
          CircleAvatar(radius: 50, backgroundColor: Colors.blueAccent),
          const SizedBox(height: 15),
          const Text(
            "Nama Pengguna",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text("nama@email.com", style: TextStyle(color: Colors.grey)),

          const SizedBox(height: 30),

          // MENU CARD
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.black12),
            ),
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Edit Profil"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
                const Divider(),
                const ListTile(
                  leading: Icon(Icons.lock),
                  title: Text("Ubah Password"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
                const Divider(),
                const ListTile(
                  leading: Icon(Icons.info),
                  title: Text("Tentang Aplikasi"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text("Logout",
                      style: TextStyle(color: Colors.red)),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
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
                                const SnackBar(
                                    content: Text('Berhasil logout')),
                              );
                            },
                            child: const Text('Ya'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}