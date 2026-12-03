class Espacio {
  final int idEspacio;
  final String codigo;
  final String nombre;
  final String tipo;
  final int capacidad;

  Espacio({
    required this.idEspacio,
    required this.codigo,
    required this.nombre,
    required this.tipo,
    required this.capacidad
  });

  // De Espacio a Mapa
  Map<String, dynamic> toJson() => {
    'idEspacio': idEspacio,
    'codigo': codigo,
    'nombre': nombre,
    'tipo': tipo,
    'capacidad': capacidad
  };

  // De Mapa a Espacio
  factory Espacio.fromJson(Map<String, dynamic> data) {
    return Espacio(
<<<<<<< HEAD
      id: int.parse(data['id'].toString()),
      nombre: data['nombre']?.toString() ?? '',
      tipo: data['tipo']?.toString() ?? '',
      capacidad: int.parse(data['capacidad'].toString())
=======
      idEspacio: data['idEspacio'] as int,
      codigo: data['codigo'] as String,
      nombre: data['nombre'] as String,
      tipo: data['tipo'] as String,
      capacidad: data['capacidad'] as int
>>>>>>> 2aecf9edcd8a1cca54711ab769ca563583907147
    );
  }
}