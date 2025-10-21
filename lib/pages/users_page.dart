// lib/pages/users_page.dart
import 'package:flutter/material.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Esta es la página simple de "Usuarios"
    return const Center(
      child: Text(
        'Pantalla de Usuarios',
        style: TextStyle(fontSize: 20, color: Colors.grey),
      ),
    );
  }
}