import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Map Accuracy Lab',
      theme: ThemeData(useMaterial3: true),
      home: const MapScreen(),
    );
  }
}

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();

  LatLng _currentPosition = const LatLng(13.7563, 100.5018);
  double _accuracy = 0;
  bool _isLoading = true;

  /// Map layer URL
  String _mapUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  /// เปลี่ยน map layer
  void _toggleMapLayer() {
    setState(() {
      if (_mapUrl.contains('openstreetmap')) {
        _mapUrl = 'https://tiles.stadiamaps.com/tiles/alidade_smooth/{z}/{x}/{y}{r}.png';
      } else {
        _mapUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    Position position = await Geolocator.getCurrentPosition();

    setState(() {
      _currentPosition = LatLng(position.latitude, position.longitude);
      _accuracy = position.accuracy;
      _isLoading = false;
    });

    _mapController.move(_currentPosition, 16);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Map Accuracy Lab")),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _currentPosition,
                initialZoom: 15,
              ),
              children: [
                /// Map Layer
                TileLayer(
                  urlTemplate: _mapUrl,
                  userAgentPackageName: 'com.example.app',
                ),

                /// Accuracy Circle
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: _currentPosition,
                      radius: _accuracy,
                      useRadiusInMeter: true,
                      color: Colors.blue.withValues(alpha: 0.3),
                      borderColor: Colors.blue,
                      borderStrokeWidth: 2,
                    ),
                  ],
                ),

                /// Marker ผู้ใช้
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _currentPosition,
                      width: 80,
                      height: 80,
                      child: const Icon(
                        Icons.location_on,
                        size: 40,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),

      /// ปุ่ม Refresh Location
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "location",
            onPressed: _determinePosition,
            child: const Icon(Icons.my_location),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "map",
            onPressed: _toggleMapLayer,
            child: const Icon(Icons.layers),
          ),
        ],
      ),
    );
  }
}