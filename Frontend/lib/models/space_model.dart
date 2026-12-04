class Espacio {
  final int id;
  final String codigo;
  final String nombre;
  final String tipo;
  final int capacidad;
  final double longitud;
  final double latitud;

  Espacio({
    required this.id,
    required this.codigo,
    required this.nombre,
    required this.tipo,
    required this.capacidad,
    required this.longitud,
    required this.latitud
  });

  // De Espacio a Mapa
  Map<String, dynamic> toJson() => {
    'idEspacio': id,
    'codigo': codigo,
    'nombre': nombre,
    'tipo': tipo,
    'capacidad': capacidad,
    'longitud': longitud,
    'latitud': latitud
  };

  // De Mapa a Espacio
  factory Espacio.fromJson(Map<String, dynamic> data) {
    return Espacio(
      id: int.tryParse(data['idEspacio'].toString()) ?? 0,
      codigo: data['codigo']?.toString() ?? '',
      nombre: data['nombre']?.toString() ?? '',
      tipo: data['tipo']?.toString() ?? '',
      capacidad: int.tryParse(data['capacidad'].toString()) ?? 0,
      longitud: double.tryParse(data['longitud'].toString()) ?? 0,
      latitud: double.tryParse(data['latitud'].toString()) ?? 0,
    );
  }
}