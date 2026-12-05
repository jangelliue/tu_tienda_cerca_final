import 'package:flutter/material.dart';

import 'ui/acceso/widgets/acceso_pantalla.dart';

void main() {
  runApp(const TuTiendaCercaApp());
}

class TuTiendaCercaApp extends StatelessWidget {
  const TuTiendaCercaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tu Tienda Cerca',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF167A5A),
        ),
      ),
      home: const AccesoPantalla(),
    );
  }
}