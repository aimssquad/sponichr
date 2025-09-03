import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:geofencing_api/geofencing_api.dart';
import 'package:swc/bloc/homeBloc/homeBloc.dart';

class GeoFence{


  // location permission
  Future<bool> requestLocationPermission({bool background = false}) async {
    if (!await Geofencing.instance.isLocationServicesEnabled) {
      // Location services is disabled.
      return false;
    }

    LocationPermission permission =
    await Geofencing.instance.getLocationPermission();
    if (permission == LocationPermission.denied) {
      // Android: ACCESS_COARSE_LOCATION or ACCESS_FINE_LOCATION
      // iOS 12-: NSLocationWhenInUseUsageDescription or NSLocationAlwaysAndWhenInUseUsageDescription
      // iOS 13+: NSLocationWhenInUseUsageDescription
      permission = await Geofencing.instance.requestLocationPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      // Location permission has been ${permission.name}.
      return false;
    }

    // Web: Only allow whileInUse permission.
    if (kIsWeb || kIsWasm) {
      return true;
    }

    // Android: You must request location permission one more time to access background location.
    // iOS 12-: You can request always permission through the above request.
    // iOS 13+: You can only request whileInUse permission. When the app enters the background,
    // a prompt will appear asking for always permission.
    if (Platform.isAndroid &&
        background &&
        permission == LocationPermission.whileInUse) {
      // You need a clear explanation of why your app's feature needs access to background location.
      // https://developer.android.com/develop/sensors-and-location/location/permissions#request-background-location

      // Android: ACCESS_BACKGROUND_LOCATION
      permission = await Geofencing.instance.requestLocationPermission();

      if (permission != LocationPermission.always) {
        // Location permission must always be granted to collect location in the background.
        return false;
      }
    }

    return true;
  }

  // setup geofence
  void setupGeofencing() {
    Geofencing.instance.setup(
      interval: 5000,
      accuracy: 100,
      statusChangeDelay: 10000,
      allowsMockLocation: false,
      printsDebugLog: true,
    );
  }


  // regions
   final Set<GeofenceRegion> _regions = {
    GeofenceRegion.circular(
      id: 'circular_region',
      data: {
        'name': 'National Museum of Korea',
      },
      center: const LatLng(22.556625844285833, 88.36499119814633),
      radius: 100,
      loiteringDelay: 60 * 1000,
    ),
    /*GeofenceRegion.polygon(
      id: 'polygon_region',
      data: {
        'name': 'Gyeongbokgung Palace',
      },
      polygon: [
        const LatLng(37.583696, 126.973739),
        const LatLng(37.583441, 126.979361),
        const LatLng(37.582506, 126.980198),
        const LatLng(37.579054, 126.979490),
        const LatLng(37.576112, 126.979061),
        const LatLng(37.576503, 126.974126),
        const LatLng(37.580959, 126.973568),
      ],
      loiteringDelay: 60 * 1000,
    ),*/
  };


  // start service
   startGeofencing() async {
    requestLocationPermission();
    setupGeofencing();
    Geofencing.instance.addRegions(_regions);
    Geofencing.instance.addGeofenceStatusChangedListener(_onGeofenceStatusChanged);
    Geofencing.instance.addGeofenceErrorCallbackListener(_onGeofenceError);

    // You can add listeners as needed.
    //Geofencing.instance.addLocationChangedListener(LocationChanged);
    //Geofencing.instance.addLocationServicesStatusChangedListener(LocationServicesStatusChanged);

    await Geofencing.instance.start(regions: _regions);
  }

  Future<String> _onGeofenceStatusChanged(GeofenceRegion geofenceRegion, GeofenceStatus geofenceStatus, Location location,
      ) async {
    final String regionId = geofenceRegion.id;
    final String statusName = geofenceStatus.name;
    print('region(id: $regionId) $statusName');
    return statusName;
  }

  void _onGeofenceError(Object error, StackTrace stackTrace) {
    print('error: $error\n$stackTrace');
  }



}