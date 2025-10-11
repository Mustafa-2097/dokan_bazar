import 'package:get/get.dart';
import '../../../../models/fav_item_model.dart';

class FavouriteController extends GetxController {
  RxList<FavItemModel> items = <FavItemModel>[].obs;

  bool isInFav(String productId) {
    return items.any((item) => item.product.id == productId);
  }

  void toggleFav(FavItemModel item) {
    if (isInFav(item.product.id)) {
      removeFromFav(item.product.id);
    } else {
      addToFav(item);
    }
  }

  void addToFav(FavItemModel item) {
    if (!isInFav(item.product.id)) {
      items.add(item);
    }
  }

  void removeFromFav(String productId) {
    items.removeWhere((fav) => fav.product.id == productId);
  }

}
