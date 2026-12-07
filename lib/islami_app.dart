import 'dart:developer';


import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/core/extention/location_ex.dart';
import 'package:islami/core/routes/route_manger.dart';


import 'package:location/location.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IslamiApp extends StatefulWidget {
  const IslamiApp({super.key, required this.initialRoute});
  final String initialRoute;

  @override
  State<IslamiApp> createState() => _IslamiAppState();
}

class _IslamiAppState extends State<IslamiApp> {
  Location location = Location();
  LocationData? currentLocation;



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getLocation();
  }

  Future<void> getLocation() async {
    bool serviceEnabled;
    PermissionStatus permissionGranted;

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return;
      }
    }

    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }
    location.onLocationChanged.listen((LocationData newLocation) async {
      setState(() {
        currentLocation = newLocation;
      });
      newLocation.printAddress();
      log(
        '📍 Updated Location: ${newLocation.latitude}, ${newLocation.longitude}',
      );
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      double lat = newLocation.latitude ?? 0;
      double lon = newLocation.longitude ?? 0;
      await prefs.setDouble('latitude', lat);
      await prefs.setDouble('longitude', lon);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder:
          (context, child) => MaterialApp(
            onGenerateRoute: RouteManger.routes,
            initialRoute:  widget.initialRoute,
            debugShowCheckedModeBanner: false,
          ),
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
    );
  }
}
