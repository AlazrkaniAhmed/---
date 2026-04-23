import 'package:flutter/material.dart';
import '../models/laptop.dart';

class CartScreen extends StatelessWidget {
  final List<Laptop> cartItems;
  CartScreen({required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("سلة المشتريات")),
      body: cartItems.isEmpty 
          ? Center(child: Text("السلة فارغة", style: TextStyle(fontSize: 20)))
          : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(cartItems[index].name),
                  trailing: Text("${cartItems[index].price} ر.س"),
                );
              },
            ),
    );
  }
}