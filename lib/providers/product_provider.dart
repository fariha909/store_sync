import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {

  final ProductService _service =
      ProductService();

  List<Product> _products = [];

  bool _isLoading = false;

  String? _errorMessage;

  List<Product> get products => _products;

  bool get isLoading => _isLoading;

  String? get errorMessage =>
      _errorMessage;

  bool get hasError =>
      _errorMessage != null;

  bool get isEmpty =>
      !_isLoading && _products.isEmpty;

  // FETCH
  Future<void> fetchProducts() async {

    _isLoading = true;

    notifyListeners();

    try {

      _products =
          await _service.fetchProducts();

      _errorMessage = null;

    } catch (e) {

      _errorMessage = e.toString();

    }

    _isLoading = false;

    notifyListeners();
  }

  // ADD
  Future<void> addProduct(
      Product product) async {

    try {

      Product newProduct =
          await _service.createProduct(product);

      _products.add(newProduct);

      notifyListeners();

    } catch (e) {

      _errorMessage = e.toString();

      notifyListeners();
    }
  }

  // UPDATE
  Future<void> updateProduct(
      Product product) async {

    try {

      await _service.updateProduct(product);

      int index = _products.indexWhere(
          (item) => item.id == product.id);

      _products[index] = product;

      notifyListeners();

    } catch (e) {

      _errorMessage = e.toString();

      notifyListeners();
    }
  }

  // DELETE
  Future<void> deleteProduct(
      String id) async {

    try {

      await _service.deleteProduct(id);

      _products.removeWhere(
          (item) => item.id == id);

      notifyListeners();

    } catch (e) {

      _errorMessage = e.toString();

      notifyListeners();
    }
  }
}