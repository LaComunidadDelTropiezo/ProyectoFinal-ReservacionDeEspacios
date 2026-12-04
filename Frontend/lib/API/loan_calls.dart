import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/loan_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

// URL global
import 'package:proyectofinal_reservaciondeespacios/main.dart' show url;

class LoanCalls {
  final secureStorage = const FlutterSecureStorage();

  Future<List<Prestamo>> obtenerPrestamos() async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay una sesión iniciada');
    }
    final res = await http.get(
      Uri.parse('$url/api/prestamos/obtenerPrestamos'),
      headers: {
        'Authorization': 'Bearer $token'
      }
    );

    if(res.statusCode == 200){
      final data = jsonDecode(res.body);
      return (data as List).map((p) => Prestamo.fromJson(p)).toList();
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al obtener prestamos');
    }
  }

  Future<Prestamo> obtenerPrestamoPorId(int id) async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay una sesión iniciada');
    }
    final res = await http.get(
      Uri.parse('$url/api/prestamos/obtenerPrestamoId/$id'),
      headers: {
        'Authorization': 'Bearer $token'
      }
    );
    if(res.statusCode == 200){
      final data = jsonDecode(res.body);
      return Prestamo.fromJson(data);
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al obtener prestamo');
    }
  }

  Future<Prestamo> obtenerPrestamoPorCodigo(String codigo) async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay una sesión iniciada');
    }
    final res = await http.get(
      Uri.parse('$url/api/prestamos/obtenerPrestamoCodigo/${Uri.encodeComponent(codigo)}'),
      headers: {
        'Authorization': 'Bearer $token'
      }
    );
    if(res.statusCode == 200){
      final data = jsonDecode(res.body);
      return Prestamo.fromJson(data);
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al obtener prestamo');
    }
  }

  Future<List<Prestamo>> obtenerPrestamosUsuario() async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay una sesión iniciada');
    }
    final res = await http.get(
      Uri.parse('$url/api/prestamos/obtenerPrestamoUsuario'),
      headers: {
        'Authorization': 'Bearer $token'
      }
    );
    if(res.statusCode == 200){
      final data = jsonDecode(res.body);
      return (data as List).map((p) => Prestamo.fromJson(p)).toList();
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al obtener prestamos');
    }
  }

  Future<List<Prestamo>> obtenerHistorialPrestamos() async{
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay una sesión iniciada');
    }
    final res = await http.get(
      Uri.parse('$url/api/historial/obtenerHistorial'),
      headers: {
        'Authorization': 'Bearer $token'
      }
    );

    if(res.statusCode == 200){
      final data = jsonDecode(res.body);
      return (data as List).map((p) => Prestamo.fromJson(p)).toList();
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al obtener prestamos');
    }
  }

  Future<int> guardarPrestamo(Prestamo prestamo) async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay una sesión iniciada');
    }
    final res = await http.post(
      Uri.parse('$url/api/prestamos/guardarPrestamo'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      },
      body: jsonEncode(prestamo.toJson()),
    );
    if(res.statusCode == 201){
      final data = jsonDecode(res.body);
      return data['id_insertado'] as int;
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al registrar reservacion');
    }
  }

  Future<bool> actualizarPrestamo(Prestamo prestamo) async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay una sesión iniciada');
    }
    final res = await http.put(
      Uri.parse('$url/api/prestamos/actualizarPrestamo/${prestamo.idPrestamo}'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'codigo': prestamo.codigo,
        'estado': Prestamo.estadoToString(prestamo.estado).toLowerCase().trim(),
        'fechaInicio': prestamo.fechaInicio.toIso8601String().split('T').first,
        'fechaFin': prestamo.fechaFin.toIso8601String().split('T').first,
        'horarioInicio': prestamo.horarioInicio,
        'horarioFin': prestamo.horarioFin,
        'espacio_idEspacio': prestamo.espacioId,
        'Usuarios_idUsuarios': prestamo.usuarioId,
        'cantidad_personas': prestamo.participantes
      })
    );

    if(res.statusCode == 200){
      return true;
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al actualizar el prestamo');
    }
  }

  Future<bool> eliminarPrestamo(int id) async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay un token de sesion');
    }
    final res = await http.delete(
      Uri.parse('$url/api/prestamos/borrarPrestamo/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      }
    );

    if(res.statusCode == 200){
      return true;
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['mensaje'] ?? 'Error al borrar el prestamo');
    }
  }
}