import 'package:get/get.dart';

import '../models/product.dart';

class CartController extends GetxController {
  final RxList<Product> cartItems = <Product>[].obs;

  void addProduct(Product product) {
    cartItems.add(product);
  }

  void removeProduct(Product product) {
    cartItems.remove(product);
  }

  void removeAt(int index) {
    if (index >= 0 && index < cartItems.length) {
      cartItems.removeAt(index);
    }
  }

  double get totalPrice =>
      cartItems.fold<double>(0, (sum, p) => sum + p.price);

  int get itemCount => cartItems.length;
}
