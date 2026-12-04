import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/API/user_calls.dart';

class PantallaPrincipal extends StatefulWidget {
  final UserCalls auth = UserCalls();

  PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => PantallaPrincipalState();
}

class PantallaPrincipalState extends State<PantallaPrincipal> {
  bool esAdmin = false;

  @override
  void initState() {
    checkAdmin();
    super.initState();
  }

  void checkAdmin() async {
    bool check = false;

    try{
      check = await widget.auth.esAdmin();
    } catch (e) {
      check = false;
    }

    setState(() {
      esAdmin = check;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/fondo.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.only(top: 100),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade900.withOpacity(0.6),
              Colors.indigo.shade900.withOpacity(0.6),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                // Contorno negro
                Icon(
                  Icons.location_city_rounded,
                  size: 200,
                  color: Colors.black,
                ),
                // Icono principal
                Icon(
                  Icons.location_city_rounded,
                  size: 190,
                  color: Colors.blue,
                ),
              ],
            ),
            
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 500,
                  height: 50,
                  color: Colors.blue,
                ),
                Text(
                  ' RESERVAULAS ',
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                  ),
                ),
                
              ],
            ),

            const SizedBox(height: 30),

            Wrap(
              alignment: WrapAlignment.center,
              spacing: 20,
              runSpacing: 20,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/listaregistros',
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF6C44B),
                    foregroundColor: const Color(0xFF7A4A24),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    'Ver lista de Ubicaciones',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/solicitarprestamo',
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6DBE45),
                    foregroundColor: const Color(0xFF20450D),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    'Solicitar préstamo de espacio',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                esAdmin ?
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/historial',
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.onPrimary,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    'Ver historial',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                )
                :
                SizedBox()
                /*ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/Menu');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6DBE45),
                    foregroundColor: const Color(0xFF20450D),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    'Vea nuestro menu',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),*/
              ],
            ),
          ],
        ),
      ),
    );
  }
}