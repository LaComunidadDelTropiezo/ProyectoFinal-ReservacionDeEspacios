/*

  DATOS DE USUARIO: Información que cualquier usuario va a tener, como se va a
  obtener la información también por parte de un JSON se ocupan las funciones
  necesarias cifrar y descifrar la información

*/

class Usuario {
  final int id;
  final String nombre;
  final String apellidos;
  final String email;
  late String imagen;
  final String rol;

  Usuario({
    required this.id,
    required this.nombre,
    required this.apellidos,
    required this.email,
    required this.imagen,
    required this.rol,
  });

  Set<String> actualizarImagen(String nombre) => {
    imagen = nombre
  };

  // De Usuario a Mapa
  Map<String, dynamic> toJson() => {
    'nombre': nombre,
    'imagenPerfil': imagen,
    'rol': rol,
  };

  // De Mapa a Usuario
  factory Usuario.fromJson(Map<String, dynamic> data) {
    // print("Transformar a JSON $data");
    return Usuario(
      id: int.tryParse(data['id'].toString()) ?? 0,
      nombre: data['nombre']?.toString() ?? '',
      apellidos: data['apellidos']?.toString() ?? '',
      email: data['email']?.toString() ?? '',
      imagen: (data['imagenPerfil'] ?? data['imagen'])?.toString() ?? '',
      rol: data['rol']?.toString() ?? ''
    );
  }

  @override
  String toString() {
    return "$nombre, $apellidos, $email";
  }
}
