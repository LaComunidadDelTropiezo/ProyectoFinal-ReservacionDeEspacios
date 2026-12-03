import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:proyectofinal_reservaciondeespacios/models/users_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Secure Storage está para guardar el JWT específicamente
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthException implements Exception{
  final String mensaje;
  const AuthException(this.mensaje);

  @override
  String toString() => mensaje;
}

class UserCalls {
  final prefs = SharedPreferencesAsync();
  final secureStorage = const FlutterSecureStorage();
  
  final clave = 'nexasoft_user_v1';
  final String url = 'http://localhost:3000';

  Future<bool> registrarUsuario(String nombre, String apellidos, String email, String password) async {
    final res = await http.post(
      Uri.parse('$url/api/usuarios/register'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'nombre': nombre,
        'apellidos': apellidos,
        'email': email, 
        'password': password,
      }),
    );

    if (res.statusCode == 201){
      return true;
    }
    else{
      final data = jsonDecode(res.body);
      throw AuthException(data['msg'] ?? 'Error al registrar usuario');
    }
  }

  Future<Usuario> iniciarSesion(String user, String password) async {
    final res = await http.post(
      Uri.parse('$url/api/usuarios/login'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'user': user,
        'password': password,
      }),
    );

    if (res.statusCode == 200){
      final data = jsonDecode(res.body);

      await secureStorage.write(key: 'jwt', value: data['token']);
      await prefs.setString(clave, jsonEncode(data['usuario']));

      // Se atora aquí por alguna razon
      final loggedUser = Usuario.fromJson(
        data['usuario'] as Map<String, dynamic>
      );


      return loggedUser;
    }
    else {
      final data = jsonDecode(res.body);
      throw AuthException(data['msg'] ?? 'Error al iniciar sesion');
    }
  }

  Future<bool> esUsuario() async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay un token de sesion');
    }

    final res = await http.get(
      Uri.parse('$url/esUsuario'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if(res.statusCode == 200){
      return true;
    }
    return false;
  }

  Future<bool> esAdmin() async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay un token de sesion');
    }

    final res = await http.get(
      Uri.parse('$url/esAdmin'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if(res.statusCode == 200){
      return true;
    }
    return false;
  }

  Future<Map<String, dynamic>> obtenerDatosUsuario() async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay un token de sesion');
    }

    final res = await http.get(
      Uri.parse('$url/datosUsuario'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if(res.statusCode == 200){
      final data = jsonDecode(res.body);

      await prefs.setString(clave, jsonEncode(data['usuario']));
      return data['usuario'];
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['msg'] ?? 'Error al obtener usuario');
    }
  }

  Future<Usuario> obtenerUsuarioParticular(int id) async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay un token de sesion');
    }

    final res = await http.get(
      Uri.parse('$url/datosUsuario'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if(res.statusCode == 200){
      final data = jsonDecode(res.body);

      final usuario = Usuario.fromJson(data['usuario']);

      return usuario;
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['msg'] ?? 'Error al obtener usuario');
    }
  }

  Future<void> cerrarSesion() async {
    await secureStorage.delete(key: 'jwt');
    await prefs.remove(clave);
  }

  Future<Map<String, dynamic>> actualizarImagen(File imagen) async {
    final extension = imagen.path.split('.').last.toLowerCase();
    
    if(extension!='jpg' && extension!='jpeg' && extension!='png' && extension!='webp'){
      throw Exception('Ingrese un arcivo con formato de imagen valido');
    }
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay un token de sesion');
    }
    
    final request = http.MultipartRequest('POST', Uri.parse('$url/guardarImagen'));
    request.headers['Authorization'] = 'Bearer $token';
    request.files.add(await http.MultipartFile.fromPath('imagen', imagen.path));
    
    final res = await request.send();
    final response = await http.Response.fromStream(res);
    if(response.statusCode==201){
      final data=jsonDecode(response.body);
      return data;
    }
    else{
      final data = jsonDecode(response.body);
      throw Exception(data['msg'] ?? data['mensaje'] ?? 'Error al actualizar imagen');
    }
  }
}