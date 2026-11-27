/*

  DATOS DE USUARIO: Información que cualquier usuario va a tener, como se va a
  obtener la información también por parte de un JSON se ocupan las funciones
  necesarias cifrar y descifrar la información

*/

class Usuario {
  final String id; // Más que un número puede ser tal cual el tag de usuario imo
  final String nombre;
  final String apellidos;
  final String email;
  final String imagen;
  final String rol;

  Usuario({
    required this.id,
    required this.nombre,
    required this.apellidos,
    required this.email,
    required this.imagen,
    required this.rol,
  });

  // De Usuario a Mapa
  Map<String, dynamic> toJson() => {
    'id': id,
    'nombre': nombre,
    'imagen': imagen,
    'rol': rol,
  };

  // De Mapa a Usuario
  factory Usuario.fromJson(Map<String, dynamic> data) {
    return Usuario(
      id: data['id'] as String,
      nombre: data['nombre'] as String,
      apellidos: data['apellidos'] as String,
      email: data['email'] as String,
      imagen: data['imagen'] as String,
      rol: data['rol'] as String
    );
  }
}
