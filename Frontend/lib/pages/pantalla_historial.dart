import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/API/loan_calls.dart';
import 'package:proyectofinal_reservaciondeespacios/API/space_calls.dart';
import 'package:proyectofinal_reservaciondeespacios/models/loan_model.dart';
import 'package:proyectofinal_reservaciondeespacios/models/space_model.dart';
import 'package:proyectofinal_reservaciondeespacios/models/users_model.dart';
import '../API/user_calls.dart';
import '../Widgets/prestamo_historial.dart';

class PantallaHistorial extends StatefulWidget{
  final UserCalls authService = UserCalls();
  final LoanCalls loanService = LoanCalls();
  final SpaceCalls spaceService = SpaceCalls();

  PantallaHistorial({
    super.key,
  });

  @override
  State<PantallaHistorial> createState() => _PantallaHistorialState();
}

class _PantallaHistorialState extends State<PantallaHistorial> {
  bool _loading = true;
  String? _errorMessage;

  late List<Prestamo> historial = [];
  late List<Usuario> histUsuarios = [];
  late List<Espacio> histEspacio = [];

  void comprobarAcceso() async {
    bool acceso = false;
    
    try {
      acceso = await widget.authService.esAdmin();
    } catch (e) {
      setState(() {
        _errorMessage = "Acceso Denegado";
      });
    }

    if(acceso){
      await obtenerHistorial();
      return;
    } else {
      dispose();

      if(!mounted) return;
      Navigator.of(context).pushReplacementNamed('/');
    }
  }

  Future<void> obtenerHistorial() async {
    setState(() {
      _loading = true;
      histUsuarios = [];
      histEspacio = [];
    });

    try {
      final histCall = await widget.loanService.obtenerHistorialPrestamos();

      historial = histCall;

      for (Prestamo data in historial) {
        histUsuarios.add(await obtenerUsuario(data.usuarioId));
        histEspacio.add(await obtenerEspacio(data.espacioId));
      }

      setState(() {
        _errorMessage = null;
      });

    } catch (e) {
      debugPrint("ERROR AL CARGAR HISTORIAL: $e");

      setState(() {
        _errorMessage = "Problema al cargar prestamos: $e";
      });
    }

    setState(() {
      _loading = false;
    });
  }

  Future<Espacio> obtenerEspacio(int id) async {
    Espacio sede;

    try{
      sede = await widget.spaceService.obtenerEspacioPorId(id);
      return sede;
    } catch (e) {
      return Espacio(id: id, codigo: '???', nombre: '???', tipo: '???', capacidad: 0, longitud: 0, latitud: 0);
    }
  }

  Future<Usuario> obtenerUsuario(int id) async {
    Usuario user;

    try{
      user = await widget.authService.obtenerUsuarioParticular(id);
      return user;
    } catch (e) {
      return Usuario(nombre: '???', apellidos: '???', email: '???', imagen: '', rol: 'Usuario', id: -1);
    }
  }

  @override
  void initState() {
    comprobarAcceso();
    super.initState();
  }

  @override
  void dispose(){
    super.dispose();
  }

  @override
  Widget build(BuildContext context){

    return Container(
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Padding(
        padding: EdgeInsetsGeometry.all(18),
        child: _loading ? 
          const Center(child: CircularProgressIndicator())
          :
          ConstrainedBox(
            constraints: BoxConstraints.expand(width: double.maxFinite),
            child: Column(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children:
              _errorMessage != null ?
              [
                Text(_errorMessage!),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pushReplacementNamed('/'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.onPrimary,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                  child: Text("Retornar a inicio"),
                )
              ]
              :
              [
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.onPrimary,
                    foregroundColor: Theme.of(context).colorScheme.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                  child: Text("Retornar a inicio"),
                ),
                Text("Historial", style: Theme.of(context).textTheme.displayLarge),
                historial.isNotEmpty ?
                Expanded(
                  child: ListView.builder(
                    itemCount: historial.length,
                    itemBuilder: (context, index) {
                      final prestamo = historial[index];
                      final sede = histEspacio[index];
                      final user = histUsuarios[index];

                      return PrestamoHistorial(
                        user: user,
                        sede: sede,
                        prestamo: prestamo,
                      );
                    },
                  ),
                )
                :
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(18),
                    child: ConstrainedBox(
                      constraints: BoxConstraints.expand(width: double.maxFinite, height: 100),
                      child: Center(child: Text("No hay préstamos que mostrar"),),
                    )
                  )
                )
              ]
            )
          )
        )
      );
  }
}