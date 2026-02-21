import 'package:flutter/material.dart';
import 'package:flutter_application_1/confirm_screen.dart';

class SelectRideScreen extends StatelessWidget {
  final String pickup;
  final String drop;

  const SelectRideScreen({super.key, required this.pickup, required this.drop});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Choose Ride"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _rideCard(context, "Bike", 150, Icons.two_wheeler),
            _rideCard(context, "Car", 300, Icons.directions_car),
            _rideCard(context, "Van", 450, Icons.airport_shuttle),
          ],
        ),
      ),
    );
  }

  Widget _rideCard(
    BuildContext context,
    String type,
    int price,
    IconData icon,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ConfirmRideScreen(
              pickup: pickup,
              drop: drop,
              rideType: type,
              price: price,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 8)],
        ),
        child: Row(
          children: [
            Icon(icon, size: 34, color: Colors.blue),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                type,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              "Rs. $price",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
