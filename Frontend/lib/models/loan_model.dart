enum EstadoPrestamo { pendiente, enAtencion, finalizado, cancelado }

class Prestamo {
  final int idPrestamo;
  final String codigo;
  EstadoPrestamo estado;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final String horarioInicio;
  final String horarioFin;
  final int espacioId;
  final int usuarioId;
  
  //final Espacio sede;
  //final String nombre;
  final int participantes;

  Prestamo({
    required this.idPrestamo,
    required this.codigo,
    //required this.nombre,
    //required this.sede,
    this.estado = EstadoPrestamo.pendiente,
    required this.fechaInicio,
    required this.fechaFin,
    required this.horarioInicio,
    required this.horarioFin,
    required this.espacioId,
    required this.usuarioId,
    required this.participantes,
  });

  static String estadoToString(EstadoPrestamo estado){
    switch(estado){
      case EstadoPrestamo.pendiente:
        return 'Pendiente';
      case EstadoPrestamo.enAtencion:
        return 'En atención';
      case EstadoPrestamo.finalizado:
        return 'Finalizado';
      case EstadoPrestamo.cancelado:
        return 'Cancelado';
    }
  }

  static EstadoPrestamo estadoFromString(String estado){
    switch(estado.toLowerCase()){
      case 'pendiente':
        return EstadoPrestamo.pendiente;
      case 'en atención':
        return EstadoPrestamo.enAtencion;
      case 'finalizado':
        return EstadoPrestamo.finalizado;
      case 'cancelado':
        return EstadoPrestamo.cancelado;
      default:
        throw FormatException('Estado incorrecto');
    }
  }

  void setEstado(String est){
    switch(est.toLowerCase()){
      case 'pendiente':
        estado = EstadoPrestamo.pendiente;
      case 'en atención':
        estado = EstadoPrestamo.enAtencion;
      case 'finalizado':
        estado = EstadoPrestamo.finalizado;
      case 'cancelado':
       estado = EstadoPrestamo.cancelado;
      default:
        estado = EstadoPrestamo.pendiente;
    }
  }

  // De Prestamo a Mapa
  Map<String, dynamic> toJson() => {
    'idPrestamo': idPrestamo,
    'codigo': codigo,
    'estado': estadoToString(estado),
    'fechaInicio': fechaInicio.toIso8601String().split('T').first,
    'fechaFin': fechaFin.toIso8601String().split('T').first,
    'horarioInicio': horarioInicio,
    'horarioFin': horarioFin,
    'cantidad_personas': participantes,
    'espacio_idEspacio': espacioId,
    'Usuarios_idUsuarios': usuarioId
  };

  // De Mapa a Prestamo
  factory Prestamo.fromJson(Map<String, dynamic> data) {
    // Buscar y conseguir sede
    //int sedeID = data['idEspacio'] as int;

    // Conseguir sede
    //Espacio sede;

    print(data);

    return Prestamo(
      idPrestamo: int.tryParse(data['idPrestamo'].toString()) ?? 0,
      codigo: data['codigo']?.toString() ?? '',
      estado: estadoFromString(data['estado'] as String),
      //nombre: data['nombre'] as String,
      //sede: sede,
      fechaInicio: DateTime.parse(data['fechaInicio'].toString()),
      fechaFin: DateTime.parse(data['fechaFin'].toString()),
      horarioInicio: data['horarioInicio']?.toString() ?? '',
      horarioFin: data['horarioFin']?.toString() ?? '',
      espacioId: int.tryParse(data['Espacio_idEspacio'].toString()) ?? 0,
      usuarioId: int.tryParse(data['Usuarios_idUsuarios'].toString()) ?? 0,
      participantes: int.tryParse(data['participantes'].toString()) ?? 0,
    );
  }
}
