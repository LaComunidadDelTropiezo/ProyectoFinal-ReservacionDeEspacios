import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/models/loan_model.dart';
import 'package:proyectofinal_reservaciondeespacios/models/space_model.dart';
import 'package:proyectofinal_reservaciondeespacios/models/users_model.dart';

class PrestamoHistorial extends StatelessWidget {
  final int idPrestamo;
  final String codigo;
  final EstadoPrestamo estado;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final String horarioInicio;
  final String horarioFin;
  final Espacio sede;
  final int usuarioId;
  final Usuario user;
  final int participantes;

  const PrestamoHistorial({
    super.key,
    required this.idPrestamo,
    required this.codigo,
    required this.estado,
    required this.fechaInicio,
    required this.fechaFin,
    required this.horarioInicio,
    required this.horarioFin,
    required this.usuarioId,
    required this.user,
    required this.participantes,
    required this.sede,
  });

  Color colorEstado(EstadoPrestamo estado, BuildContext context) {
    switch(estado){
      case EstadoPrestamo.finalizado:
        return Theme.of(context).primaryColor;
      case EstadoPrestamo.cancelado:
        return Theme.of(context).colorScheme.secondary;
      default:
        return Color(0x00000000);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            width: double.infinity,
            color: colorEstado(estado, context),
            child: Text(
              'Estado: ${Prestamo.estadoToString(estado)}',
              style: TextStyle(color: Color(0xFFFFFFFF)),
            ),
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            title: Text(
              'ID: $idPrestamo - $codigo',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('$usuarioId  ·  ${user.nombre} ${user.apellidos}  ·  ${user.email}'),
                      const SizedBox(height: 6),
                      Text('${sede.id}  ·  ${sede.nombre}  ·  ${sede.tipo}'),
                      RichText(text: TextSpan(
                        children: [
                          TextSpan(text: 'Capacidad: ', style: TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: '$participantes/${sede.capacidad}')
                        ]
                      )),
                      const SizedBox(height: 6),
                      RichText(text: TextSpan(
                        children: [
                          TextSpan(text: 'Fecha: ', style: TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: '$fechaInicio  ·  $fechaFin')
                        ]
                      )),
                      const SizedBox(height: 6),
                      RichText(text: TextSpan(
                        children: [
                          TextSpan(text: 'Horario: ', style: TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: '$horarioInicio  ·  $horarioFin')
                        ]
                      )),
                    ],
                  )),
                  // Expanded(child: ConstrainedBox(constraints: BoxConstraints(maxHeight: 200), child: MapScreen(latitud: sede.longitud, longitud: sede.latitud),))
                ],
              )
            ),
            trailing: const Icon(Icons.chevron_right)
          ),
        ],
      ),
    );
  }
}
