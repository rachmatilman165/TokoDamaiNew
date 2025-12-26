import 'package:flutter/material.dart';
import 'package:tampil_produk/uilogin.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => ScreenAkun();
}

class ScreenAkun extends State<AccountScreen> {
  @override
  void initState() {
    _getPrefs();
    super.initState();
  }

  String username = "";
  String email = "";

  Future _getPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    String? Ussername = prefs.getString('savedUsername');
    String? Email = prefs.getString('savedEmail');

    setState(() {
      username = Ussername.toString();
      email = Email.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Bagian Profil
              _buildProfileSection(),
              const SizedBox(height: 24),

              // Bagian Opsi Menu
              _buildMenuOption(
                icon: Icons.edit,
                title: 'Edit Profil',
                onTap: () {
                  // Aksi ketika "Edit Profil" ditekan

                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   const SnackBar(content: Text('Anda menekan Edit Profil')),
                  // );
                },
              ),
              _buildMenuOption(
                icon: Icons.settings,
                title: 'Pengaturan',
                onTap: () {
                  // Aksi ketika "Pengaturan" ditekan
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   const SnackBar(content: Text('Anda menekan Pengaturan')),
                  // );
                },
              ),
              _buildMenuOption(
                icon: Icons.lock,
                title: 'Ubah Kata Sandi',
                onTap: () {
                  // Aksi ketika "Ubah Kata Sandi" ditekan
                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   const SnackBar(
                  //     content: Text('Anda menekan Ubah Kata Sandi'),
                  //   ),
                  // );
                },
              ),
              _buildMenuOption(
                icon: Icons.logout,
                title: 'Keluar',
                onTap: () {
                  // Aksi ketika "Keluar" ditekan
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => loginers()),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Anda Telah Keluar')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget untuk bagian profil
  Widget _buildProfileSection() {
    return Column(
      children: [
        CircleAvatar(
          radius: 60,
          backgroundImage: NetworkImage(
            'https://via.placeholder.com/150',
          ), // Ganti dengan URL foto profil Anda
        ),
        SizedBox(height: 12),
        Text(
          username,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(email, style: TextStyle(fontSize: 16, color: Colors.grey)),
      ],
    );
  }

  // Widget untuk opsi menu
  Widget _buildMenuOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
