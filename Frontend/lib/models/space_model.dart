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
      id: data['idEspacio'] as int,
      codigo: data['codigo'] as String,
      nombre: data['nombre'] as String,
      tipo: data['tipo'] as String,
      capacidad: data['capacidad'] as int,
      longitud: double.parse(data['longitud'].toString()),
      latitud: double.parse(data['latitud'].toString()),
    );
  }
}