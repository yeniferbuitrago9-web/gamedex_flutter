import 'package:flutter/material.dart';

class AgregarProductoScreen extends StatefulWidget {
  const AgregarProductoScreen({super.key});

  @override
  State<AgregarProductoScreen> createState() => _AgregarProductoScreenState();
}

class _AgregarProductoScreenState extends State<AgregarProductoScreen> {
  // REQUERIMIENTO: TextEditingController (para capturar lo que se escribe)
  final _nombreController = TextEditingController();
  final _consolaController = TextEditingController();
  final _precioController = TextEditingController();

  @override
  void dispose() {
    // IMPORTANTE: Limpiar controladores para no gastar memoria
    _nombreController.dispose();
    _consolaController.dispose();
    _precioController.dispose();
    super.dispose();
  }

  void _guardarProducto() {
    // Lógica sencilla: solo mostramos un mensaje por ahora.
    // Aquí es donde tus compañeros conectarían la lógica de verdad.
    final nombre = _nombreController.text;
    
    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor ponle un nombre al juego. 🎮')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('¡$nombre agregado exitosamente! (Simulación) 🎉')),
    );

    // Volvemos a la pantalla anterior
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(                
        title: const Text('Publicar Nuevo Juego'),
        backgroundColor: Colors.indigo.shade800,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        // REQUERIMIENTO: Layout Column
        child: Column(                
          children: [
            // REQUERIMIENTO: Decorador (Container avanzado para el estilo)
            Container(                
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.indigo.shade100),
              ),
              child: const Text(
                'Completa los datos para poner tu videojuego a la venta o intercambio.',
                style: TextStyle(color: Colors.indigo),
              ),
            ),
            const SizedBox(height: 20),
            
            // REQUERIMIENTO: TextField y sus controladores
            TextField(                
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre del Videojuego',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.gamepad),
              ),
            ),
            const SizedBox(height: 15),
            
            TextField(
              controller: _consolaController,
              decoration: const InputDecoration(
                labelText: 'Consola (ej. PS5, Xbox, Switch)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.videogame_asset),
              ),
            ),
            const SizedBox(height: 15),
            
            TextField(
              controller: _precioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Precio de venta/intercambio (\$)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
              ),
            ),
            const SizedBox(height: 30),
            
            // Botón de acción
            ElevatedButton.icon(
              onPressed: _guardarProducto,
              icon: const Icon(Icons.cloud_upload),
              label: const Text('PUBLICAR JUEGO'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}