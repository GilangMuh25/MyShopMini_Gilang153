class Product {
  final String id;
  final String name;
  final double price;
  final String categoryId;
  final int iconCodePoint;
  final String imagePath; // ✅ tambahkan ini

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.categoryId,
    required this.iconCodePoint,
    required this.imagePath, // ✅ tambahkan ini juga
  });
}