import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/smoothie_tile.dart';

class SmoothieTab extends StatelessWidget {
  SmoothieTab({super.key});
  final List smoothieOnSale = [
    // donutFlavor, donutPrice, donutColor, donutImagePath, donutProvider
    ['Smoothie de fresa', '100', Colors.brown, "lib/images/fresa.png", 'Starbucks'],
    [
      'Smoothie de zanahoria',
      '99',
      Colors.red,
      "lib/images/carrot.png",
      'Krispy Kreme',
    ],
    [
      'Matcha',
      '95',
      Colors.blue,
      "lib/images/matha.png",
      "Dunkin' Donuts",
    ],
    [
      'Smoothie de platano',
      '60',
      Colors.purple,
      "lib/images/banana.png",
      'Oxxo',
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
      itemCount: smoothieOnSale.length,
      //lo que se va a contruir
      itemBuilder:(context,index){
      return SmoothieTile(
        smoothieFlavor: smoothieOnSale[index][0],
        smoothiePrice: smoothieOnSale[index][1],
        smoothieColor: smoothieOnSale[index][2],
        smoothieImagePath: smoothieOnSale[index][3],
        smoothieProvider: smoothieOnSale[index][4],  
      );
  },);
  }
  }

