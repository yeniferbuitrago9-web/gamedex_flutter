import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🕹️ GameDex'),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ===== Banner principal (Container avanzado + Asset) =====
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
                image: const DecorationImage(
                  image: AssetImage('assets/images/banner_principal.webp'),
                  fit: BoxFit.cover,
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                '¡Compra, Vende e Intercambia tus Juegos!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(blurRadius: 10, color: Colors.black)],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // ===== Botones principales (Row + Expanded) =====
            Row(
              children: [
                Expanded(
                  child: _BotonAccion(
                    titulo: 'Ver Catálogo',
                    icono: Icons.list,
                    onTap: () {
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
                      Navigator.pushNamed(context, '/agregar');
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ===== Título sección =====
            const Text(
              '🎮 Ofertas de la Semana',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // ===== Caja informativa (SIN Flexible, SIN errores) =====
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Text(
                'Aquí se mostrarán los juegos en promoción de la semana.',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== Widget auxiliar para botones =====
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
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(4),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
          child: Column(
            children: [
              Icon(icono, size: 40, color: Colors.indigo),
              const SizedBox(height: 8),
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
