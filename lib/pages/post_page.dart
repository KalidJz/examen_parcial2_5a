// lib/pages/posts_page.dart
import 'package:flutter/material.dart';
// Asegúrate de que esta ruta a tu modelo sea correcta
import 'package:examen_parcial2/models/post_model.dart'; 

class PostsPage extends StatelessWidget {
  PostsPage({super.key});

  // Lista de posts previamente cargados
  final List<Post> posts = [
    Post('Primer post', 'Este es el primer articulo del blog.'),
    Post('Segundo post', 'Aprendiendo Flutter paso a paso.'),
    Post('Tercer post', 'Cómo crear apps modernas facilmente.'),
  ];

  @override
  Widget build(BuildContext context) {
    // Es solo el Widget ListView del requisito
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Colors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            title: Text(post.title,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(post.subtitle),
          ),
        );
      },
    );
  }
}