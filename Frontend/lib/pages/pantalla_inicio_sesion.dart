import 'package:material_ui/material_ui.dart';
import 'package:proyectofinal_reservaciondeespacios/main.dart' show UsuarioController;
import 'package:proyectofinal_reservaciondeespacios/models/users_model.dart';
import '../API/user_calls.dart';

class LoginPage extends StatefulWidget{
  final UsuarioController user;
  final UserCalls authService = UserCalls();

  LoginPage({
    super.key,
    required this.user
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _userController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _hidePassword = true;
  bool _loading = false;
  String? _errorMessage;

  void onLogin(Usuario loggedUser) {
    Navigator.of(context).pushReplacementNamed("/");
  }

  Future<void> _login() async{
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
      _errorMessage = null;
    });

    try {
      final user = await widget.authService.iniciarSesion(
        _userController.text,
        _passwordController.text,
      );

      if (!mounted) return;

      onLogin(user!);
    } on AuthException catch (error){
      if (!mounted) return;
      setState(() => _errorMessage = error.mensaje);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Error al iniciar sesion';
      });
    } finally{
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose(){
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(
      backgroundColor: const Color(0xFFFFF7ED),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Card(
              elevation: 5,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.location_city_rounded,
                        size: 64,
                        
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Reservaulas",
                        style: TextStyle(
                          
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Iniciar Sesion',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 26),
                      TextFormField(
                        controller: _userController,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Correo',
                          prefixIcon: Icon(Icons.person_outline),
                          border:OutlineInputBorder(),
                        ),
                        validator: (value){
                          if (value == null || value.trim().isEmpty){
                            return 'Ingresar correo';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _hidePassword,
                        onFieldSubmitted: (_) => _login(),
                        decoration: InputDecoration(
                          labelText: 'Contraseña',
                          prefixIcon: const Icon(Icons.lock_outline),
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            onPressed: (){
                              setState(() => _hidePassword = !_hidePassword);
                            },
                            icon: Icon(
                              _hidePassword ? Icons.visibility: Icons.visibility_off,
                            ),
                          ),
                        ),
                        validator: (value){
                          if (value == null || value.isEmpty){
                            return 'Ingresar Contraseña';
                          }
                          return null;
                        },
                      ),
                      if (_errorMessage != null)
                        Column(
                          children: [
                            const SizedBox(height: 16),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                _errorMessage!,
                                style: TextStyle(color: Colors.red.shade800),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child:  ElevatedButton(
                          onPressed: _loading ? null : _login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColorDark,
                            foregroundColor: Colors.white,
                          ),
                          child: _loading
                              ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              ) : const Text('Iniciar Sesion'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ),
        ),
      ),
    );
  }
}