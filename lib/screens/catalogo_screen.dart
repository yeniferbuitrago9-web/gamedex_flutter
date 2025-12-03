import 'package:flutter/material.dart';
import 'detalle_screen.dart';

// Creamos un modelo de datos simple para la demostración
class Videojuego {
  final String nombre;
  final String consola;
  final double precio;

  Videojuego({
    required this.nombre,
    required this.consola,
    required this.precio,
  });
}

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});

  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  // REQUERIMIENTO: Lector de Entradas (TextEditingController)
  final TextEditingController _searchController = TextEditingController();

  // Lista dummy de datos (A ser reemplazada por los compañeros)
  final List<Videojuego> _juegos = [
    Videojuego(nombre: 'Cyberpunk 2077', consola: 'PS5', precio: 45.99),
    Videojuego(nombre: 'Red Dead Redemption 2', consola: 'Xbox', precio: 30.00),
    Videojuego(nombre: 'The Witcher 3', consola: 'Switch', precio: 19.99),
    Videojuego(nombre: 'Elden Ring', consola: 'PS5', precio: 55.00),
    Videojuego(nombre: 'God of War R.', consola: 'PS5', precio: 60.00),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Juegos'),
        backgroundColor: Colors.green.shade700,
      ),
      body: Column(
        children: [
          // REQUERIMIENTO: Lector de Entradas (TextField)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Buscar juego o consola',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(25.0)),
                ),
              ),
              // Aquí tus compañeros pueden implementar la lógica de filtrado
              onChanged: (value) {
                // Lógica de filtrado pendiente
              },
            ),
          ),
          Expanded(
            // REQUERIMIENTO: Generador de Listas (ListView.builder)
            child: ListView.builder(
              itemCount: _juegos.length,
              itemBuilder: (context, index) {
                final juego = _juegos[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: const Icon(Icons.gamepad, color: Colors.teal),
                    title: Text(juego.nombre),
                    subtitle: Text(
                      '${juego.consola} - \$${juego.precio.toStringAsFixed(2)}',
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {
                      // REQUERIMIENTO: Navegador (Ruta Anónima para pasar objeto)
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetalleScreen(juego: juego),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
