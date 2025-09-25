// lib/Utils/Donut_Tab.dart

import 'package:donut_app/Utils/donut_tile.dart';
import 'package:flutter/material.dart';

class DonutTab extends StatelessWidget {
  // List of donuts
  final List donutsOnSale = [
    // [donutFlavor, donutPrice, donutColor, imageName]
    ["Strawberry", 25.0, Colors.pink, "assets/images/donut.png"],
    ["Triple Chocolate", 28.0, Colors.brown, "assets/images/donut2.png"],
    ["Chocolate", 25.0, Colors.brown, "assets/images/donut3.png"],
    ["Vanilla", 25.0, Colors.yellow, "assets/images/donut4.png"],
    ["Caramel", 28.0, Colors.orange, "assets/images/donut5.png"],
    ["Mint-Choco", 28.0, Colors.teal, "assets/images/donut6.png"],
    ["Glazed", 26.0, Colors.brown, "assets/images/donut7.png"],
    ["Cinnamon", 28.0, Colors.brown, "assets/images/donut8.png"],
    ["Birthday Cake", 28.0, Colors.blue, "assets/images/donut9.png"],
    ["Strawberry Swirl", 28.0, Colors.pink, "assets/images/donut10.png"],
  ];

  DonutTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        itemCount: donutsOnSale.length,
        padding: const EdgeInsets.all(12.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 1 / 1.5),
        itemBuilder: (context, index) {
          return DonutTile(
            donutFlavor: donutsOnSale[index][0],
            donutPrice: donutsOnSale[index][1],
            donutColor: donutsOnSale[index][2],
            imageName: donutsOnSale[index][3],
          );
        });
  }
}