import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🕹️ GameDex'),
        backgroundColor: Colors.indigo.shade800,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Arreglo para SingleChildScrollView
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // REQUERIMIENTO: Decorador (Container Avanzado)
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0),
                color: Colors.blueGrey.shade100,
                boxShadow: const [ // Uso de const para optimizar
                  // Sombras avanzadas
                  BoxShadow(
                    color: Colors.black26,
                    offset: Offset(0, 4),
                    blurRadius: 8.0,
                  ),
                ],
                // REQUERIMIENTO: Importador de Recursos (Assets - Imagen)
                image: const DecorationImage(
                  image: AssetImage('assets/images/banner_principal.webp'),
                  fit: BoxFit.cover,
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                '¡Compra, Vende e Intercambia tus Juegos!',
                textAlign: TextAlign.center, // Alineación de texto
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(blurRadius: 10, color: Colors.black)],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // REQUERIMIENTO: Arquitecto de Layouts (Row, Expanded)
            Row(
              children: [
                Expanded(
                  child: _BotonAccion(
                    titulo: 'Ver Catálogo',
                    icono: Icons.list,
                    onTap: () {
                      // REQUERIMIENTO: Navegador
                      Navigator.pushNamed(context, '/catalogo');
                    },
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _BotonAccion(
                    titulo: 'Publicar Juego',
                    icono: Icons.add_box,
                    onTap: () {
                      // 🔥 REQUERIMIENTO: Navegador (FUNCIONALIDAD ACTUALIZADA) 🔥
                      // Navega a la pantalla de agregar producto que creamos
                      Navigator.pushNamed(context, '/agregar');
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            const Text(
              '🎮 Ofertas de la Semana',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Roboto',
              ),
            ),
            const SizedBox(height: 10),

            // REQUERIMIENTO: Arquitecto de Layouts (Flexible)
            Flexible(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text('Aquí iría un carrusel de ofertas...'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget auxiliar para los botones de acción, se mantiene igual de sencillo
class _BotonAccion extends StatelessWidget {
  final String titulo;
  final IconData icono;
  final VoidCallback onTap;

  const _BotonAccion({
    required this.titulo,
    required this.icono,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 8.0),
          child: Column(
            children: [
              Icon(icono, size: 40, color: Colors.indigo),
              const SizedBox(height: 8),
              Text(titulo, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}