import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Importar Provider
import '../models/cart_model.dart';
class BurgerTile extends StatelessWidget {
  final String burgerFlavor;
  final String burgerPrice;
  final dynamic burgerColor;
  final String burgerImagePath;
  final String burgerProvider;

  const BurgerTile({super.key, 
  required this.burgerFlavor, 
  required this.burgerPrice, 
  required this.burgerColor, 
  required this.burgerImagePath, 
  required this.burgerProvider});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: burgerColor[100],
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
                    color: burgerColor[200],
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    ),
                  ),
                  child: Text(
                    '\$$burgerPrice',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: burgerColor[800],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
              child: Image.asset(burgerImagePath),
            ),
            Text(
              burgerFlavor,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 4),
            Text(burgerProvider, style: TextStyle(color: Colors.grey[600])),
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
                          id: burgerFlavor,
                          name: burgerFlavor,
                          price: double.parse(burgerPrice),
                          imagePath: burgerImagePath,
                          color: burgerColor,
                        )
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$burgerFlavor agregado al carrito'), duration: Duration(seconds: 1)),
                      );
                    },
                    child: Text(
                      "Add", 
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                  ), //subrayado
              )],
              ),
            ),
          ],
        ),
      ),
    );
  }
}