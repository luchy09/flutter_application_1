import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Importar Provider
import '../models/cart_model.dart';
class SmoothieTile extends StatelessWidget {
  final String smoothieFlavor;
  final String smoothiePrice;
  final dynamic smoothieColor;
  final String smoothieImagePath;
  final String smoothieProvider;

  const SmoothieTile({super.key, 
  required this.smoothieFlavor, 
  required this.smoothiePrice, 
  required this.smoothieColor, 
  required this.smoothieImagePath, 
  required this.smoothieProvider});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: smoothieColor[100],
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
                    vertical: 4,
                    horizontal: 24,
                  ),
                  decoration: BoxDecoration(
                    color: smoothieColor[200],
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    ),
                  ),
                  child: Text(
                    '\$$smoothiePrice',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: smoothieColor[800],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
              child: Image.asset(smoothieImagePath),
            ),
            Text(
              smoothieFlavor,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 4),
            Text(smoothieProvider, style: TextStyle(color: Colors.grey[600])),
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
                          id: smoothieFlavor, 
                          name: smoothieFlavor,
                          price: double.parse(smoothiePrice), 
                          imagePath: smoothieImagePath,
                          color: smoothieColor,
                        )
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$smoothieFlavor agregado al carrito'), duration: Duration(seconds: 1)),
                      );
                    },
                    child: Text(
                      "Add", 
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                  )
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