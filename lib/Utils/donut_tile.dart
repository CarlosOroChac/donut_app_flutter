// lib/Utils/donut_tile.dart

// ignore_for_file: unused_import

import 'package:donut_app/Screens/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:donut_app/providers/cart_provider.dart';
import 'package:donut_app/Models/product_model.dart';

class DonutTile extends StatelessWidget {
  // Properties for the donut details.
  final String donutFlavor;
  final double donutPrice;
  // NEW: Changed type from 'dynamic' to 'MaterialColor' for consistency.
  final MaterialColor donutColor;
  final String imageName;

  final double borderRadius = 12;

  const DonutTile(
      {super.key,
      required this.donutFlavor,
      required this.donutPrice,
      required this.donutColor,
      required this.imageName});

  @override
  Widget build(BuildContext context) {
    // --- LÓGICA DE COLORES SIMPLIFICADA ---
    // Uses a light shade for the main background.
    final Color backgroundColor = donutColor[50]!;
    // Uses a slightly darker shade for the price background.
    final Color priceBackgroundColor = donutColor[100]!;
    // Uses a dark shade for the price text to ensure contrast.
    final Color priceTextColor = donutColor[800]!;
    // --- FIN DE LA LÓGICA ---

    //Gesture detector that allows checking the details of a product
    return GestureDetector(
      onTap: () {
        // ... (Tu lógica onTap se queda igual)
        final product = Product(
          name: donutFlavor,
          price: donutPrice,
          imagePath: imageName,
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(), // Disables scrolling by user
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: priceBackgroundColor,
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          )),
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        '\$${donutPrice.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: priceTextColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 36.0, vertical: 12),
                  child: Image.asset(imageName),
                ),
                Text(
                  donutFlavor,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Donuts',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.favorite,
                        color: Colors.pink[400],
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.add,
                          color: Colors.grey[800],
                        ),
                        onPressed: () {
                          // ... (tu lógica de onPressed se queda igual)
                           final product = Product(
                            name: donutFlavor,
                            price: donutPrice,
                            imagePath: imageName,
                          );
                          Provider.of<CartProvider>(context, listen: false).add(product);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('$donutFlavor added to cart!'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}