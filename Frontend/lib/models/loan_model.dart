import 'space_model.dart';

enum EstadoPrestamo { pendiente, enAtencion, finalizado, cancelado }

class Prestamo {
  final String id;
  final String nombre;
  final Espacio sede;
  final DateTime fechaInicio;
  final DateTime fechaFinal;
  final int participantes;
  EstadoPrestamo estado;

  Prestamo({
    required this.id,
    required this.nombre,
    required this.sede,
    required this.fechaInicio,
    required this.fechaFinal,
    required this.participantes,
    this.estado = EstadoPrestamo.pendiente,
  });

  // De Prestamo a Mapa
  Map<String, dynamic> toJson() => {
    'id': id,
    'nombre': nombre,
    'idEspacio': sede.id,
    'fechaInicio': fechaInicio,
    'fechaFinal': fechaFinal,
    'participantes': participantes,
    'estado': estado
  };

  // De Mapa a Prestamo
  factory Prestamo.fromJson(Map<String, dynamic> data) {
    // Buscar y conseguir sede
    int sedeID = data['idEspacio'] as int;

    // Conseguir sede
    Espacio sede;

    return Prestamo(
      id: data['id'] as String,
      nombre: data['nombre'] as String,
      sede: sede,
      fechaInicio: data['fechaInicio'] as DateTime,
      fechaFinal: data['fechaFinal'] as DateTime,
      participantes: data['participantes'] as int,
      estado: data['estado'] as EstadoPrestamo
    );
  }
}
