import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Importar Provider
import '../models/cart_model.dart';
class PizzaTile extends StatelessWidget {
  final String pizzaFlavor;
  final String pizzaPrice;
  final dynamic pizzaColor;
  final String pizzaImagePath;
  final String pizzaProvider;

  const PizzaTile({super.key, 
  required this.pizzaFlavor, 
  required this.pizzaPrice, 
  required this.pizzaColor, 
  required this.pizzaImagePath, 
  required this.pizzaProvider});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: pizzaColor[100],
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
                    color: pizzaColor[200],
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    )
                  ),
                  child: Text('\$$pizzaPrice',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: pizzaColor[800],
                  )
                ))
                
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 24
              ),
              child: Image.asset(pizzaImagePath),
              ),
            Text(
              pizzaFlavor,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              pizzaProvider,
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
                          id: pizzaFlavor, // Usamos el nombre como ID por simplicidad
                          name: pizzaFlavor,
                          price: double.parse(pizzaPrice), // Convertimos tu string a número
                          imagePath: pizzaImagePath,
                          color: pizzaColor,
                        )
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$pizzaFlavor agregado al carrito'), duration: Duration(seconds: 1)),
                      );
                    },
                    child: Text(
                      "Add", 
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                  ) //subrayado
              )],
              ),
            )
          ],
        ),
      ),
    );
  }
  }
