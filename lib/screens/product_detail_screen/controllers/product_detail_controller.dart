import 'package:get/get.dart';
import '../../../core/widgets/cart/controllers/cart_controller.dart';
import '../../../models/cart_item_model.dart';
import '../../../models/product_model.dart';

class ProductDetailController extends GetxController {
  final ProductModel product;
  final CartController cartController = Get.find<CartController>();

  RxInt count = 1.obs;
  RxDouble totalPrice = 0.0.obs;

  ProductDetailController(this.product);

  @override
  void onInit() {
    super.onInit();
    final existing = cartController.getItem(product.id);
    if (existing != null) {
      // Load existing state from cart
      count.value = existing.count;
      totalPrice.value = existing.product.price * existing.count;
    } else {
      // Base state
      totalPrice.value = product.price;
    }
  }

  // Local increase/decrease
  void increase() {
    count.value++;
    totalPrice.value = product.price * count.value;
  }

  void decrease() {
    if (count.value > 1) {
      count.value--;
      totalPrice.value = product.price * count.value;
    }
  }

  // Final commit to cart
  void addToCart() {
    cartController.addToCart(
      CartItemModel(product: product, count: count.value),
    );
  }

  // For UI (like "3kg")
  String get displayQuantity {
    return CartItemModel(product: product, count: count.value).displayQuantity;
  }
}
