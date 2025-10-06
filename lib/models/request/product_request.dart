class ProductRequest {
  final String name;
  final String description;
  final String price;
  final String image;
  final String stock;
  final String category;
  final String discount;

  ProductRequest({required this.name, required this.description, required this.price, required this.image, required this.stock, required this.category, required this.discount});

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'image': image,
      'stock': stock,
      'category': category,
      'discount': discount,
    };
  }
  
}
