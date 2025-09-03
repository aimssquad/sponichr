

import 'package:flutter/cupertino.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:swc/utils/logger.dart';

class LocationService {
  // Get Current Location
  static Future<Position> getCurrentLocation() async {
    try {
      if(await isLocationEnabled()){
        debugPrint("location Enabled: >>>>>>>>>>>>");
        return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      }
      else{
        debugPrint("locaction disbled: >>>>>>>>>>>>>>>>");
          await requestPermission();
          return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      }

    } catch (e) {
      CustomLogger.error(e);
      rethrow;
    }
  }

  // get current location address
  static Future<String>? getCurrentLocationAddress()async{
    Position position=await getCurrentLocation();
    List<Placemark> placemark = await placemarkFromCoordinates(position.latitude,position.longitude);
    print('${placemark.first.name}, ${placemark.first.street}, ${placemark.first.thoroughfare}, ${placemark.first.subLocality}, ${placemark.first.subAdministrativeArea}, ${placemark.first.postalCode}');
    String country= placemark.first.country!;
    String state= placemark.first.administrativeArea!;
    String sub_admini_area= placemark.first.subAdministrativeArea!;//presidency Division
    String locality= placemark.first.locality!;//kolkata
    String sub_locality= placemark.first.subLocality!;//koikhali
    String street= placemark.first.street!;//doshodrone khelar math road
    String thoroughfare=placemark.first.thoroughfare!;
    String name=placemark.first.name!;
    String postal_code= placemark.first.postalCode!;//700052/
    return
    '$name, $street, $thoroughfare, $locality, $sub_locality, $sub_admini_area, $postal_code, $state, $country';

  }

  // Check if Location is Enabled
  static Future<bool> isLocationEnabled() async {
    await requestPermission();
    try {
      return await Geolocator.isLocationServiceEnabled();
    } catch (e) {
      CustomLogger.error(e);
      rethrow;
    }
  }

  static Future<LocationPermission> requestPermission() =>
      GeolocatorPlatform.instance.requestPermission();

  // Get Distance between two points
  static double getDistanceBetweenTwoPoints(LatLng start, LatLng end) {
    return Geolocator.distanceBetween(start.latitude, start.longitude, end.latitude, end.longitude).abs().truncateToDouble();
  }

  // Get Location Status Stream
  static Stream<ServiceStatus> getLocationStatusStream() {
    return Geolocator.getServiceStatusStream();
  }
}
