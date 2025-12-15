import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Danh sách bài tập Flutter',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),

          // --- Menu các bài ---
          ListTile(
            title: const Text("Bài 1"),
            onTap: () {
              Navigator.pushNamed(context, '/bai1');
            },
          ),
          ListTile(
            title: const Text("Bài 2"),
            onTap: () {
              Navigator.pushNamed(context, '/bai2');
            },
          ),
          ListTile(
            title: const Text("Bài 3"),
            onTap: () {
              Navigator.pushNamed(context, '/bai3');
            },
          ),
        ],
      ),
    );
  }
}
