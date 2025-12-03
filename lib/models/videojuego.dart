
class Videojuego {
  final String id;
  final String nombre;
  final String consola;
  final double precio;
  final String imagenUrl; // Ruta al asset de la imagen
  final String descripcion;

  Videojuego({
    required this.id,
    required this.nombre,
    required this.consola,
    required this.precio,
    required this.imagenUrl,
    required this.descripcion,
  });
}