import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:file_picker/file_picker.dart';
import 'package:proyectofinal_reservaciondeespacios/main.dart'
    show UsuarioController, url;
import 'package:proyectofinal_reservaciondeespacios/models/users_model.dart';

import '../API/user_calls.dart';
import '../API/loan_calls.dart';
import '../API/space_calls.dart';
import '../models/loan_model.dart';
import '../models/space_model.dart';

class UserPage extends StatefulWidget {
  final UsuarioController user;
  final UserCalls authService = UserCalls();

  UserPage({super.key, required this.user});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  bool _loading = false;
  String? _errorMessage;
  late Usuario? userData;
  String? imageURL;

  // Servicios y estado para las reservaciones.
  final LoanCalls loanCalls = LoanCalls();
  final SpaceCalls spaceCalls = SpaceCalls();

  List<Prestamo> prestamos = [];
  List<Espacio> espacios = [];
  bool cargandoPrestamos = false;
  bool cargandoEspacios = false;
  String? mensajeErrorPrestamos;
  String? mensajeErrorEspacios;

  @override
  void initState() {
    super.initState();
    _errorMessage = "";
    obtenerDatos();
    cargarPrestamos();
    cargarEspacios();
  }

  Future<void> obtenerDatos() async {
    setState(() {
      _loading = true;
    });

    try {
      userData = await widget.authService.obtenerDatosUsuario();
      if (userData?.imagen != null && userData!.imagen.isNotEmpty) {
        imageURL = "$url/images/${userData!.imagen}";
      } else {
        imageURL = null;
      }
      _errorMessage = null;
    } catch (e) {
      userData = null;
      _errorMessage = "No se pudo obtener los datos de usuario: $e";
    }

    if (mounted) {
      setState(() {
        _loading = false;
      });
    }
  }

  // Obtiene las reservaciones del usuario que inició sesión.
  Future<void> cargarPrestamos() async {
    if (mounted) {
      setState(() {
        cargandoPrestamos = true;
        mensajeErrorPrestamos = null;
      });
    }

    try {
      final resultado = await loanCalls.obtenerPrestamosUsuario();
      if (!mounted) return;

      setState(() {
        prestamos = resultado;
        cargandoPrestamos = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        mensajeErrorPrestamos = e.toString();
        cargandoPrestamos = false;
      });
    }
  }

