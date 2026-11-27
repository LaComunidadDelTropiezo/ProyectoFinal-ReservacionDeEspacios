import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthUser{
  final String nombre;
  final String email;
  final String rol;
  final String token;

  const AuthUser({
    required this.nombre,
    required this.email,
    required this.rol,
    required this.token,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json){
    return AuthUser(
      nombre: json['nombre']?.toString() ?? '', 
      email: json['email']?.toString() ?? '', 
      rol: json['rol']?.toString() ?? '', 
      token: json['token']?.toString() ?? '',
    );
  }
}

class AuthException implements Exception{
  final String mensaje;
  const AuthException(this.mensaje);

  @override
  String toString() => mensaje;
}

class AuthService{
  static String get _baseURL => kIsWeb || defaultTargetPlatform != TargetPlatform.android 
    ? 'http://localhost:3000'
    : 'http://10.0.2.2:3000';
  Future<AuthUser> login(String user, String password) async{
    final uri = Uri.parse('$_baseURL/api/usuarios/login');

    try{
      final response = await http.post(
        uri,
        headers: {'Content-Type' : 'application/json'},
        body: jsonEncode({
          'user': user.trim(),
          'password': password,
        }),
      ).timeout(const Duration(seconds: 15));

      Map<String, dynamic> data = {};
      if (response.body.isNotEmpty){
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) data = decoded;
      }

      if (response.statusCode == 200){
        final usuario = data['usuario'];
        final token = data['token'];

        if (usuario is! Map<String, dynamic> || token == null){
          throw const AuthException('La respuesta del servidor no es valida');
        }

        final authUser = AuthUser.fromJson({
          ...usuario,
          'token': token,
        });

        final preferences = await SharedPreferences.getInstance();
        await preferences.setString('token', authUser.token);
        await preferences.setString('nombre', authUser.nombre);
        await preferences.setString('email', authUser.email);
        await preferences.setString('rol', authUser.rol);

        return authUser;
      }

      throw AuthException(
        data['msg']?.toString() ?? 'No se pudo inicar sesion'
      );
    } on AuthException{
      rethrow;
    } on FormatException{
      throw const AuthException('El servidor no respondio correctamente');
    } catch (error) {
      if (error.toString().contains('TimeoutException')){
        throw const AuthException('El servidor no respondio');
      }
      throw const AuthException('Se perdio conexion con el servidor');
    }
  }

  Future<void> logout() async{
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove('token');
    await preferences.remove('nombre');
    await preferences.remove('email');
    await preferences.remove('rol');
  }

  Future<String?> obtenerToken() async{
    final preferences = await SharedPreferences.getInstance();
    return preferences.getString('token');
  }
}
