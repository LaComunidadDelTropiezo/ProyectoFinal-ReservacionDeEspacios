class Espacio {
  final int id;
  final String nombre;
  final String tipo;
  final int capacidad;

  Espacio({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.capacidad
  });

  // De Espacio a Mapa
  Map<String, dynamic> toJson() => {
    'id': id,
    'nombre': nombre,
    'tipo': tipo,
    'capacidad': capacidad
  };

  // De Mapa a Espacio
  factory Espacio.fromJson(Map<String, dynamic> data) {
    return Espacio(
      id: int.parse(data['id'].toString()),
      nombre: data['nombre']?.toString() ?? '',
      tipo: data['tipo']?.toString() ?? '',
      capacidad: int.parse(data['capacidad'].toString())
    );
  }
}