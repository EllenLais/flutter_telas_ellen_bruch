import 'package:flutter/material.dart';
import '../data/dummy_restaurants.dart';
import '../data/dummy_products.dart';
import '../widgets/custom_button.dart';
import '../widgets/product_card.dart';

class RestaurantDetailScreen extends StatelessWidget {
  const RestaurantDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final restaurant = dummyRestaurants.firstWhere(
      (r) => r.name.toLowerCase() == 'pizzaria napolli',
      orElse: () => dummyRestaurants.first,
    );

    final restaurantProducts = dummyProducts
        .where((p) => p.restaurantId == restaurant.id)
        .toList();

    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: Text(restaurant.name),
        backgroundColor: Colors.deepOrange,
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(restaurant.imageUrl),
              ),
              const SizedBox(height: 12),
              Text(
                restaurant.name,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                restaurant.description,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: const [
                        Icon(Icons.phone, color: Colors.deepOrange),
                        SizedBox(height: 4),
                        Text('(99) 99999-9999', textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      children: const [
                        Icon(Icons.location_on, color: Colors.deepOrange),
                        SizedBox(height: 4),
                        Text('Rua Exemplo, 123', textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: CustomButton(
                      text: "Ligar",
                      onPressed: () {
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomButton(
                      text: "Ver no mapa",
                      onPressed: () {
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = constraints.maxWidth < 600 ? 1 : 2;

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: restaurantProducts.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 3,
                    ),
                    itemBuilder: (ctx, index) {
                      final product = restaurantProducts[index];
                      return ProductCard(
                        product: product,
                        onAdd: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${product.name} adicionada ao carrinho!")),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
