import 'package:material_ui/material_ui.dart';
//import 'pages/pantalla_principal.dart';
import 'pages/pantalla_inicio_sesion.dart';
import 'API/user_calls.dart';
//import 'pages/pantalla_nueva.dart';
//import 'pages/pantalla_detalle.dart';

import 'package:catppuccin_flutter/catppuccin_flutter.dart';
import 'theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NexaSoftApp());
}

class NexaSoftApp extends StatelessWidget {
  const NexaSoftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NexaSoft | Mesa de ayuda',
      theme: catppuccinTheme(catppuccin.latte),
      initialRoute: 'login',
      routes: {
        'login':(context) => LoginPage(
          authService: AuthService(),
          onLogin: (usuario){
            Navigator.pushReplacementNamed(context, '/');
          },
        ),
        /*'/': (context) => const PantallaPrincipal(),
        '/reservacion':(context) =>  PantallaNueva(gestor: gestor)*/
      },
    );
  }
}
