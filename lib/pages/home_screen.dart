// lib/pages/home_screen.dart
import 'package:flutter/material.dart';
// Asegúrate que esta ruta 'examen_parcial2' coincida con tu proyecto
import 'package:examen_parcial2/pages/login_screen.dart'; // Para la función de salir
import 'package:examen_parcial2/pages/post_page.dart';  // Corregido: 'posts_page.dart'
import 'package:examen_parcial2/pages/users_page.dart';  // Página de Usuarios

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Inicia en 1 (Posts) para coincidir con la imagen
  int _paginaActual = 1;

  // Lista de las páginas (widgets) que se mostrarán
  final List<Widget> _paginas = [
    const UsersPage(),
    PostsPage(), // Asegúrate que esta clase se llame 'PostsPage'
  ];

  void _onItemTapped(int index) {
    setState(() {
      _paginaActual = index;
    });
  }

  void _logout() {
    // Botón "Regresar" (funcionalidad de salir)
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Listado de Posts'),
        actions: [
          // Widget IconButton para darle la funcionalidad de salir
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: _logout,
            tooltip: 'Salir',
          ),
        ],
      ),
      // El body ahora es la página seleccionada de la lista
      body: _paginas[_paginaActual],

      // Botón de agregar
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Acción de agregar
        },
        backgroundColor: const Color(0xFFE0B6FF),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      // Ubicación del botón flotante
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Menú inferior
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Usuarios',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: 'Posts',
          ),
        ],
        currentIndex: _paginaActual,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFF6750A4),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        elevation: 5,
      ),
    );
  }
}