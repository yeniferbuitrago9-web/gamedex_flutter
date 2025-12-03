import 'package:flutter/material.dart';
import 'catalogo_screen.dart'; // Importamos el modelo de datos

class DetalleScreen extends StatelessWidget {
  final Videojuego juego;
  
  // Recibimos el objeto del juego
  const DetalleScreen({super.key, required this.juego});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(juego.nombre),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Detalle de Producto',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              Text('Consola: ${juego.consola}'),
              Text('Precio: \$${juego.precio.toStringAsFixed(2)}'),
              const SizedBox(height: 40),
              // Aquí tus compañeros deben implementar:
              // - Un Container con más propiedades avanzadas.
              // - Imágenes del juego desde Assets.
              // - Un botón de "Comprar" o "Intercambiar".
              const Text(
                'Aquí falta el diseño avanzado del Detalle,',
                textAlign: TextAlign.center,
                style: TextStyle(fontStyle: FontStyle.italic, color: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}