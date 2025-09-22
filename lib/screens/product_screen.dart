import 'package:flutter/material.dart';
import '../data/dummy_products.dart';
import '../widgets/product_card.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productsNapoli = dummyProducts.where(
      (p) => p.restaurantId == 'r1',
    ).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Produtos - Pizzaria Napoli"),
        backgroundColor: Colors.deepOrange,
        leading: const BackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: productsNapoli.length,
          itemBuilder: (ctx, index) {
            final product = productsNapoli[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ProductCard(
                product: product,
                onAdd: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${product.name} adicionada ao carrinho!")),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
