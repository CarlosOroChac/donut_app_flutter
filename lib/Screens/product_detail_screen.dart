// lib/screens/product_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:donut_app/Models/product_model.dart';
import 'package:donut_app/providers/cart_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  // This screen receives a Product object to display.
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name), // Show product name in the app bar
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Display the product image
            Image.asset(
              product.imagePath,
              height: 250,
              width: 250,
            ),
            const SizedBox(height: 30),

            // Display the product name
            Text(
              product.name,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            // Display the product price
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 24,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 40),

            // Button to add the product to the cart
            ElevatedButton.icon(
              icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
              label: const Text(
                'Add to cart 🛒',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                // Use the same logic to add to cart
                Provider.of<CartProvider>(context, listen: false).add(product);

                // Show a confirmation message
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.name} fue añadido al carrito!'),
                    duration: const Duration(seconds: 1),
                  ),
                );
                
                // Optional: go back to the previous screen after adding
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}