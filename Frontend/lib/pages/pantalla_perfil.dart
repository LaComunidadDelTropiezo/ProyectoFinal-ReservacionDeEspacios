import 'package:material_ui/material_ui.dart';
import 'package:file_picker/file_picker.dart';
import 'package:proyectofinal_reservaciondeespacios/main.dart' show UsuarioController, url;
import 'package:proyectofinal_reservaciondeespacios/models/users_model.dart';
import '../API/user_calls.dart';

class UserPage extends StatefulWidget {
  final UsuarioController user;
  final UserCalls authService = UserCalls();

  UserPage({super.key,required this.user});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  bool _loading = false;
  String? _errorMessage;
  late Usuario? userData;
  String? imageURL;

  @override
  void initState() {
    _errorMessage = "";
    obtenerDatos();
    super.initState();
  }

  Future<void> obtenerDatos() async {
    setState(() {
      _loading = true;
    });

    try{
      userData = await widget.authService.obtenerDatosUsuario();
      if(userData!.imagen != ''){
        imageURL ="$url/images/${userData!.imagen}";
      }
      _errorMessage = null;
    } catch (e) {
      userData = null;
      _errorMessage = "No se pudo obtener los datos de usuario";
    }

    if(mounted) {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  void uploadNewImage() async {
    // Pick a single file.
    final PlatformFile? file = await FilePicker.pickFile(
      type: FileType.image,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    );

    if (file != null) {
      String nombre = await widget.authService.actualizarImagen(file);

      // print("NOMBRE ES: $nombre");

      if (nombre != ''){
        // print(nombre);
        setState(() {
          userData!.actualizarImagen(nombre);
          imageURL ="$url/images/${userData!.imagen}";
        });
        widget.user.output.add(userData!);
      } else {
        // print("Error al subir imagen");
      }
      
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.0),
      alignment: Alignment(0, 0),
      child: Center(
        widthFactor: 1,
        child: _loading ? 
          const Center(child: CircularProgressIndicator())
          :
          _errorMessage != null ?
          Text(_errorMessage!)
          :
          ConstrainedBox(
          constraints: BoxConstraints.expand(width: double.maxFinite),
          child: Column(
            spacing: 5.0,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Hola ${userData!.nombre} ${userData!.apellidos}", style: Theme.of(context).textTheme.displayLarge),
              RichText(
                textScaler: TextScaler.linear(1.5),
                text: TextSpan(
                  children: [
                    TextSpan(text: "Correo: ", style: TextStyle(fontWeight: FontWeight.bold)),
                    TextSpan(text: userData!.email)
                  ]
                )
              ),
              SizedBox(height: 8),
              imageURL != null ?
              CircleAvatar(
                backgroundImage: NetworkImage(imageURL!),
                radius: 150,
              )
              :
              CircleAvatar(
                backgroundColor: Theme.of(context).primaryColor,
                radius: 150,
                child: Text(userData!.nombre.substring(0,1),style: TextStyle(color: Theme.of(context).colorScheme.surface, fontSize: 150),)
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer
                ),
                onPressed: uploadNewImage,
                child: Text("Escoger imagen")
              )
            ]
          ),
        )
      )
    );
  }
}
