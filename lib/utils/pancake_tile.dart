import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Importar Provider
import '../models/cart_model.dart';
class PancakeTile extends StatelessWidget {
  final String pancakeFlavor;
  final String pancakePrice;
  final dynamic pancakeColor;
  final String pancakeImagePath;
  final String pancakeProvider;

  const PancakeTile({super.key, 
  required this.pancakeFlavor, 
  required this.pancakePrice, 
  required this.pancakeColor, 
  required this.pancakeImagePath, 
  required this.pancakeProvider});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: pancakeColor[100],
          //bordes redondeados
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            //etiqueta del precio
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 18,
                  ),
                  decoration: BoxDecoration(
                    color: pancakeColor[200],
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    ),
                  ),
                  child: Text(
                    '\$$pancakePrice',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: pancakeColor[800],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
              child: Image.asset(pancakeImagePath),
            ),
            Text(
              pancakeFlavor,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 4),
            Text(pancakeProvider, style: TextStyle(color: Colors.grey[600])),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.favorite_border, color: Colors.pink[400]),
                  GestureDetector(
                    onTap: () {
                      // Agregar al carrito
                      Provider.of<CartModel>(context, listen: false).addItem(
                        CartItem(
                          id: pancakeFlavor, 
                          name: pancakeFlavor,
                          price: double.parse(pancakePrice), 
                          imagePath: pancakeImagePath,
                          color: pancakeColor,
                        )
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$pancakeFlavor agregado al carrito'), duration: Duration(seconds: 1)),
                      );
                    },
                    child: Text(
                      "Add", 
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                  ),
                     //subrayado
              )],
              ),
            ),
          ],
        ),
      ),
    );
  }
}