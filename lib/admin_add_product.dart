import 'package:flutter/material.dart';
import 'services/product_service.dart';

class AdminAddProduct extends StatelessWidget {
  const AdminAddProduct({super.key});
  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final imageCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Product")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(labelText: "Product Name")),
            TextField(controller: priceCtrl, decoration: InputDecoration(labelText: "Price")),
            TextField(controller: imageCtrl, decoration: InputDecoration(labelText: "Image path")),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await ProductService.addProduct(
                  nameCtrl.text,
                  double.parse(priceCtrl.text),
                  imageCtrl.text,
                );
                if (context.mounted) {
                  Navigator.pop(context);
                }
              },
              child: Text("Add Product"),
            )
          ],
        ),
      ),
    );
  }
}
