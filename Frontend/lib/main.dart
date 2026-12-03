import 'dart:async';
import 'package:catppuccin_flutter/catppuccin_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/pages/pagina_registro_usuario.dart';
import 'package:proyectofinal_reservaciondeespacios/pages/pantalla_inicio_sesion.dart';
import 'package:proyectofinal_reservaciondeespacios/theme.dart';

// Paginas
import 'pages/pantalla_principal.dart';
import 'pages/pantalla_lista_registros.dart';
import 'pages/pantalla_nueva.dart';
//import 'pages/pantalla_inicio_sesion.dart';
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

  @override
  void initState() {
    user = UsuarioController();
    super.initState();
  }

  void sessionActive() {
    setState(() {
      sesionActiva = true;
    });
  }

  void sessionStop() {
    setState(() {
      sesionActiva = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reservaulas"),
        actions: [
          // Si ha iniciado sesión
          sesionActiva ? 
          // Muestra icono de usuario
          IconButton(
            icon: Icon(Icons.account_circle),
            onPressed: () => print("Soy ${user.input.toString()}"),
          )
          :
          // Muestra opción para acceder
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.login, color: catppuccin.latte.overlay2,),
                onPressed: () {
                  showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(content: LoginPage(user: user, activar: sessionActive),)
                  );
                },
              ),
              IconButton(
                icon: Icon(Icons.app_registration_outlined, color: catppuccin.latte.overlay2,),
                onPressed: () {
                  showDialog<void>(
                    context: context,
                    builder: (context) => AlertDialog(content: RegistroPage()),
                  );
                },
              ),
            ],
          )
        ],
      ),
      body: NavigationWidget(user: user, activar: sessionActive, desactivar: sessionStop,),
    );
  }
}

// Aquí es donde se configura la navegación de la página

class NavigationWidget extends StatelessWidget {
  final UsuarioController user;
  final VoidCallback activar;
  final VoidCallback desactivar;

  const NavigationWidget({super.key, required this.user, required this.activar, required this.desactivar});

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
          case '/solicitarprestamo':
            page = PantallaNueva();
            break;
          /*case '/pedido':
            page = PantallaNueva(gestor: gestor);
            break;
          */
          case '/login':
            page = LoginPage(user: user, activar: activar);
            break;
          default:
            page = PantallaError();
        }

        return MaterialPageRoute(builder: (_) => page);
      },
      onUnknownRoute: (RouteSettings settings) => MaterialPageRoute(builder: (_) => PantallaError()),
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