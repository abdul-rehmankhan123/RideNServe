import 'package:flutter/material.dart';
import 'package:flutter_application_1/chatscreen.dart';
import 'package:flutter_application_1/profile.dart';
import 'package:flutter_application_1/res_cart.dart';
import 'package:flutter_application_1/restaurant_delivery.dart';
import 'package:flutter_application_1/ride_page.dart';

// MAIN HOME SCREEN
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    const HomeBody(),
    CartPage(),
    ChatScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        title: const Center(
          child: Text(
            "RideNServe",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),

      // BODY SWITCHES BASED ON BOTTOM NAV
      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Orders",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

//
// HOME BODY UI
//
class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // BOOK A RIDE CARD
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RidePage()),
                );
              },
              child: _serviceCard(
                title: "Book a Ride",
                subtitle: "Negotiate your fare",
                image: "assets/logo4.png",
                bgColor: const Color(0xFFFFE7C4),
                textColor: Colors.orange,
              ),
            ),

            const SizedBox(height: 14),

            // RESTAURANT DELIVERY CARD
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RestaurantDeliveryPage()),
                );
              },
              child: _serviceCard(
                title: "Restaurant Delivery",
                subtitle: "Deliver food with drivers",
                image: "assets/logo3.png",
                bgColor: const Color(0xFFD6ECFF),
                textColor: Colors.blue,
              ),
            ),

            const SizedBox(height: 20),

            // LOCATION BOX
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(color: Colors.grey.shade200, blurRadius: 8),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: const [
                      Icon(Icons.location_on, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        "Current Location",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),

                  const Divider(height: 18),

                  Row(
                    children: const [
                      Icon(Icons.timer, color: Colors.orange),
                      SizedBox(width: 8),
                      Text("Estimated Time: "),
                      Text(
                        "15 mins",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//
// SERVICE CARD UI
//
Widget _serviceCard({
  required String title,
  required String subtitle,
  required String image,
  required Color bgColor,
  required Color textColor,
}) {
  return Container(
    height: 120,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 6),
              Text(subtitle, style: TextStyle(color: Colors.grey.shade700)),
            ],
          ),
        ),
        Image.asset(image, width: 80),
      ],
    ),
  );
}

//
// CHAT PAGE (Fallback if needed)
class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Chat Page", style: TextStyle(fontSize: 18)),
    );
  }
}
