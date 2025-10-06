import 'dart:convert';

class ProductModel {
    final int? id;
    final String? name;
    final String? price;
    final String? description;
    final String? image;
    final int? stock;
    final String? category;
    final int? discount;
    final dynamic createdAt;
    final dynamic updatedAt;

    ProductModel({
        this.id,
        this.name,
        this.price,
        this.description,
        this.image,
        this.stock,
        this.category,
        this.discount,
        this.createdAt,
        this.updatedAt,
    });

    factory ProductModel.fromJson(String str) => ProductModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory ProductModel.fromMap(Map<String, dynamic> json) => ProductModel(
        id: json["id"],
        name: json["name"],
        price: json["price"],
        description: json["description"],
        image: json["image"],
        stock: json["stock"],
        category: json["category"],
        discount: json["discount"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
    );

    Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "price": price,
        "description": description,
        "image": image,
        "stock": stock,
        "category": category,
        "discount": discount,
        "created_at": createdAt,
        "updated_at": updatedAt,
    };
}
