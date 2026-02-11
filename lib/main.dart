import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Lala',
      home: Scaffold(
        // 1. AppBar con diseño guinda y iconos solicitados
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: const Color(0xFF800020), // Guinda moderno
          title: const Text('Lala de Max', style: TextStyle(color: Colors.white)),
          leading: const Icon(Icons.agriculture, color: Colors.white), // Icono vaca/leche
          actions: [
            IconButton(icon: const Icon(Icons.build, color: Colors.white), onPressed: () {}),
            IconButton(icon: const Icon(Icons.emergency, color: Colors.white), onPressed: () {}),
            IconButton(icon: const Icon(Icons.camera_alt, color: Colors.white), onPressed: () {}),
          ],
        ),
        
        // 2. Body con las 4 tarjetas y sus URLs
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _crearTarjeta(
              'https://raw.githubusercontent.com/LiraRodriguezMaximiliano/imagenes-para-flutter-6I-11-02-26/refs/heads/main/L1.png', 
              'Leche Entera'
            ),
            _crearTarjeta(
              'https://raw.githubusercontent.com/LiraRodriguezMaximiliano/imagenes-para-flutter-6I-11-02-26/refs/heads/main/Yogurt.png', 
              'Yogurt Natural'
            ),
            _crearTarjeta(
              'https://raw.githubusercontent.com/LiraRodriguezMaximiliano/imagenes-para-flutter-6I-11-02-26/refs/heads/main/Queso.png', 
              'Queso Fresco'
            ),
            _crearTarjeta(
              'https://raw.githubusercontent.com/LiraRodriguezMaximiliano/imagenes-para-flutter-6I-11-02-26/refs/heads/main/Mantequilla.png', 
              'Mantequilla'
            ),
          ],
        ),
      ),
    );
  }

  // Función para construir cada tarjeta (Card)
  Widget _crearTarjeta(String urlImagen, String titulo) {
    return Card(
      color: const Color(0xFFE3F2FD), // Azul claro
      elevation: 5, // Sombreado
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          radius: 30,
          backgroundImage: NetworkImage(urlImagen),
        ),
        title: Text(
          titulo,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        subtitle: const Text(
          'Producto de alta calidad',
          style: TextStyle(color: Colors.black54),
        ),
        trailing: const Icon(
          Icons.favorite,
          color: Color(0xFF800020), // Icono like guinda
        ),
      ),
    );
  }
}