class Product {
  final String id;
  final String title;
  final List<String> imageUrl;
  final double price;
  final String description;
  final int stock;
  Product({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.stock
  });

  factory Product.fromFirestore(Map<String, dynamic> data, String docId) {
    return Product(
      id: docId,
      title: data['title'] ?? '',
      imageUrl: List<String>.from(data['imageUrl'] ?? []),
      price: data['price'] is int
          ? (data['price'] as int).toDouble()
          : (data['price'] ?? 0.0),
      description: data['description'] ?? '',
      stock: data['stock'] ?? 0, // ✅ Default to 0 if null
    );
  }
}
