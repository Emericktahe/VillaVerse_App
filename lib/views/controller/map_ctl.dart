import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapCtl {
  LatLng userLocation = const LatLng(40.7128, -74.0060);
  final List<Marker> markers = [
    Marker(
      point: const LatLng(40.711, -74.007),
      width: 50,
      height: 50,
      child: const CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(Icons.person, color: Colors.blue),
      ),
    ),
    Marker(
      point: const LatLng(40.713, -74.005),
      width: 50,
      height: 50,
      child: const CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(Icons.person, color: Colors.blue),
      ),
    ),
  ];

  void updateLocation(LatLng newLocation) {
    userLocation = newLocation;
  }

}
