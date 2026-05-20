import 'package:flutter/material.dart';
import '../models/product.dart';

class AdminAddProductPage extends StatefulWidget {
  const AdminAddProductPage({super.key});

  @override
  State<AdminAddProductPage> createState() => _AdminAddProductPageState();
}

class _AdminAddProductPageState extends State<AdminAddProductPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController imageController = TextEditingController();

  final List<Product> adminProducts = [];

  void addProduct() {
    if (nameController.text.isEmpty ||
        priceController.text.isEmpty ||
        imageController.text.isEmpty) {
      return;
    }

    setState(() {
      adminProducts.add(
        Product(
          name: nameController.text,
          price: double.parse(priceController.text),
          image: imageController.text,
        ),
      );
    });

    nameController.clear();
    priceController.clear();
    imageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin – Add Product')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Product Name'),
            ),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Price'),
            ),
            TextField(
              controller: imageController,
              decoration:
                  const InputDecoration(labelText: 'Image path (assets/images/...)'),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: addProduct,
              child: const Text('Add Product'),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const Text(
              'Products Added',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: adminProducts.length,
                itemBuilder: (context, index) {
                  final product = adminProducts[index];
                  return ListTile(
                    leading: Image.asset(
                      product.image,
                      width: 40,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.image_not_supported),
                    ),
                    title: Text(product.name),
                    trailing: Text('R ${product.price.toStringAsFixed(2)}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
