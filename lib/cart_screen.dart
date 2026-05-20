import 'package:flutter/material.dart';
import 'models/cart.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Your Cart")),
      body: Column(
        children: [
          Expanded(
            child: Cart.items.isEmpty
                ? Center(child: Text("Cart is empty"))
                : ListView.builder(
                    itemCount: Cart.items.length,
                    itemBuilder: (context, index) {
                      final item = Cart.items[index];

                      return ListTile(
                        leading: Image.asset(item.image, width: 50),
                        title: Text(item.name),
                        subtitle: Text("R${item.price}"),
                        trailing: IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            setState(() {
                              Cart.remove(item);
                            });
                          },
                        ),
                      );
                    },
                  ),
          ),

          Container(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  "Total: R\${Cart.total()}",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CheckoutScreen()),
                    );
                  },
                  child: Text("Checkout"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
