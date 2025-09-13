import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart'as geo;

import 'package:location/location.dart';




class LocationCubit extends Cubit<LocationState> {
   Location location = Location();

  LocationCubit() : super(LocationInitial());

  Future<void> getLocation() async {
    bool serviceEnabled;
    PermissionStatus permissionGranted;

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        emit(LocationFailure('Location service is disabled'));
        return;
      }
    }

    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        emit(LocationFailure('Permission denied'));
        return;
      }
    }

    location.onLocationChanged.listen((LocationData newLocation) async {
      log('📍 Updated Location: ${newLocation.latitude}, ${newLocation.longitude}');
      try {
        List<geo.Placemark> placemarks = await geo.placemarkFromCoordinates(
          newLocation.latitude ?? 0,
          newLocation.longitude ?? 0,
        );
        final placemark = placemarks.first;

        String city = placemark.locality ?? 'Cairo';
        String country = placemark.country ?? 'Egypt';

        emit(LocationSuccess(
          latitude: newLocation.latitude ?? 0,
          longitude: newLocation.longitude ?? 0,
          city: city,
          country: country,
        ));
      } catch (e) {
        emit(LocationFailure('Failed to get address: $e'));
      }
    });
  }
}


abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationSuccess extends LocationState {
  final double latitude;
  final double longitude;
  final String city;
  final String country;

  LocationSuccess({
    required this.latitude,
    required this.longitude,
    required this.city,
    required this.country,
  });
}

class LocationFailure extends LocationState {
  final String message;

  LocationFailure(this.message);
}

