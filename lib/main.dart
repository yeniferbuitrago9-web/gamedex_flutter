import 'package:flutter/material.dart';
import 'screens/agregar_producto_screen.dart';
import 'screens/home_screen.dart';
import 'screens/catalogo_screen.dart';
import 'screens/detalle_screen.dart'; 

void main() => runApp(const VideojuegosApp());

class VideojuegosApp extends StatelessWidget {
  const VideojuegosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GameDex',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        fontFamily: 'Montserrat', // Usaremos una fuente personalizada (Assets)
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/catalogo': (context) => const CatalogoScreen(),
        '/agregar': (context) => const AgregarProductoScreen(),
        '/': (context) => const HomeScreen(),
        '/catalogo': (context) => const CatalogoScreen(),
        // Usaremos rutas anónimas para la pantalla de detalle para pasar el objeto
      },
    );
  }
}
