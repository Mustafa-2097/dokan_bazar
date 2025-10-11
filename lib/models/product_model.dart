class ProductModel {
  final String id;
  final String name;
  final String category;
  final String image;
  final String quantity;
  final double price;
  final String description;
  final bool isExclusive;
  final bool isBestSelling;
  final bool isGroceries;

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.quantity,
    required this.price,
    required this.description,
    this.isExclusive = false,  // default = false
    this.isBestSelling = false,
    this.isGroceries = false,
  });

  // compatible for future Firebase
  factory ProductModel.fromMap(Map<String, dynamic> data) {
    return ProductModel(
      id: data['id'],
      name: data['name'],
      category: data['category'],
      image: data['image'],
      quantity: data['quantity'],
      price: (data['price'] as num).toDouble(),
      description: data['description'],
      isExclusive: data['isExclusive'] ?? false,
      isBestSelling: data['isBestSelling'] ?? false,
      isGroceries: data['isGroceries'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'image': image,
      'quantity': quantity,
      'price': price,
      'description': description,
      'isExclusive': isExclusive,
      'isBestSelling': isBestSelling,
      'isGroceries': isGroceries,
    };
  }
}
