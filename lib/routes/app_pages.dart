import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../controllers/product_controller.dart';
import '../views/pages/cart_page.dart';
import '../views/pages/product_detail_page.dart';
import '../views/pages/product_page.dart';
import 'app_routes.dart';

// Binding untuk ProductPage
class ProductBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<CartController>()) {
      Get.put<CartController>(CartController(), permanent: true);
    }
    Get.lazyPut<ProductController>(() => ProductController());
  }
}

class CartBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<CartController>()) {
      Get.put<CartController>(CartController(), permanent: true);
    }
  }
}

// Daftar semua halaman/route dalam aplikasi
class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.products,
      page: () => ProductPage(),
      binding: ProductBinding(),
    ),
    GetPage(name: AppRoutes.detail, page: () => ProductDetailPage()),
    GetPage(
      name: AppRoutes.cart,
      page: () => CartPage(),
      binding: CartBinding(),
    ),
  ];
}