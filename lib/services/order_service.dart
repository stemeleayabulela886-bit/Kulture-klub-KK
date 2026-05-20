import 'package:cloud_firestore/cloud_firestore.dart';

class OrderService {
  static final collection =
      FirebaseFirestore.instance.collection('orders');

  static Future saveOrder(double total) {
    return collection.add({
      'total': total,
      'date': DateTime.now(),
      'status': 'pending',
    });
  }
}
