import 'dart:convert';
import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';
import '../models/product.dart';

class ProductService {

  final String endpoint =
      ApiConstants.productsEndpoint;

  // GET PRODUCTS
  Future<List<Product>> fetchProducts() async {

    final response =
        await http.get(Uri.parse(endpoint));

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((item) => Product.fromJson(item))
          .toList();

    } else {
      throw Exception(
          'Failed to fetch products');
    }
  }

  // CREATE PRODUCT
  Future<Product> createProduct(
      Product product) async {

    final response = await http.post(
      Uri.parse(endpoint),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 201) {

      return Product.fromJson(
          jsonDecode(response.body));

    } else {
      throw Exception(
          'Failed to create product');
    }
  }

  // UPDATE PRODUCT
  Future<void> updateProduct(
      Product product) async {

    final response = await http.put(
      Uri.parse('$endpoint/${product.id}'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception(
          'Failed to update product');
    }
  }

  // DELETE PRODUCT
  Future<void> deleteProduct(
      String id) async {

    final response = await http.delete(
      Uri.parse('$endpoint/$id'),
    );

    if (response.statusCode != 200) {
      throw Exception(
          'Failed to delete product');
    }
  }
}