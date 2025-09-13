import 'dart:developer';

import 'package:geocoding/geocoding.dart';
import 'package:location/location.dart';

extension LocationDataExtensions on LocationData {
  Future<Placemark?> getPlacemark() async {
    if (latitude == null || longitude == null) return null;

    try {
      final placemarks = await placemarkFromCoordinates(latitude!, longitude!);
      return placemarks.isNotEmpty ? placemarks.first : null;
    } catch (e) {
      log('🚫 Error converting coordinates to address: $e');
      return null;
    }
  }

  Future<void> printAddress() async {
    final place = await getPlacemark();
    if (place == null) {
      log('❌ No address found for the given coordinates.');
      return;
    }

    log('Country: ${place.country}');
    log('Governate/Locality: ${place.administrativeArea}');
    log('City: ${place.locality}');
    log('Street: ${place.street}');
  }
}
