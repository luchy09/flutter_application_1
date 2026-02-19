import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/pizza_tile.dart';

class PizzaTab extends StatelessWidget {
  PizzaTab({super.key});

  final List pizzaOnSale = [
    // donutFlavor, donutPrice, donutColor, donutImagePath, donutProvider
    [
      'Pizza mix',
      '180',
      Colors.brown,
      "lib/images/pizza_mix.png",
      'Pizza Hot',
    ],
    [
      'Pizza de championes',
      '129',
      Colors.red,
      "lib/images/pizza_mushroom.png",
      'Dominos',
    ],
    [
      'Pizza de peperoni',
      '99',
      Colors.blue,
      "lib/images/pizza_peperoni.png",
      "little ceasars",
    ],
    [
      'Pizza de queso',
      '140',
      Colors.purple,
      "lib/images/pizza_queso.png",
      'Baleros',
    ],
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
      itemCount: pizzaOnSale.length,
      //lo que se va a contruir
      itemBuilder:(context,index){
      return PizzaTile(
        pizzaFlavor: pizzaOnSale[index][0],
        pizzaPrice: pizzaOnSale[index][1],
        pizzaColor: pizzaOnSale[index][2],
        pizzaImagePath: pizzaOnSale[index][3],
        pizzaProvider: pizzaOnSale[index][4],  
      );
  },);
  }
}