  // Obtiene los espacios para mostrar el nombre del espacio reservado
  // y permitir seleccionar otro al modificar una reservación.
  Future<void> cargarEspacios() async {
    if (mounted) {
      setState(() {
        cargandoEspacios = true;
        mensajeErrorEspacios = null;
      });
    }

    try {
      final resultado = await spaceCalls.obtenerEspacios();
      if (!mounted) return;

      setState(() {
        espacios = resultado;
        cargandoEspacios = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        mensajeErrorEspacios = e.toString();
        cargandoEspacios = false;
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  void uploadNewImage() async {
    // Pick a single file.
    final PlatformFile? file = await FilePicker.pickFile(
      type: FileType.image,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    );

    if (file != null) {
      String nombre = await widget.authService.actualizarImagen(file);

      print("NOMBRE ES: $nombre");

      if (nombre != '') {
        print(nombre);
        if (!mounted || userData == null) return;
        setState(() {
          userData!.actualizarImagen(nombre);
          imageURL = "$url/images/${userData!.imagen}";
        });
        widget.user.output.add(userData!);
      } else {
        print("Error al subir imagen");
      }
    }
  }

  String _formatearFecha(DateTime fecha) {
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    return "$dia/$mes/${fecha.year}";
  }

  TimeOfDay _parsearHora(String hora) {
    final partes = hora.split(':');
    return TimeOfDay(
      hour: int.tryParse(partes[0]) ?? 0,
      minute: partes.length > 1 ? int.tryParse(partes[1]) ?? 0 : 0,
    );
  }

  String _formatearHora(TimeOfDay hora) {
    return "${hora.hour.toString().padLeft(2, '0')}:"
        "${hora.minute.toString().padLeft(2, '0')}:00";
  }

  DateTime _combinarFechaHora(DateTime fecha, String hora) {
    final parsed = _parsearHora(hora);
    return DateTime(
      fecha.year,
      fecha.month,
      fecha.day,
      parsed.hour,
      parsed.minute,
    );
  }

  String _nombreEspacio(int id) {
    final coincidencias = espacios.where((espacio) => espacio.id == id);
    if (coincidencias.isEmpty) return "Espacio #$id";
    return coincidencias.first.nombre;
  }

  Future<void> _modificarPrestamo(Prestamo prestamo) async {
    final participantesControlles = TextEditingController(text: prestamo.participantes.toString());

    DateTime fechaInicio = prestamo.fechaInicio;
    DateTime fechaFin = prestamo.fechaFin;
    TimeOfDay horaInicio = _parsearHora(prestamo.horarioInicio);
    TimeOfDay horaFin = _parsearHora(prestamo.horarioFin);
    EstadoPrestamo estado = prestamo.estado;
    int espacioId = prestamo.espacioId;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (contextDialog, actualizarDialog) {
            return AlertDialog(
              title: const Text("Modificar reservación"),
              content: SizedBox(
                width: 420,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<EstadoPrestamo>(
                        initialValue: estado,
                        decoration: const InputDecoration(
                          labelText: "Estado",
                          border: OutlineInputBorder(),
                        ),
                        items: EstadoPrestamo.values.map((valor) {
                          return DropdownMenuItem(
                            value: valor,
                            child: Text(Prestamo.estadoToString(valor)),
                          );
                        }).toList(),
                        onChanged: (valor) {
                          if (valor != null) {
                            actualizarDialog(() => estado = valor);
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      if (cargandoEspacios)
                        const CircularProgressIndicator()
                      else if (espacios.isEmpty)
                        Text(
                          mensajeErrorEspacios ??
                              "No hay espacios disponibles para seleccionar.",
                        )
                      else
                        DropdownButtonFormField<int>(
                          initialValue: espacios.any((e) => e.id == espacioId)
                              ? espacioId
                              : null,
                          decoration: const InputDecoration(
                            labelText: "Espacio",
                            border: OutlineInputBorder(),
                          ),
                          items: espacios.map((espacio) {
                            return DropdownMenuItem<int>(
                              value: espacio.id,
                              child: Text(espacio.nombre),
                            );
                          }).toList(),
                          onChanged: (valor) {
                            if (valor != null) {
                              actualizarDialog(() => espacioId = valor);
                            }
                          },
                        ),
                      const SizedBox(height: 12),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text("Fecha de inicio"),
                        subtitle: Text(_formatearFecha(fechaInicio)),
                        trailing: const Icon(Icons.calendar_month),
                        onTap: () async {
                          final seleccion = await showDatePicker(
                            context: contextDialog,
                            initialDate: fechaInicio,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (seleccion != null) {
                            actualizarDialog(() => fechaInicio = seleccion);
                          }
                        },
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text("Fecha de fin"),
                        subtitle: Text(_formatearFecha(fechaFin)),
                        trailing: const Icon(Icons.calendar_month),
                        onTap: () async {
                          final seleccion = await showDatePicker(
                            context: contextDialog,
                            initialDate: fechaFin,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (seleccion != null) {
                            actualizarDialog(() => fechaFin = seleccion);
                          }
                        },
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text("Hora de inicio"),
                        subtitle: Text(horaInicio.format(contextDialog)),
                        trailing: const Icon(Icons.access_time),
                        onTap: () async {
                          final seleccion = await showTimePicker(
                            context: contextDialog,
                            initialTime: horaInicio,
                          );
                          if (seleccion != null) {
                            actualizarDialog(() => horaInicio = seleccion);
                          }
                        },
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text("Hora de fin"),
                        subtitle: Text(horaFin.format(contextDialog)),
                        trailing: const Icon(Icons.access_time),
                        onTap: () async {
                          final seleccion = await showTimePicker(
                            context: contextDialog,
                            initialTime: horaFin,
                          );
                          if (seleccion != null) {
                            actualizarDialog(() => horaFin = seleccion);
                          }
                        },
                      ),
                      const SizedBox(height: 12,),
                      TextField(
                        controller: participantesControlles,
                        decoration: InputDecoration(
                          labelText: "Participantes: ${prestamo.participantes}",
                          border: OutlineInputBorder()
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly,
                        ], // Only numbers can be entered
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text("Cancelar"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final participantes = int.tryParse(participantesControlles.text.trim()) ?? -1;

                    if (participantes > espacios[espacioId].capacidad) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Participantes no puede ser mayor a capacidad")),
                      );
                      return;
                    }

                    if (participantes < 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Participantes no puede ser menor a cero")),
                      );
                      return;
                    }

                    final inicio = DateTime(
                      fechaInicio.year,
                      fechaInicio.month,
                      fechaInicio.day,
                      horaInicio.hour,
                      horaInicio.minute,
                    );
                    final fin = DateTime(
                      fechaFin.year,
                      fechaFin.month,
                      fechaFin.day,
                      horaFin.hour,
                      horaFin.minute,
                    );

                    if (!fin.isAfter(inicio)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "La fecha y hora de fin deben ser posteriores al inicio.",
                          ),
                        ),
                      );
                      return;
                    }

                    final actualizado = Prestamo(
                      idPrestamo: prestamo.idPrestamo,
                      codigo: prestamo.codigo,
                      estado: estado,
                      fechaInicio: fechaInicio,
                      fechaFin: fechaFin,
                      horarioInicio: _formatearHora(horaInicio),
                      horarioFin: _formatearHora(horaFin),
                      espacioId: espacioId,
                      usuarioId: prestamo.usuarioId,
                      participantes: participantes,
                    );

                    try {
                      // La actualización se realiza mediante el método
                      // existente en API/loan_calls.dart.
                      final actualizadoCorrectamente = await loanCalls
                          .actualizarPrestamo(actualizado);

                      if (!actualizadoCorrectamente) {
                        throw Exception(
                          "El servidor no confirmó la actualización.",
                        );
                      }

                      if (!mounted) return;
                      Navigator.pop(dialogContext);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Reservación modificada correctamente.",
                          ),
                        ),
                      );
                      await cargarPrestamos();
                    } catch (e) {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("No se pudo modificar: $e")),
                      );
                    }
                  },
                  child: const Text("Guardar cambios"),
                ),
              ],
            );
          },
        );
      },
    );

    participantesControlles.dispose();
  }

  Future<void> _eliminarPrestamo(Prestamo prestamo) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text("Cancelar reservación"),
        content: Text(
          "¿Seguro que deseas cancelar la reservación ${prestamo.codigo}?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text("Cancelar"),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    try {
      prestamo.setEstado("cancelado");
      // La eliminación se realiza mediante el método
      // existente en API/loan_calls.dart.
      final eliminadoCorrectamente = await loanCalls.actualizarPrestamo(prestamo);

      if (!eliminadoCorrectamente) {
        throw Exception("El servidor no confirmó la Cancelación.");
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Reservación cancelada correctamente.")),
      );
      await cargarPrestamos();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("No se pudo cancelar la reservación: $e")),
      );
    }
  }

  Widget _construirReservaciones() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "Mis reservaciones",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Spacer(),
            IconButton(
              tooltip: "Actualizar",
              onPressed: () {
                cargarPrestamos();
                cargarEspacios();
              },
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        if (cargandoPrestamos)
          const Center(child: CircularProgressIndicator())
        else if (mensajeErrorPrestamos != null)
          Text(
            "No se pudieron cargar las reservaciones: $mensajeErrorPrestamos",
            style: const TextStyle(color: Colors.red),
          )
        else if (prestamos.isEmpty)
          const Text("No tienes reservaciones registradas.")
        else
          ...prestamos.map((prestamo) {
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _nombreEspacio(prestamo.espacioId),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 5),
                    Text("Código: ${prestamo.codigo}"),
                    Text("Estado: ${Prestamo.estadoToString(prestamo.estado)}"),
                    Text(
                      "Fecha: ${_formatearFecha(prestamo.fechaInicio)} - "
                      "${_formatearFecha(prestamo.fechaFin)}",
                    ),
                    Text(
                      "Horario: ${prestamo.horarioInicio} - "
                      "${prestamo.horarioFin}",
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => _modificarPrestamo(prestamo),
                          icon: const Icon(Icons.edit),
                          label: const Text("Modificar"),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => _eliminarPrestamo(prestamo),
                          icon: const Icon(Icons.delete),
                          label: const Text("Eliminar"),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.0),
      alignment: Alignment(0, 0),
      child: Center(
        widthFactor: 1,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _errorMessage != null
            ? Text(_errorMessage!)
            : ConstrainedBox(
                constraints: BoxConstraints.expand(width: double.maxFinite),
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 5.0,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hola ${userData!.nombre} ${userData!.apellidos}",
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                      RichText(
                        textScaler: TextScaler.linear(1.5),
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Correo: ",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            TextSpan(text: userData!.email),
                          ],
                        ),
                      ),
                      SizedBox(height: 8),
                      imageURL != null
                          ? CircleAvatar(
                              backgroundImage: NetworkImage(imageURL!),
                              radius: 150,
                            )
                          : CircleAvatar(
                              backgroundColor: Theme.of(context).primaryColor,
                              radius: 150,
                              child: Text(
                                userData!.nombre.isNotEmpty
                                    ? userData!.nombre.substring(0, 1)
                                    : "?",
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.surface,
                                  fontSize: 150,
                                ),
                              ),
                            ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .primaryContainer,
                        ),
                        onPressed: uploadNewImage,
                        child: Text("Escoger imagen"),
                      ),
                      const SizedBox(height: 24),
                      _construirReservaciones(),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
