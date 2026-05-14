import 'package:get/get.dart';
import 'package:app/controllers/product_controller.dart';

class ProductBindings extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(() => ProductController());
  }
}