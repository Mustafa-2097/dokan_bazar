import 'package:dokan_bazar/models/product_model.dart';

class CartItemModel {
  final ProductModel product;
  int count;

  CartItemModel({
    required this.product,
    this.count = 1,
  });

  // Global static list
  static List<CartItemModel> cartItems = [];

  // Display quantity calculation
  String get displayQuantity {
    final regex = RegExp(r'^(\d+)(.*)$');
    final match = regex.firstMatch(product.quantity);
    if (match != null) {
      final number = int.tryParse(match.group(1)!) ?? 1;
      final unit = match.group(2)!; // pcs, kg, etc.
      return "${number * count}$unit";
    }
    return product.quantity; // fallback
  }
}