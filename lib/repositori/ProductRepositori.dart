import 'package:http/http.dart' as http;
import 'package:test_app/models/request/product_request.dart';
import 'dart:convert';

import 'package:test_app/models/response/product_model.dart';
import 'package:test_app/service/variable.dart';

class Productrepositori {
  Future<List<ProductModel>> getProductsLimit() async {
    final response = await http.get(Uri.parse('$baseUrl/products/limited'));

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse
          .map((category) => ProductModel.fromMap(category))
          .toList();
    } else {
      throw Exception('Failed to load product');
    }
  }

  Future<List<ProductModel>> getProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/products'));

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse
          .map((category) => ProductModel.fromMap(category))
          .toList();
    } else {
      throw Exception('Failed to load product');
    }
  }

  Future<void> addProduct(ProductRequest productRequest) async {
    final response = await http.post(
      Uri.parse('$baseUrl/products'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(productRequest.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to add product');
    }
  }

  Future<void> updateProduct(String id, ProductRequest productRequest) async {
    final response = await http.put(
      Uri.parse('$baseUrl/products/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(productRequest.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update product');
    }
  }

  Future<ProductModel> getProductDetail(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/products/$id'));

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return ProductModel.fromMap(jsonResponse);
    } else {
      throw Exception('Failed to load product detail');
    }
  }

  Future<void> deleteProduct(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/products/$id'));

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete product: ${response.statusCode}');
    }
  }
}
