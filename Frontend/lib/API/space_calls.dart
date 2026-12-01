import 'package:http/http.dart' as http;
import '../models/space_model.dart';

String _url = 'https://your-site.com/endpoint';

class SpaceCalls {
  List<Espacio> espacios = [];

  // Llamada para obtener lista de todos los espacios
  Future<void> obtenerEspacios() async {
    final res = await http.get(
      Uri.parse('$_url/dirección de get espacios'),
      headers: {
        "Authorization": "Bearer ${user.jwt}"
      }
    );

    if(res.statusCode == 200){
      // acciones para asignar la información a espacios
    }
  }

  // Buscar un espacio específico
  List<Espacio> buscar(String texto, String filtroEstado, String filtroPrioridad) {
    List<Espacio> encontrados = espacios;

    // Búsqueda por nombre y descripción
    if(texto.isNotEmpty){
      String textoBusqueda = texto.trim().toLowerCase();
      encontrados = encontrados.where((x) => x.nombre.toLowerCase().contains(textoBusqueda)).toList();
    }

    return encontrados;
  }
}