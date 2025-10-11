import 'package:dokan_bazar/models/product_model.dart';
import '../core/constants/app_images.dart';

// Updated Dummy Data
class DummyData {
  static List<ProductModel> products = [
    // Fresh Fruits & Vegetable Category
    ProductModel(
      id: "p1",
      name: "Organic Bananas",
      category: "Fresh Fruits & Vegetable",
      image: ImagePath.banana,
      quantity: "6pcs",
      price: 4.99,
      description: "Fresh organic bananas imported from Ecuador.",
      isExclusive: true,
    ),
    ProductModel(
      id: "p2",
      name: "Red Apple",
      category: "Fresh Fruits & Vegetable",
      image: ImagePath.apple,
      quantity: "1kg",
      price: 5.50,
      description: "Crisp and juicy red apples, perfect for snacks.",
      isExclusive: true,
    ),
    ProductModel(
      id: "p3",
      name: "Bell Pepper Red",
      category: "Fresh Fruits & Vegetable",
      image: ImagePath.pepper,
      quantity: "1kg",
      price: 12.00,
      description: "Fresh red bell peppers, crunchy and full of flavor.",
      isBestSelling: true,
    ),
    ProductModel(
      id: "p4",
      name: "Ginger",
      category: "Fresh Fruits & Vegetable",
      image: ImagePath.ginger,
      quantity: "1kg",
      price: 9.99,
      description: "Fresh organic ginger, perfect for cooking and tea.",
      isBestSelling: true,
    ),

    // Meat & Fish Category
    ProductModel(
      id: "p5",
      name: "Beef Meat",
      category: "Meat & Fish",
      image: ImagePath.beef,
      quantity: "1kg",
      price: 12.00,
      description: "Premium quality beef meat, fresh and tender.",
      isGroceries: true,
    ),
    ProductModel(
      id: "p6",
      name: "Broiler Chicken",
      category: "Meat & Fish",
      image: ImagePath.chicken,
      quantity: "1kg",
      price: 9.99,
      description: "Fresh and hygienic broiler chicken, farm raised.",
      isGroceries: true,
    ),

    // Beverages Category
    ProductModel(
      id: "p7",
      name: "Diet Coke",
      category: "Beverages",
      image: ImagePath.sprite,
      quantity: "325ml",
      price: 2.99,
      description: "Refreshing Diet Coke in a can.",
      isBestSelling: true,
    ),
    ProductModel(
      id: "p8",
      name: "Sprite Can",
      category: "Beverages",
      image: ImagePath.coke,
      quantity: "325ml",
      price: 2.99,
      description: "Lemon-lime flavored Sprite soft drink in a can.",
    ),
    ProductModel(
      id: "p9",
      name: "Apple & Grape Juice",
      category: "Beverages",
      image: ImagePath.appleJuice,
      quantity: "2L",
      price: 2.99,
      description: "Refreshing apple and grape mixed fruit juice.",
    ),
    ProductModel(
      id: "p10",
      name: "Orange Juice",
      category: "Beverages",
      image: ImagePath.orangeJuice,
      quantity: "2L",
      price: 2.99,
      description: "Fresh orange juice rich in Vitamin C.",
      isBestSelling: true,
    ),
    ProductModel(
      id: "p11",
      name: "Coca Cola Can",
      category: "Beverages",
      image: ImagePath.cocaCola,
      quantity: "325ml",
      price: 2.99,
      description: "Chilled Coca Cola soft drink in a can.",
    ),
    ProductModel(
      id: "p12",
      name: "Pepsi Can",
      category: "Beverages",
      image: ImagePath.pepsi,
      quantity: "325ml",
      price: 2.99,
      description: "Chilled Pepsi to keep you refreshed anytime.",
    ),

    // Cooking Oil & Ghee Category
    ProductModel(
      id: "p13",
      name: "Olive Oil",
      category: "Cooking Oil & Ghee",
      image: ImagePath.oilGhee,
      quantity: "1L",
      price: 7.99,
      description: "Extra virgin olive oil for cooking and dressing.",
      isGroceries: true,
    ),

    // Bakery & Snacks Category
    ProductModel(
      id: "p14",
      name: "Brown Bread",
      category: "Bakery & Snacks",
      image: ImagePath.bakerySnacks,
      quantity: "500g",
      price: 1.50,
      description: "Healthy brown bread baked fresh every morning.",
      isExclusive: true,
    ),

    // Dairy & Eggs Category
    ProductModel(
      id: "p15",
      name: "Fresh Milk",
      category: "Dairy & Eggs",
      image: ImagePath.dairyEggs,
      quantity: "1L",
      price: 1.20,
      description: "Farm fresh milk rich in calcium and protein.",
      isExclusive: true,
    ),
  ];
}
