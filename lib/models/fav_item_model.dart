import 'package:dokan_bazar/models/product_model.dart';

class FavItemModel {
  final ProductModel product; // Composition in dart
  const FavItemModel({required this.product}); // Dependency Injection in dart

  // Global static list
  static List<FavItemModel> favItems = [];
}