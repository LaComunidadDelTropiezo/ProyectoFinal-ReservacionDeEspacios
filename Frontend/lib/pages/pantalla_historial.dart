import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/API/loan_calls.dart';
import 'package:proyectofinal_reservaciondeespacios/API/space_calls.dart';
import 'package:proyectofinal_reservaciondeespacios/Widgets/prestamo_historial.dart';
import 'package:proyectofinal_reservaciondeespacios/models/loan_model.dart';
import 'package:proyectofinal_reservaciondeespacios/models/space_model.dart';
import 'package:proyectofinal_reservaciondeespacios/models/users_model.dart';
import '../API/user_calls.dart';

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

  late List<Prestamo> historial;
  late List<Usuario> histUsuarios;
  late List<Espacio> histEspacio;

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
    });

    try {
      final histCall = await widget.loanService.obtenerPrestamos();
      setState(() {
        historial = histCall.where((p) => p.estado == EstadoPrestamo.finalizado || p.estado == EstadoPrestamo.cancelado).toList();
         _errorMessage = null;
      });

      for(Prestamo data in historial){
        histUsuarios.add(await obtenerUsuario(data.usuarioId));
        histEspacio.add(await obtenerEspacio(data.espacioId));
      }
    } catch (e) {
      setState(() {
        _errorMessage = "Problema al cargar prestamos.";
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
      return Espacio(id: id, codigo: '???', nombre: '???', tipo: '???', capacidad: 0);
    }
  }

  Future<Usuario> obtenerUsuario(int id) async {
    Usuario user;

    try{
      user = await widget.authService.obtenerUsuarioParticular(id);
      return user;
    } catch (e) {
      return Usuario(nombre: '???', apellidos: '???', email: '???', imagen: '', rol: 'Usuario');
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

    return Center(
      child: Padding(
        padding: EdgeInsetsGeometry.all(18),
        child: _loading ? 
        const Center(child: CircularProgressIndicator())
        :
        _errorMessage != null ?
          Column(
            children:[
              Text(_errorMessage!),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pushReplacementNamed('/'),
                child: Text("Retornar a inicio")
              )
            ]
          )
          :
          
            ListView.builder(
              itemCount: historial.length,
              itemBuilder: (context, index) {
                final prestamo = historial[index];
                final sede = histEspacio[index];
                final user = histUsuarios[index];

                return PrestamoHistorial(idPrestamo: idPrestamo, codigo: codigo, estado: estado, fechaInicio: fechaInicio, fechaFin: fechaFin, horarioInicio: horarioInicio, horarioFin: horarioFin, usuarioId: usuarioId, user: user, participantes: participantes, sede: sede)
              }
            ),
        ),
      ),
    );
  }
}