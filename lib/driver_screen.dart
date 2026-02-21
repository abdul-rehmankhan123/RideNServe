import 'package:flutter/material.dart';

class DriverFoundScreen extends StatelessWidget {
  const DriverFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Driver Found")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.person, size: 80),
            SizedBox(height: 12),
            Text("Driver: Ali Khan"),
            Text("Vehicle: Honda 125"),
            Text("Rating: ⭐ 4.8"),
            SizedBox(height: 10),
            Text("Driver is on the way 🚗"),
          ],
        ),
      ),
    );
  }
}
