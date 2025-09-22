import 'package:flutter/material.dart';
import '../data/dummy_restaurants.dart';
import '../widgets/restaurant_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Restaurantes"),
        backgroundColor: Colors.deepOrange,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: dummyRestaurants.length,
        itemBuilder: (ctx, i) {
          final restaurant = dummyRestaurants[i];
          return RestaurantCard(
            restaurant: restaurant,
            onTap: () {
            },
          );
        },
      ),
    );
  }
}
