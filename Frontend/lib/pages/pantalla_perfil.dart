import 'package:material_ui/material_ui.dart';
import 'package:file_picker/file_picker.dart';
import 'package:proyectofinal_reservaciondeespacios/main.dart' show UsuarioController;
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

  @override
  void initState() {
    super.initState();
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
      print('Picked ${file.name} (${await file.length()} bytes).');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.0),
      alignment: Alignment(0, 0),
      child: Center(
        child: Column(
          children: [
            Text("Texto"),
            TextButton(
              onPressed: uploadNewImage,
              child: Text("Escoger imagen")
            )
          ]
        )
      )
    );
  }
}
