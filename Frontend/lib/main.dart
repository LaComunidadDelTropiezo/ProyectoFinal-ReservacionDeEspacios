import 'package:material_ui/material_ui.dart';
import 'pages/pantalla_principal.dart';
import 'pages/pantalla_nueva.dart';
import 'pages/pantalla_detalle.dart';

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
      title: 'NexaSoft | Mesa de ayuda',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF174C83)),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF174C83),
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: PersistentAppBar(),
    );
  }
}

class PersistentAppBar extends StatelessWidget {
  const PersistentAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reservaulas"),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              // Navigate to a settings page
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: NavigationWidget(), // This handles screen transitions
    );
  }
}

class NavigationWidget extends StatelessWidget {
  const NavigationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: '/',
      onGenerateRoute: (RouteSettings settings) {
        Widget page;
        switch (settings.name) {
          case '/':PantallaPrincipal();
            break;
          case '/page2':
            page = PantallaNueva(gestor: gestor);
            break;
          default:
            page = Page1();
        }
        return MaterialPageRoute(builder: (_) => page);
      },
    );
  }
}