import 'package:flutter/material.dart';
import '../models/laptop.dart';
import 'cart_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Laptop> laptops = [
    Laptop(name: "MacBook Pro", description: "معالج M3", price: 7999),
    Laptop(name: "Dell XPS", description: "شاشة 4K", price: 6500),
    Laptop(name: "HP Spectre", description: "نحيف جداً", price: 5400),
  ];

  static List<Laptop> cartItems = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("متجر اللابتوبات", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => CartScreen(cartItems: cartItems))),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: laptops.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Colors.blue.shade100, child: Icon(Icons.laptop, color: Colors.blueAccent)),
              title: Text(laptops[index].name, style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${laptops[index].price} ر.س"),
              trailing: IconButton(
                icon: Icon(Icons.add_circle, color: Colors.blueAccent),
                onPressed: () {
                  cartItems.add(laptops[index]);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("تم إضافة ${laptops[index].name} للسلة")));
                },
              ),
            ),
          );
        },
      ),
    );
  }
}