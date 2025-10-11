import 'package:get/get.dart';
import '../../../../models/cart_item_model.dart';

class CartController extends GetxController {
  final RxList<CartItemModel> items = <CartItemModel>[].obs;

  double get totalPrice => items.fold(0, (sum, item) => sum + (item.product.price * item.count));

  bool isInCart(String productId) {
    return items.any((item) => item.product.id == productId);
  }

  CartItemModel? getItem(String productId) {
    try {
      return items.firstWhere((e) => e.product.id == productId);
    } catch (_) {
      return null; // যদি না পাওয়া যায়
    }
  }

  void addToCart(CartItemModel item) {
    // if item is already in the cart then count increase
    int index = items.indexWhere((e) => e.product.id == item.product.id);
    if (index >= 0) {
      items[index].count += item.count; // count increase hobe
      items.refresh(); // UI update
    } else {
      items.add(item);
    }
  }

  void removeFromCart(CartItemModel item) {
    items.removeWhere((e) => e.product.id == item.product.id);
  }

  // count decrease
  void decreaseCount(String productId) {
    int index = items.indexWhere((e) => e.product.id == productId);
    if (index >= 0 && items[index].count > 1) { // item pawa geche & 1 greater than hole decrease hothe thakbe
      items[index].count--;
      items.refresh();
    }
  }

  // count increase
  void increaseCount(String productId) {
    int index = items.indexWhere((e) => e.product.id == productId);
    if (index >= 0) {
      items[index].count++;
      items.refresh();
    }
  }

}
