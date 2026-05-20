import 'package:flutter/material.dart';
import 'models/cart.dart';

class OrderSuccess extends StatelessWidget {
  const OrderSuccess({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Order Confirmed")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 100),
            SizedBox(height: 20),
            Text(
              "Thank you for your order!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text("Your order is being processed."),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Cart.items.clear();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: Text("Back to Shop"),
            )
          ],
        ),
      ),
    );
  }
}
