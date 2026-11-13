enum EstadoRegistro { pendiente, enAtencion, finalizado, cancelado }

class Registro {
  final String id;
  final String nombre;
  final String sede;
  final int participantes;
  EstadoRegistro estado;

  Registro({
    required this.id,
    required this.nombre,
    required this.sede,
    required this.participantes,
    this.estado = EstadoRegistro.pendiente,
  });

  // De Registro a Mapa
  Map<String, dynamic> toJson() => {
    'id': id,
    'nombre': nombre,
    'sede': sede,
    'participantes': participantes,
    'estado': estado
  };

  // De Mapa a Registro
  factory Registro.fromJson(Map<String, dynamic> data) {
    return Registro(
      id: data['id'] as String,
      nombre: data['nombre'] as String,
      sede: data['sede'] as String,
      participantes: data['participantes'] as int,
      estado: data['estado'] as EstadoRegistro
    );
  }
}
