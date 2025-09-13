import 'package:geocoding/geocoding.dart';

Future<Map<String, String>> getCityAndCountry(double lat, double lng) async {
  try {
    List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
    final placemark = placemarks.first;

    String? city = placemark.locality ?? placemark.subAdministrativeArea;
    String? governate = placemark.administrativeArea;
    String? country = placemark.country;

    String formattedCity = city?.split(',').first.trim() ?? 'cairo';
    String formattedCountry = country?.toLowerCase().trim() ?? 'egypt';

    if (governate != null && governate.toLowerCase().contains('governorate')) {
      governate =
          governate
              .replaceAll(RegExp(r'\s*governorate', caseSensitive: false), '')
              .trim();
    }

    return {
      'city': formattedCity,
      'country': formattedCountry,
      'governate': governate ?? '',
    };
  } catch (e) {
    return {'city': 'cairo', 'country': 'egypt', 'governate': ''};
  }
}
