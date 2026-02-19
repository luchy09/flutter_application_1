import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/pancake_tile.dart';

class PancakeTab extends StatelessWidget {
  PancakeTab({super.key});
  final List pancakeOnSale = [
    // donutFlavor, donutPrice, donutColor, donutImagePath, donutProvider
    [
      'Pancakes de avena',
      '140',
      Colors.brown,
      "lib/images/Avena.png",
      'Vips',
    ],
    [
      'Pancakes',
      '189',
      Colors.red,
      "lib/images/Tradicionales.png",
      'Toks',
    ],
    ['Pancakes con cajeta', '195', Colors.blue, "lib/images/Con_cajeta.png", "Ihop"],
    [
      'Pancakes con mora',
      '70',
      Colors.purple,
      "lib/images/Mora.png",
      'Burger King',
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      // se encarga de acomodar los elemnetos dentro del grid
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //cantidad de columnas
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5, //el aspecto del largo y ancho
      ),

      // cantidad de elementos
      itemCount: pancakeOnSale.length,
      //lo que se va a contruir
      itemBuilder: (context, index) {
        return PancakeTile(
          pancakeFlavor: pancakeOnSale[index][0],
          pancakePrice: pancakeOnSale[index][1],
          pancakeColor: pancakeOnSale[index][2],
          pancakeImagePath: pancakeOnSale[index][3],
          pancakeProvider: pancakeOnSale[index][4],
        );
      },
    );
  }
}
