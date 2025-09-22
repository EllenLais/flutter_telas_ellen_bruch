import 'package:flutter/material.dart';
import '../data/dummy_products.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onAdd;
  final bool showPriceOnly;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAdd,
    this.showPriceOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            product.imageUrl,
            width: 70,
            height: 70,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.local_pizza, size: 50, color: Colors.grey),
          ),
        ),
        title: Text(
          product.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange.shade700,
            fontSize: 16,
          ),
        ),
        subtitle: showPriceOnly
            ? Text(
                "R\$ ${product.price.toStringAsFixed(2)}",
                style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.bold),
              )
            : Text(
                product.description,
                style: const TextStyle(fontSize: 12),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
        trailing: showPriceOnly
            ? null
            : IconButton(
                icon: Icon(Icons.add_shopping_cart,
                    color: Colors.deepOrange.shade400),
                onPressed: onAdd,
              ),
      ),
    );
  }
}
