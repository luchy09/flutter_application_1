import 'package:flutter/material.dart';

class MyTab extends StatelessWidget {
  final String iconPath;
  final String iconName;

  const MyTab({super.key, required this.iconPath, required this.iconName});

  @override
  Widget build(BuildContext context) {
    return Tab(
      //Tamaño de la pestaña
      height: 80,
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(4.0),
        decoration: BoxDecoration(
          color: Colors.grey[200], // Fondo gris claro
          borderRadius: BorderRadius.circular(16),
        ), 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Imagen del icono
            Image.asset(
              iconPath,
              color: Colors.grey[600],
            ), //Texto del icono
            const SizedBox(height: 8),
            Text(
              iconName,
              style: const TextStyle(fontSize: 8, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
