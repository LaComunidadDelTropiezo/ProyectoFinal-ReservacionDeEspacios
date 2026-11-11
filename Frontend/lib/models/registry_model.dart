enum EstadoRegistro { pendiente, enAtencion, finalizado, cancelado }

class Registro {
  final String id;
  final String sede;
  final int participantes;
  EstadoRegistro estado;

  Registro({
    required this.id,
    required this.sede,
    required this.participantes,
    this.estado = EstadoRegistro.pendiente
  });
}
