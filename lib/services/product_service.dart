import 'package:cloud_firestore/cloud_firestore.dart';

class ProductService {
  static final collection =
      FirebaseFirestore.instance.collection('products');

  static Stream<QuerySnapshot> getProducts() {
    return collection.snapshots();
  }

  static Future addProduct(String name, double price, String image) {
    return collection.add({
      'name': name,
      'price': price,
      'image': image,
    });
  }
}
