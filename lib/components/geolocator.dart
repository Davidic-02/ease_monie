import 'package:geolocator/geolocator.dart';
Future<Position> getCurrentLocation({bool useCachedLocation = false}) async {
  if (useCachedLocation) {
    Position? cached = await Geolocator.getLastKnownPosition();
    if (cached != null) return cached;
  }
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw Exception('Location services are disabled.');
  }
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw Exception('Location permissions are denied.');
    }
  }
  if (permission == LocationPermission.deniedForever) {
    throw Exception(
      'Location permissions are permanently denied. Enable them from settings.',
    );
  }

  return await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high
  );
}