import 'package:material_ui/material_ui.dart';

class PantallaError extends StatelessWidget {
  const PantallaError({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        children: [
          Text("Página no encontrada"),
          Text("Asegurese de haber")
        ],
      ),
    );
  }
}