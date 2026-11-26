import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// Secure Storage está para guardar el JWT específicamente
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class UserCalls {
  final prefs = SharedPreferencesAsync();
  final secureStorage = FlutterSecureStorage();
  
  final clave = 'nexasoft_user_v1';
}