import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/API/user_calls.dart';

import '../API/loan_calls.dart';
import '../API/space_calls.dart';
import '../models/loan_model.dart';
import '../models/space_model.dart';

class PantallaNueva extends StatefulWidget {
  const PantallaNueva({super.key});

  @override
  State<PantallaNueva> createState() => _PantallaNuevaState();
}

class _PantallaNuevaState extends State<PantallaNueva> {
  final GlobalKey<FormState> llave = GlobalKey<FormState>();
  final UserCalls userCalls = UserCalls();
  final SpaceCalls spaceCalls = SpaceCalls();
  final LoanCalls loanCalls = LoanCalls();

  List<Espacio> espacios = [];
  Espacio? espacioSeleccionado;

  final participantesControlles = TextEditingController();
  DateTime? fechaInicio;
  DateTime? fechaFin;
  TimeOfDay? horaInicio;
  TimeOfDay? horaFin;

  bool cargando = true;
  bool guardando = false;
  String? mensajeError;

  @override
  void initState() {
    super.initState();
    cargarEspacios();
  }

  Future<void> cargarEspacios() async {
    setState(() {
      cargando = true;
      mensajeError = null;
    });

    try {
      final resultado = await spaceCalls.obtenerEspacios();
      if (!mounted) return;

      setState(() {
        espacios = resultado;
        cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        mensajeError = e.toString();
        cargando = false;
      });
    }
  }

  String fechaTexto(DateTime? fecha) {
    if (fecha == null) return '';
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    return '$dia/$mes/${fecha.year}';
  }

  String horaTexto(TimeOfDay? hora) {
    if (hora == null) return '';
    final h = hora.hour.toString().padLeft(2, '0');
    final m = hora.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  Future<void> seleccionarFecha(bool esInicio) async {
    final hoy = DateTime.now();
    final inicial = esInicio
        ? (fechaInicio ?? hoy)
        : (fechaFin ?? fechaInicio ?? hoy);

    final fecha = await showDatePicker(
      context: context,
      initialDate: inicial,
      firstDate: DateTime(hoy.year, hoy.month, hoy.day),
      lastDate: DateTime(hoy.year + 2),
      helpText: esInicio
          ? 'selecciona la fecha inicial'
          : 'Selecciona la fecha final',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
    );

    if (fecha == null || !mounted) return;

    setState(() {
      if (esInicio) {
        fechaInicio = fecha;
        if (fechaFin != null && fechaFin!.isBefore(fecha)) {
          fechaFin = fecha;
        }
      } else {
        fechaFin = fecha;
      }
    });
  }

  Future<void> seleccionarHora(bool esInicio) async {
    final hora = await showTimePicker(
      context: context,
      initialTime: esInicio
          ? (horaInicio ?? const TimeOfDay(hour: 9, minute: 0))
          : (horaFin ?? const TimeOfDay(hour: 10, minute: 0)),
      helpText: esInicio
          ? 'selecciona la hora de inicio'
          : 'Selecciona la hora de termino',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
    );

    if (hora == null || !mounted) return;

    setState(() {
      if (esInicio) {
        horaInicio = hora;
      } else {
        horaFin = hora;
      }
    });
  }

  int minutos(TimeOfDay hora) => hora.hour * 60 + hora.minute;

  String? validarFechasYHorario() {
    if (fechaInicio == null || fechaFin == null) {
      return 'Selecciona la fecha de inicio y la fecha de termino';
    }

    if (fechaFin!.isBefore(fechaInicio!)) {
      return 'La fecha de termino no puede ser anterior a la fecha de inicio';
    }

    if (horaInicio == null || horaFin == null) {
      return 'Selecciona el horario de inicio y de termino';
    }

    if (fechaInicio!.year == fechaFin!.year &&
        fechaInicio!.month == fechaFin!.month &&
        fechaInicio!.day == fechaFin!.day &&
        minutos(horaFin!) <= minutos(horaInicio!)) {
      return 'La hora de termino debe de ser posterior a la hora de inicio';
    }

    return null;
  }

  Future<void> guardarSolicitud() async {
    if (guardando) return;

    if (!(llave.currentState?.validate() ?? false)) return;

    final errorFechas = validarFechasYHorario();
    if (errorFechas != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(errorFechas)));
      return;
    }

    if (espacioSeleccionado == null) return;

    final participantes =
        int.tryParse(participantesControlles.text.trim()) ?? -1;

