import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/burger_tile.dart';

class BurgerTab extends StatelessWidget {
  BurgerTab({super.key});

  final List burgerOnSale = [
    [
      'Combo 1',
      '100',
      Colors.brown,
      "lib/images/Burger_combo1.png",
      'Burger King',
    ],
    [
      'Combo 2',
      '89',
      Colors.red,
      "lib/images/Burger_combo2.png",
      'Mcdonalds',
    ],
    [
      'Hamburguesa de sirloin',
      '95',
      Colors.blue,
      "lib/images/Burger_sirloin.png",
      "Carls jr",
    ],
    ['Hamburguesa spciy', '70', Colors.purple, "lib/images/Burger_spicy.png", 'Wendys'],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      // se encarga de acomodar los elemnetos dentro del grid
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //cantidad de columnas
        crossAxisCount: 2,
        childAspectRatio : 1/1.5, //el aspecto del largo y ancho
        
        ),
        
      // cantidad de elementos
      itemCount: burgerOnSale.length,
      //lo que se va a contruir
      itemBuilder:(context,index){
      return BurgerTile(
        burgerFlavor: burgerOnSale[index][0],
        burgerPrice: burgerOnSale[index][1],
        burgerColor: burgerOnSale[index][2],
        burgerImagePath: burgerOnSale[index][3],
        burgerProvider: burgerOnSale[index][4],  
      );
  },);
  }
}
