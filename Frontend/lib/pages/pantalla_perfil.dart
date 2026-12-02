import 'package:material_ui/material_ui.dart';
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

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          children: [
            Text("Texto")
          ]
        )
      )
    );
}
