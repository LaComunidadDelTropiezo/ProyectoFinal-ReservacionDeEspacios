import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatelessWidget {
  final double latitud;
  final double longitud;

  const MapScreen({super.key, required this.latitud, required this.longitud});
  
  @override
  Widget build(BuildContext context) {
    if (latitud == 0 && longitud == 0) {
      return Center(child: Text("No hay ubicación"));
    }
    return FlutterMap(
      options: MapOptions(
          initialCenter: LatLng(latitud, longitud),
          initialZoom: 16.0,
        ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          additionalOptions: {
            'id': 'mapbox.streets',
          },
        ),
        RichAttributionWidget(attributions: [
          TextSourceAttribution(
            '© OpenStreetMap contributors',
            textStyle: TextStyle(color: Colors.black),
          ),
        ]),
        MarkerLayer(
          markers: [
            Marker(
              width: 80.0,
              height: 80.0,
              point: LatLng(latitud, longitud), // Coordenadas del marcador
              child: GestureDetector(
                onTap: () {
                  print("Marcador pulsado");
                 
                },
                child: Icon(
                  Icons.location_on, // Icono del marcador
                  color: Colors.teal, // Color del marcador
                  size: 65.0, // Tamaño del marcador
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}