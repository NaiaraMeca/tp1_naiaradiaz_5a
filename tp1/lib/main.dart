import 'package:flutter/material.dart';
import 'package:tp1/rutas.dart';// IMPORTAMOS LAS COSAS DE RUTAS


void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  // DECIMOS Q LOGIN PUEDE CAMBIAR
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: rutaGen, // DECLARAMOS A rutaGen COMO LA COMUNICADORA ENTRE PANTALLAS
      debugShowCheckedModeBanner: false,
    );
  }
}





