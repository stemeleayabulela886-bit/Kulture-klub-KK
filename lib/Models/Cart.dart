import 'product.dart';

class Cart {
  static List<Product> items = [];

  static void add(Product product) {
    items.add(product);
  }

  static void remove(Product product) {
    items.remove(product);
  }

  static double total() {
    double sum = 0;
    for (var item in items) {
      sum += item.price;
    }
    return sum;
  }
}
