import 'package:flutter/material.dart';
import 'package:pizza_menu/menu_item.dart';
import 'package:pizza_menu/pizza_data.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pizza Menu")),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: listMenuItems(), 
              ),
            ),
          ),
          Padding (
            padding: const EdgeInsets.all(12.0),
            child: SizedBox(
            width: double.infinity, 
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(20),
                backgroundColor: Colors.yellow,
              ),
                onPressed: () {},
                 child: Text("Order now", style: TextStyle(fontSize: 18))), 
            ),
          )
        ],
      ),
    );
  }

  List<Widget> listMenuItems() {
    List<MenuItem> items = [];
    for (var pizza in pizzaData) {
      var item = MenuItem(pizza);
      items.add(item);
    }
    return items;
  }
}



