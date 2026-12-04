import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/models/loan_model.dart';
import 'package:proyectofinal_reservaciondeespacios/models/space_model.dart';
import 'package:proyectofinal_reservaciondeespacios/models/users_model.dart';

import 'map_widget.dart';

class PrestamoHistorial extends StatelessWidget {
  final Prestamo prestamo;
  final Espacio sede;
  final Usuario user;

  const PrestamoHistorial({
    super.key,
    required this.prestamo,
    required this.user,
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
            color: colorEstado(prestamo.estado, context),
            child: Text(
              'Estado: ${Prestamo.estadoToString(prestamo.estado)}',
              style: TextStyle(color: Color(0xFFFFFFFF)),
            ),
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            title: Text(
              'ID: ${prestamo.idPrestamo} - ${prestamo.codigo}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${prestamo.usuarioId}  ·  ${user.nombre} ${user.apellidos}  ·  ${user.email}'),
                      const SizedBox(height: 6),
                      Text('${sede.id}  ·  ${sede.nombre}  ·  ${sede.tipo}'),
                      RichText(text: TextSpan(
                        children: [
                          TextSpan(text: 'Capacidad: ', style: TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: '${prestamo.participantes}/${sede.capacidad}')
                        ]
                      )),
                      const SizedBox(height: 6),
                      RichText(text: TextSpan(
                        children: [
                          TextSpan(text: 'Fecha: ', style: TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: '${prestamo.fechaInicio}  ·  ${prestamo.fechaFin}')
                        ]
                      )),
                      const SizedBox(height: 6),
                      RichText(text: TextSpan(
                        children: [
                          TextSpan(text: 'Horario: ', style: TextStyle(fontWeight: FontWeight.bold)),
                          TextSpan(text: '${prestamo.horarioInicio}  ·  ${prestamo.horarioFin}')
                        ]
                      )),
                    ],
                  )),
                  Expanded(child: ConstrainedBox(constraints: BoxConstraints(maxHeight: 200), child: MapScreen(latitud: sede.longitud, longitud: sede.latitud),))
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
