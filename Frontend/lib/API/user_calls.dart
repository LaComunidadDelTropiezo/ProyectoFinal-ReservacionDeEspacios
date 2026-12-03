import 'dart:convert';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:proyectofinal_reservaciondeespacios/models/users_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http_parser/http_parser.dart';
// Secure Storage está para guardar el JWT específicamente
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

// URL global
import 'package:proyectofinal_reservaciondeespacios/main.dart' show url;

class AuthException implements Exception{
  final String mensaje;
  const AuthException(this.mensaje);

  @override
  String toString() => mensaje;
}

class UserCalls {
  final prefs = SharedPreferencesAsync();
  final secureStorage = const FlutterSecureStorage();
  
  final clave = 'reservaulas_user_v1';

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
    // print("Accede a inicio sesión");
    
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
      // print("Accede a Res Status");
      final data = jsonDecode(res.body);

      await secureStorage.write(key: 'jwt', value: data['token']);
      await prefs.setString(clave, jsonEncode(data['usuario']));

      // Se atora aquí por alguna razon
      final loggedUser = Usuario.fromJson(
        data['usuario'] as Map<String, dynamic>
      );

      // print(loggedUser);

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
      Uri.parse('$url/api/usuarios/esUsuario'),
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
      Uri.parse('$url/api/usuarios/esAdmin'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if(res.statusCode == 200){
      return true;
    }
    return false;
  }

  Future<Usuario?> obtenerDatosUsuario() async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay un token de sesion');
    }

    final res = await http.get(
      Uri.parse('$url/api/usuarios/datosUsuario'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    if(res.statusCode == 200){
      final data = jsonDecode(res.body);

      await prefs.setString(clave, jsonEncode(data['usuario']));
      // Se atora aquí por alguna razon
      final loggedUser = Usuario.fromJson(
        data['usuario'] as Map<String, dynamic>
      );

      return loggedUser;
    }
    else{
      final data = jsonDecode(res.body);
      throw Exception(data['msg'] ?? 'Error al obtener usuario');
      // return null;
    }
  }

  Future<Usuario> obtenerUsuarioParticular(int id) async {
    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay un token de sesion');
    }

    final res = await http.get(
      Uri.parse('$url/api/usuarios/getUsuarioByID/$id'),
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
      // return null;
    }
  }

  Future<void> cerrarSesion() async {
    await secureStorage.delete(key: 'jwt');
    await prefs.remove(clave);
  }

  Future<String> actualizarImagen(PlatformFile imagen) async {
    final extension = imagen.extension!.toLowerCase();

    Uint8List imageBytes;
    
    if(extension!='jpg' && extension!='jpeg' && extension!='png' && extension!='webp'){
      throw Exception('Ingrese un archivo con formato de imagen valido');
    }

    final token = await secureStorage.read(key: 'jwt');
    if (token == null){
      throw Exception('No hay un token de sesion');
    }

    try{
      imageBytes = await imagen.xFile.readAsBytes();
    } catch (e) {
      // print("ERROR AL OBTENER BYTES");
      throw Exception("ERROR AL OBTENER BYTES");
    }

    // final request =
    //   http.MultipartRequest('POST', Uri.parse('$url/api/usuarios/guardarImagen'))
    //     ..files.add(http.MultipartFile.fromBytes(
    //     'file', await imagen.xFile.readAsBytes(),
    //     filename: imagen.name,
    //     contentType: MediaType('image', imagen.extension ?? 'jpg'),
    //   )); 
    
    final request = http.MultipartRequest('POST', Uri.parse('$url/api/usuarios/guardarImagen'));
    request.headers['Authorization'] = 'Bearer $token';
    request.files.add(http.MultipartFile.fromBytes('imagen', imageBytes, filename: imagen.name, contentType: MediaType('image', extension == 'jpg' ? 'jpeg' : extension)));
    
    final res = await request.send();
    final response = await http.Response.fromStream(res);
    if(response.statusCode==201){
      final data = jsonDecode(response.body);

      final imageName = data['nombre']?.toString() ?? '';

      return imageName;
    }
    else{
      final data = jsonDecode(response.body);
      throw Exception(data['msg'] ?? data['mensaje'] ?? 'Error al actualizar imagen');
    }
  }
}