import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/widgets/map_widget.dart';
import '../API/space_calls.dart';
import '../models/space_model.dart';

class PantallaListaRegistros extends StatefulWidget {
  const PantallaListaRegistros({super.key});

  @override
  State<PantallaListaRegistros> createState() => _PantallaListaRegistrosState();
}

class _PantallaListaRegistrosState extends State<PantallaListaRegistros> {
  final SpaceCalls spaceCalls = SpaceCalls();
  final TextEditingController buscador = TextEditingController();

  List<Espacio> espacios = [];
  String filtroTipo = 'Todos';
  bool cargando = true;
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

  List<Espacio> get espaciosFiltrados {
    List<Espacio> resultado = espacios;

    if (filtroTipo != 'Todos') {
      resultado = resultado
          .where((espacio) => espacio.tipo == filtroTipo)
          .toList();
    }

    final texto = buscador.text.trim().toLowerCase();

    if (texto.isNotEmpty) {
      resultado = resultado.where((espacio) {
        return espacio.nombre.toLowerCase().contains(texto) ||
            espacio.tipo.toLowerCase().contains(texto) ||
            espacio.id.toString().contains(texto);
      }).toList();
    }

    return resultado;
  }

  List<String> get tiposDisponibles {
    final tipos = espacios.map((espacio) => espacio.tipo).toSet().toList();
    tipos.sort();
    return ['Todos', ...tipos];
  }

  @override
  void dispose() {
    buscador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final listaFiltrada = espaciosFiltrados;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                      'Lista de ubicaciones',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Consulta  los espacios registrados y sus características.',
              ),
              const SizedBox(height: 18),
              TextField(
                controller: buscador,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Buscar por nombre, tipo o ID',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: buscador.text.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            buscador.clear();
                            setState(() {});
                          },
                        ),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: tiposDisponibles.contains(filtroTipo)
                    ? filtroTipo
                    : 'Todos',
                decoration: const InputDecoration(
                  labelText: 'Filtrar por tipo',
                  border: OutlineInputBorder(),
                ),
                items: tiposDisponibles.map((tipo) {
                  return DropdownMenuItem<String>(
                    value: tipo,
                    child: Text(tipo),
                  );
                }).toList(),
                onChanged: (valor) {
                  setState(() {
                    filtroTipo = valor ?? 'Todos';
                  });
                },
              ),
              const SizedBox(height: 12),
              Text(
                'Registros encontrados: ${cargando ? '...' : listaFiltrada.length}',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: cargando
              ? const Center(child: CircularProgressIndicator())
              : mensajeError != null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.error_outline, size: 48),
                            const SizedBox(height: 12),
                            const Text(
                              'No se pudieron cargar las ubicaciones.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Text(mensajeError!, textAlign: TextAlign.center),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(255, 32, 70, 241),
                                foregroundColor: const Color.fromARGB(255, 57, 196, 231),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 12,
                                ),
                              ), 
                              onPressed: cargarEspacios,
                              child: const Text('Reintentar'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : listaFiltrada.isEmpty
                      ? const Center(
                          child: Padding(
                            padding: EdgeInsets.all(24),
                            child: Text(
                              'No hay ubicaciones para mostrar.',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                          itemCount: listaFiltrada.length,
                          itemBuilder: (context, index) {
                            final espacio = listaFiltrada[index];

                            return Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: Padding(
                                padding: EdgeInsetsGeometry.all(20),
                                child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(child:
                                    ListTile(
                                      contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 10,
                                      ),
                                      leading: CircleAvatar(
                                        child: Icon(
                                          espacio.tipo.toLowerCase().contains('sal')
                                              ? Icons.meeting_room_outlined
                                              : Icons.location_on_outlined,
                                        ),
                                      ),
                                      title: Text(
                                        espacio.nombre,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      subtitle: Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text('Tipo: ${espacio.tipo}'),
                                            Text('Capacidad: ${espacio.capacidad} personas'),
                                            Text('ID: ${espacio.id}'),
                                          ],
                                        ),
                                      ),
                                      isThreeLine: true,
                                    ),
                                  ),
                                  Expanded(
                                    child: ConstrainedBox(constraints: BoxConstraints(maxHeight: 200), child: MapScreen(latitud: espacio.longitud, longitud: espacio.latitud),),
                                  )
                                ],
                              ),
                              )
                            );
                          },
                        ),
        ),
      ],
    );
  }
}