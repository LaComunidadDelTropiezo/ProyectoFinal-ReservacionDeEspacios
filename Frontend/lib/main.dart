import 'dart:async';
import 'package:catppuccin_flutter/catppuccin_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/theme.dart';

// Paginas
import 'pages/pantalla_principal.dart';
import 'pages/pantalla_lista_registros.dart';
//import 'pages/pantalla_inicio_sesion.dart';
//import 'pages/pantalla_nueva.dart';
//import 'pages/pantalla_detalle.dart';
import 'pages/pantalla_404.dart';

// Clases
import 'models/users_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ReservaulasApp());
}

class ReservaulasApp extends StatelessWidget {
  const ReservaulasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reservaulas | Mesa de ayuda',
      theme: catppuccinTheme(catppuccin.latte),
      home: PersistentAppBar(),
    );
  }
}

// Aquí es donde se indica la apariencia de la AppBar
class PersistentAppBar extends StatefulWidget {
  const PersistentAppBar({super.key});

  @override
  State<PersistentAppBar> createState() => _PersistentAppBarState();
}

class _PersistentAppBarState extends State<PersistentAppBar> {
  bool sesionActiva = false;

  // TODO(AdrianoE-Dgz): Implementar stream de usuario para que se comparta la información a través de todos los widgets
  late UsuarioController user;

  // TODO(AdrianoE-Dgz): Función para comprobar que los accesos del usuario sean correctos

  @override
  void initState() {
    user = UsuarioController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reservaulas"),
        /*actions: [
          // Si ha iniciado sesión
          sesionActiva ? 
          // Muestra icono de usuario
          IconButton(
            icon: Icon(Icons.account_circle),
            onPressed: () {
              // Navigate to a settings page
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => SettingsPage()),
              );
            },
          )
          :
          // Muestra opción para acceder
          IconButton(
            icon: Icon(Icons.login),
            onPressed: () {
              Navigator.of(context).pushNamed("/iniciosesion");
            },
          ),
        ],*/
      ),
      body: NavigationWidget(user: user), // This handles screen transitions
    );
  }
}

// Aquí es donde se configura la navegación de la página

class NavigationWidget extends StatelessWidget {
  final UsuarioController user;

  const NavigationWidget({super.key, required this.user});

  // TODO(AdrianoE-Dgz): Aquí se tendrá que asignar los gestores si es que tenemos uno global, si nó se pone uno ne las páginas que se ocupen

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: '/',
      onGenerateRoute: (RouteSettings settings) {
        Widget page;
        switch (settings.name) {
          case '/':
            page = PantallaPrincipal();
            break;
          case '/listaregistros':
            page = PantallaListaRegistros();
            break;
          /*case '/pedido':
            page = PantallaNueva(gestor: gestor);
            break;
          case '/iniciosesion':
            page = LoginPage(user: user);
            */
          default:
            page = PantallaError();
        }

        return MaterialPageRoute(builder: (_) => page);
      },
    );
  }
}

// Esto en teoría debería permitir manejar lo que es el usuario a través de las páginas
class UsuarioController {
  final StreamController<Usuario> output = StreamController<Usuario>();
  late Stream<Usuario> input;

  UsuarioController() {
    input = output.stream.asBroadcastStream();
  }
}