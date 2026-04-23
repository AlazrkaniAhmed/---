import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final String laptopName;
  final List<String> cart;

  const DetailsScreen({
    super.key,
    required this.laptopName,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(laptopName)),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            cart.add(laptopName);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("تمت الإضافة للسلة")));
          },
          child: Text("أضف للطلب"),
        ),
      ),
    );
  }
}
