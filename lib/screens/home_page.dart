import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyHomePage();
}

class _MyHomePage extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(
      backgroundColor: Colors.transparent,
      leading: Icon(Icons.menu, color: Colors.grey[800]),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 24.0),
          child: Icon(Icons.person, color: Colors.grey[800]),
        )
      ],
    ),
    body: Column(
      //1Texto Principal

      //2Pestañas

      //3Contenido
      
      //4Carrito
    ),
    );
  }
}