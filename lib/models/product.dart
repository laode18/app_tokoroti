class Product {
  final int id;
  final String name;
  final double price;
  final int stock;
  final String image; // langsung pakai "image"

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: int.parse(json['id'].toString()),
      name: json['name'],
      price: double.parse(json['price'].toString()),
      stock: int.parse(json['stock'].toString()),
      image: json['image']?.toString() ?? "", // fallback kosong kalau null
    );
  }
}
