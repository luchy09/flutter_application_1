import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/my_tab.dart';

import '../tab/burger_tab.dart';
import '../tab/donut_tab.dart';
import '../tab/pancake_tab.dart';
import '../tab/pizza_tab.dart';
import '../tab/smoothie_tab.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _MyHomePage();
}



class _MyHomePage extends State<HomePage> {
  //late TabController _tabController;
  List<Widget> myTabs = [
  const MyTab(iconPath: 'lib/icons/donut.png', iconName: 'Donut'),
  const MyTab(iconPath: 'lib/icons/burger.png', iconName: 'Burger'),
  const MyTab(iconPath: 'lib/icons/smoothie.png', iconName: 'Smoothie'),
  const MyTab(iconPath: 'lib/icons/pancakes.png', iconName: 'Pancake'),
  const MyTab(iconPath: 'lib/icons/pizza.png', iconName: 'Pizza'),
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: myTabs.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: Icon(Icons.menu, color: Colors.grey[800]),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: Icon(Icons.person, color: Colors.grey[800]),
            ),
          ],
        ),
        body: Column(
          children: [
            // 1. Texto Principal
            Padding(
              padding: const EdgeInsets.only(left: 24.0),
              child: Row(
                children: [
                  const Text('I want to ', style: TextStyle(fontSize: 24)),
                  const Text(
                    'Eat',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 2. Pestañas
            TabBar(
              tabs: myTabs,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.grey,
            ),
            Expanded(child: TabBarView(
              //controller:_tabController, 
              children:
                [DonutTab (), 
                BurgerTab(),
                SmoothieTab(), 
                PancakeTab(), 
                PizzaTab()])
            ),
            // 4. Carrito
            Container(
              color: Colors.white,
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(padding: EdgeInsets.only(left: 16),
                  child: Column(
                    //alinea a la izquiera(horizontalmente)
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('2 Items | \$45',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,

                      ),),
                      Text(
                        'Delivery Charges Included',
                        style: TextStyle(fontSize: 12),
                      )
                    ],
                  ),
                  
                  ),
                  ElevatedButton(onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[400],
                  ),
                  child: Text('View Cart',
                  style: TextStyle(fontWeight: FontWeight.bold,
                  color: Colors.white),),
                  )
                ],
              ),
            )

            
          ],
        ),
      ),
    );
  }
}
