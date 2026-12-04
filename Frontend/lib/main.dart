import 'dart:async';
import 'package:catppuccin_flutter/catppuccin_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/pages/pantalla_historial.dart';
import 'package:proyectofinal_reservaciondeespacios/theme.dart';
import '../API/user_calls.dart';

// Paginas
import 'pages/pantalla_principal.dart';
import 'pages/pantalla_inicio_sesion.dart';
import 'pages/pagina_registro_usuario.dart';
import 'pages/pantalla_perfil.dart';
import 'pages/pantalla_lista_registros.dart';
import 'pages/pantalla_nueva.dart';
import 'pages/pantalla_404.dart';

// Clases
import 'models/users_model.dart';

// URL
const String url = "http://ec2-18-216-156-47.us-east-2.compute.amazonaws.com:3000/";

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
  final GlobalKey<PantallaPrincipalState> _pantallaPrincipal = GlobalKey<PantallaPrincipalState>();
  final UserCalls auth = UserCalls();
  bool sesionActiva = false;
  String nombreUser = "";
  String? image;

  late UsuarioController user;

  @override
  void initState() {
    user = UsuarioController();
    checkLoggedIn();
    super.initState();
  }

  Future<void> checkLoggedIn() async {
    final Usuario? exist = await auth.obtenerDatosUsuario();

    // print(exist);

    if(exist != null){
      user.output.add(exist);
      sessionActive();
    } else {
      await auth.cerrarSesion();
    }
  }

  void sessionActive() async {
    user.input.listen(
      (data) => setState(() {
        sesionActiva = true;
        nombreUser = data.nombre;

        if(data.imagen != '') {
          image = "$url/images/${data.imagen}";
        } else {
          image = null;
        }
      }) 
    );

    _pantallaPrincipal.currentState?.checkAdmin();
  }

  void sessionStop() async {
    await auth.cerrarSesion();

    setState(() {
      sesionActiva = false;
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
          Padding(
            padding: EdgeInsetsGeometry.only(right: 10.0),
            child: Row(
              children: [
                GestureDetector(
                  child: Row(
                    spacing: 5.0,
                    children: [
                      image != null ?
                        CircleAvatar(
                          backgroundImage: NetworkImage(image!),
                        )
                        :
                        CircleAvatar(
                          backgroundColor: Theme.of(context).primaryColor,
                          child: Text(nombreUser.substring(0,1),style: TextStyle(color: Theme.of(context).colorScheme.surface),)
                        )
                      ,
                      Text(nombreUser, style: TextStyle(color: Theme.of(context).colorScheme.shadow))
                    ]
                  ),
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (context) => AlertDialog(content: UserPage(user: user)),
                  ),
                ),
                IconButton(
                  tooltip: "Cerrar Sesión",
                  icon: Icon(Icons.logout, color: catppuccin.latte.overlay2,),
                  onPressed: () {
                    showDialog<void>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Cerrar Sesión"),
                          content: Text("¿Está seguro de cerrar sesión?"),
                          actions: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).colorScheme.primaryContainer
                              ),
                              onPressed: () {sessionStop(); Navigator.of(context).pop(true);},
                              child: Text("Si")
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).colorScheme.secondaryContainer
                              ),
                              onPressed: () => Navigator.of(context).pop(true),
                              child: Text("No")
                            )
                          ],
                        )
                    );
                  },
                ),
              ]
            )
          )
          :
          // Muestra opción para acceder
          Row(
            children: [
              IconButton(
                tooltip: "Iniciar Sesión",
                icon: Icon(Icons.login, color: catppuccin.latte.overlay2,),
                onPressed: () {
                  showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(content: LoginPage(user: user, activar: sessionActive),)
                  );
                },
              ),
              IconButton(
                tooltip: "Registrate",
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
          case '/historial':
            page = PantallaHistorial();
            break;
          /*case '/pedido':
            page = PantallaNueva(gestor: gestor);
            break;
          */
          case '/login':
            page = LoginPage(user: user, activar: activar);
            break;
          case '/perfil':
            page = UserPage(user: user);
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