    if (participantes > espacioSeleccionado!.capacidad) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Participantes no puede ser mayor a capacidad"),
        ),
      );
      return;
    }

    if (participantes < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Participantes no puede ser menor a cero"),
        ),
      );
      return;
    }

    setState(() => guardando = true);

    try {
      final ahora = DateTime.now();
      final prestamo = Prestamo(
        idPrestamo: 0,
        codigo: 'PRE-${ahora.microsecondsSinceEpoch.toString().substring(0,5)}${espacioSeleccionado!.id}',
        estado: EstadoPrestamo.pendiente,
        fechaInicio: fechaInicio!,
        fechaFin: fechaFin!,
        horarioInicio: horaTexto(horaInicio),
        horarioFin: horaTexto(horaFin),
        espacioId: espacioSeleccionado!.id,
        usuarioId: 0,
        participantes: participantes,
      );

      await loanCalls.guardarPrestamo(prestamo);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('La solicitud de prestamo se registro correctamente'),
        ),
      );

      llave.currentState?.reset();
      setState(() {
        espacioSeleccionado = null;
        fechaInicio = null;
        fechaFin = null;
        horaInicio = null;
        horaFin = null;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo registrar la solicitud: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => guardando = false);
      }
    }
  }

  Widget campoFecha(
    String etiqueta,
    DateTime? fecha,
    VoidCallback alPresionar,
  ) {
    return InkWell(
      onTap: alPresionar,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: etiqueta,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.calendar_month),
        ),
        child: Text(
          fecha == null ? 'Seleccionar fecha' : fechaTexto(fecha),
          style: TextStyle(
            color: fecha == null ? Colors.black54 : Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget campoHora(String etiqueta, TimeOfDay? hora, VoidCallback alPresionar) {
    return InkWell(
      onTap: alPresionar,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: etiqueta,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.access_time),
        ),
        child: Text(
          hora == null ? 'Seleccionar hora' : horaTexto(hora),
          style: TextStyle(
            color: hora == null ? Colors.black54 : Colors.black87,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: Form(
          key: llave,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Row(
                children: [
                  IconButton(
                    tooltip: 'Volver a la pantalla principal',
                    onPressed: () {
                      Navigator.of(context).maybePop();
                    },
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Solicitar préstamo de un espacio',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Completa los datos para solicitar el uso de un aula o espacio.',
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 24),
              if (cargando)
                const Center(child: CircularProgressIndicator())
              else if (mensajeError != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'No se pudieron cargar los espacios: $mensajeError',
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: cargarEspacios,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Volver a intentar'),
                    ),
                  ],
                )
              else
                DropdownButtonFormField<Espacio>(
                  initialValue: espacioSeleccionado,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Espacio solicitado',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.meeting_room_outlined),
                  ),
                  hint: const Text('Selecciona un espacio'),
                  items: espacios.map((espacio) {
                    return DropdownMenuItem<Espacio>(
                      value: espacio,
                      child: Text(
                        '${espacio.nombre} · ${espacio.tipo} · ${espacio.capacidad} personas',
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  validator: (valor) => valor == null
                      ? 'Selecciona el espacio que deseas solicitar.'
                      : null,
                  onChanged: guardando
                      ? null
                      : (valor) => setState(() => espacioSeleccionado = valor),
                ),
              const SizedBox(height: 20),
              const Text(
                'Periodo de préstamo',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              campoFecha(
                'Fecha de inicio',
                fechaInicio,
                () => seleccionarFecha(true),
              ),
              const SizedBox(height: 14),
              campoFecha(
                'Fecha de término',
                fechaFin,
                () => seleccionarFecha(false),
              ),
              const SizedBox(height: 20),
              const Text(
                'Horario solicitado',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: campoHora(
                      'Hora de inicio',
                      horaInicio,
                      () => seleccionarHora(true),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: campoHora(
                      'Hora de término',
                      horaFin,
                      () => seleccionarHora(false),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: participantesControlles,
                decoration: InputDecoration(
                  labelText: "Participantes:",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ], // Only numbers can be entered
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed:
                      cargando ||
                          mensajeError != null ||
                          guardando ||
                          espacios.isEmpty ||
                          participantesControlles.text == ''
                      ? null
                      : guardarSolicitud,
                  icon: guardando
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                  label: Text(
                    guardando ? 'Enviando solicitud...' : 'Enviar solicitud',
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    backgroundColor: const Color.fromARGB(255, 32, 70, 241),
                    foregroundColor: const Color.fromARGB(255, 57, 196, 231),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
