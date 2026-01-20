import 'package:flutter/material.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        children: [
          Container(
            height: 140,
            color: Colors.red,
            alignment: Alignment.center,
            child: const Text(
              'Aplikasi Belajar',
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.red),
            title: const Text('Semua Materi'),
            onTap: () => Navigator.pushReplacementNamed(context, '/'),
          ),
          ListTile(
            leading: const Icon(Icons.video_library, color: Colors.red),
            title: const Text('Video'),
            onTap: () => Navigator.pushReplacementNamed(context, '/video'),
          ),
          ListTile(
            leading: const Icon(Icons.menu_book, color: Colors.red),
            title: const Text('Modul'),
            onTap: () => Navigator.pushReplacementNamed(context, '/modul'),
          ),
        ],
      ),
    );
  }
}
