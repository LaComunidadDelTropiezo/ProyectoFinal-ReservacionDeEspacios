import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:proyectofinal_reservaciondeespacios/main.dart' show url;
import '../models/space_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SpaceCalls {
  final secureStorage = const FlutterSecureStorage();
  List<Espacio> espacios = [];

  // Llamada para obtener lista de todos los espacios
  Future<List<Espacio>> obtenerEspacios() async {
    final res = await http.get(Uri.parse('$url/api/espacios/getEspacios'));

    if(res.statusCode == 200){
      final data = jsonDecode(res.body);
      espacios = (data as List).map((e) => Espacio.fromJson(e)).toList();
      return espacios;
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al obtener espacios');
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

  Future<Espacio> obtenerEspacioPorId(int id) async {
    final res = await http.get(Uri.parse('$url/api/espacios/getEspacioById/$id'));
    if(res.statusCode == 200){
      final data = jsonDecode(res.body);
      return Espacio.fromJson(data);
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al obtener espacio');
    }
  }

  Future<Espacio> obtenerEspacioPorCodigo(String codigo) async {
    final res = await http.get(Uri.parse('$url/api/espacios/getEspacioByCodigo/${Uri.encodeComponent(codigo)}'));
    if(res.statusCode == 200){
      final data = jsonDecode(res.body);
      return Espacio.fromJson(data);
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al obtener espacio');
    }
  }

  Future<Espacio> obtenerEspacioPorNombre(String nombre) async {
    final res = await http.get(Uri.parse('$url/api/espacios/getEspacioByName/${Uri.encodeComponent(nombre)}'));
    if(res.statusCode == 200){
      final data = jsonDecode(res.body);
      return Espacio.fromJson(data);
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al obtener espacio');
    }
  }

  Future<List<Espacio>> obtenerEspacioPorTipo(String tipo) async {
    final res = await http.get(Uri.parse('$url/api/espacios/getEspaciosByTipo/${Uri.encodeComponent(tipo)}'));
    if(res.statusCode == 200){
      final data = jsonDecode(res.body);
      return (data as List).map((e) => Espacio.fromJson(e)).toList();
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al obtener espacio');
    }
  }

  Future<bool> actualizarEspacio(int id, String codigo, String nombre, String tipo, int capacidad) async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay una sesión iniciada');
    }
    final res = await http.put(
      Uri.parse('$url/api/espacios/actualizarEspacio/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'codigo': codigo,
        'nombre': nombre,
        'tipo': tipo,
        'capacidad': capacidad
      })
    );

    if(res.statusCode == 200){
      return true;
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al actualizar el espacio');
    }
  }

  Future<bool> eliminarEspacio(int id) async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay una sesión iniciada');
    }
    final res = await http.delete(
      Uri.parse('$url/api/espacios/borrarEspacio/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      }
    );

    if(res.statusCode == 200){
      return true;
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al borrar el espacio');
    }
  }
}