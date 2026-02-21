import 'package:flutter/material.dart';
import 'package:flutter_application_1/cart_model.dart';
import 'package:flutter_application_1/res_cart.dart';

class RestaurantMenuPage extends StatelessWidget {
  final String restaurantName;

  const RestaurantMenuPage({super.key, required this.restaurantName});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> menuItems = getMenuForRestaurant();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          restaurantName,
          style: const TextStyle(color: Colors.blueAccent),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.shopping_cart, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CartPage()),
          );
        },
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  item["image"],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),

              title: Text(
                item["name"],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("PKR ${item["price"]}"),

              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
                child: const Text("Add", style: TextStyle(color: Colors.white)),
                onPressed: () {
                  cartItems.add(
                    CartItem(
                      name: item["name"],
                      price: item["price"],
                      image: item["image"],
                    ),
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.blueAccent,
                      content: Text(
                        "${item["name"]} added to cart",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  List<Map<String, dynamic>> getMenuForRestaurant() {
    if (restaurantName.toLowerCase().contains("burger")) {
      return [
        {"name": "Classic Burger", "price": 550, "image": "assets/logo7.png"},
        {"name": "Cheese Burger", "price": 620, "image": "assets/logo8.jpg"},
        {"name": "Grilled Burger", "price": 750, "image": "assets/logo11.jpg"},
      ];
    } else if (restaurantName.toLowerCase().contains("pizza")) {
      return [
        {"name": "Pepperoni Pizza", "price": 950, "image": "assets/logo13.jpg"},
        {"name": "Tikka Pizza", "price": 1150, "image": "assets/logo14.jpg"},
      ];
    } else {
      return [
        {
          "name": "Chicken Chowmein",
          "price": 780,
          "image": "assets/logo16.jpg",
        },
        {"name": "Fried Rice", "price": 720, "image": "assets/logo17.jpg"},
      ];
    }
  }
}
