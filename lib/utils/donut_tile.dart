import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Importar Provider
import '../models/cart_model.dart';

class DonutTile extends StatelessWidget {

  final String donutFlavor;
  final String donutPrice;
  final dynamic donutColor;
  final String donutImagePath;
  final String donutProvider;

  const DonutTile({super.key, 
  required this.donutFlavor, 
  required this.donutPrice, 
  required this.donutColor, 
  required this.donutImagePath, 
  required this.donutProvider});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: donutColor[100],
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
                    horizontal: 18
                  ),
                  decoration: BoxDecoration(
                    color: donutColor[200],
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    )
                  ),
                  child: Text('\$$donutPrice',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: donutColor[800],
                  )
                ))
                
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 24
              ),
              child: Image.asset(donutImagePath),
              ),
            Text(
              donutFlavor,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              donutProvider,
              style: TextStyle(
                color: Colors.grey[600]
              ),),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    Icons.favorite_border,
                    color: Colors.pink[400],
                  ),
                  GestureDetector(
                    onTap: () {
                      // Agregar al carrito
                      Provider.of<CartModel>(context, listen: false).addItem(
                        CartItem(
                          id: donutFlavor, 
                          name: donutFlavor,
                          price: double.parse(donutPrice), 
                          imagePath: donutImagePath,
                          color: donutColor,
                        )
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$donutFlavor agregado al carrito'), duration: Duration(seconds: 1)),
                      );
                    },
                    child: Text(
                      "Add", 
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                  )//subrayado
              )],
              ),
            )
          ],
        ),
      ),
    );
  }
}