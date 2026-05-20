import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'models/cart.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String paymentMethod = "Card";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Checkout")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(labelText: "Full Name"),
            ),
            TextField(
              decoration: InputDecoration(labelText: "Address"),
            ),
            TextField(
              decoration: InputDecoration(labelText: "Phone Number"),
            ),

            SizedBox(height: 20),

            DropdownButtonFormField<String>(
              initialValue: paymentMethod,
              items: [
                DropdownMenuItem(value: "Card", child: Text("Card")),
                DropdownMenuItem(value: "PayPal", child: Text("PayPal")),
                DropdownMenuItem(value: "Payfast", child: Text("Payfast")),
                DropdownMenuItem(value: "EFT", child: Text("EFT / Bank Transfer")),
              ],
              onChanged: (value) {
                setState(() {
                  paymentMethod = value.toString();
                });
              },
              decoration: InputDecoration(labelText: "Payment Method"),
            ),

            SizedBox(height: 30),

            Text(
              "Total: R\\${Cart.total()}",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                final url = Uri.parse(
                  "https://sandbox.payfast.co.za/eng/process?merchant_id=10000100&merchant_key=46f0cd694581a&amount=${Cart.total()}&item_name=KultureShopOrder"
                );
                
                await launchUrl(url, mode: LaunchMode.externalApplication);
              },
              child: Text("Place Order"),
            )
          ],
        ),
      ),
    );
  }
}
