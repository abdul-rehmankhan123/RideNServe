import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class RidePage extends StatefulWidget {
  const RidePage({super.key});

  @override
  State<RidePage> createState() => _RidePageState();
}

class _RidePageState extends State<RidePage> {
  LatLng currentLocation = LatLng(33.6844, 73.0479);

  final TextEditingController fromController = TextEditingController();
  final TextEditingController toController = TextEditingController();

  List<dynamic> suggestions = [];
  bool isFromActive = false;
  bool isToActive = false;

  // GPS LOCATION
  Future<void> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) return;

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      currentLocation = LatLng(position.latitude, position.longitude);
      fromController.text = "Current Location";
    });
  }

  // SEARCH LOCATIONS
  Future<void> searchPlaces(String query) async {
    if (query.isEmpty) {
      setState(() => suggestions.clear());
      return;
    }

    final url = Uri.parse(
      "https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=6",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      setState(() {
        suggestions = jsonDecode(response.body);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // MAP
          FlutterMap(
            options: MapOptions(
              initialCenter: currentLocation,
              initialZoom: 15,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    "https://cartodb-basemaps-a.global.ssl.fastly.net/light_all/{z}/{x}/{y}.png",
                userAgentPackageName: 'ride.app',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    width: 50,
                    height: 50,
                    point: currentLocation,
                    child: Icon(
                      Icons.location_pin,
                      color: Colors.red,
                      size: 40,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // TOP PANEL
          Positioned(
            top: 40,
            left: 12,
            right: 12,
            child: Material(
              borderRadius: BorderRadius.circular(16),
              elevation: 6,
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // FROM FIELD
                    TextField(
                      controller: fromController,
                      onTap: () {
                        setState(() {
                          isFromActive = true;
                          isToActive = false;
                        });
                      },
                      onChanged: searchPlaces,
                      decoration: InputDecoration(
                        hintText: "Where From?",
                        prefixIcon: Icon(Icons.my_location),
                        border: InputBorder.none,
                      ),
                    ),

                    Divider(),

                    // TO FIELD
                    TextField(
                      controller: toController,
                      onTap: () {
                        setState(() {
                          isToActive = true;
                          isFromActive = false;
                        });
                      },
                      onChanged: searchPlaces,
                      decoration: InputDecoration(
                        hintText: "Where To?",
                        prefixIcon: Icon(Icons.location_on),
                        border: InputBorder.none,
                      ),
                    ),

                    // SUGGESTIONS LIST
                    if (suggestions.isNotEmpty)
                      Container(
                        height: 180,
                        margin: EdgeInsets.only(top: 6),
                        child: ListView.builder(
                          itemCount: suggestions.length,
                          itemBuilder: (context, index) {
                            final place = suggestions[index];
                            return ListTile(
                              title: Text(place['display_name']),
                              onTap: () {
                                setState(() {
                                  if (isFromActive) {
                                    fromController.text = place['display_name'];
                                  } else {
                                    toController.text = place['display_name'];
                                  }
                                  suggestions.clear();
                                });
                              },
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // CURRENT LOCATION BUTTON
          Positioned(
            bottom: 25,
            right: 20,
            child: FloatingActionButton(
              onPressed: getCurrentLocation,
              backgroundColor: Colors.black,
              child: Icon(Icons.gps_fixed, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
