import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';

extension LatLngExtension on LatLng {
  Future<String> getAddress() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        String governorate =
            place.administrativeArea?.replaceAll(' Governorate', '') ?? '';

        return "$governorate, ${place.country}";
      } else {
        return "No address found";
      }
    } catch (e) {
      return "Error: $e";
    }
  }
}
