import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/product.dart';
import '../../providers/product_provider.dart';

class ProductFormScreen
    extends StatefulWidget {

  final Product? product;

  const ProductFormScreen({
    super.key,
    this.product,
  });

  @override
  State<ProductFormScreen> createState() =>
      _ProductFormScreenState();
}

class _ProductFormScreenState
    extends State<ProductFormScreen> {

  final _formKey =
      GlobalKey<FormState>();

  late TextEditingController
      _nameController;

  late TextEditingController
      _priceController;

  bool _isSaving = false;

  bool get isEditing =>
      widget.product != null;

  @override
  void initState() {

    super.initState();

    _nameController =
        TextEditingController(
      text: widget.product?.name ?? '',
    );

    _priceController =
        TextEditingController(
      text: widget.product?.price
              .toString() ??
          '',
    );
  }

  @override
  void dispose() {

    _nameController.dispose();

    _priceController.dispose();

    super.dispose();
  }

  Future<void> saveProduct() async {

    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    Product product = Product(

      id: widget.product?.id,

      name: _nameController.text,

      price: double.parse(
          _priceController.text),
    );

    final provider =
        context.read<ProductProvider>();

    if (isEditing) {

      await provider.updateProduct(
          product);

    } else {

      await provider.addProduct(
          product);
    }

    if (mounted) {

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: Text(
          isEditing
              ? 'Edit Product'
              : 'Add Product',
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(16),

        child: Form(

          key: _formKey,

          child: Column(

            children: [

              // NAME
              TextFormField(

                controller:
                    _nameController,

                decoration:
                    const InputDecoration(
                  labelText:
                      'Product Name',
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {

                    return 'Enter product name';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // PRICE
              TextFormField(

                controller:
                    _priceController,

                keyboardType:
                    const TextInputType
                        .numberWithOptions(
                  decimal: true,
                ),

                decoration:
                    const InputDecoration(
                  labelText: 'Price',
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {

                    return 'Enter price';
                  }

                  if (double.tryParse(
                          value) ==
                      null) {

                    return 'Invalid price';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              ElevatedButton(

                onPressed: _isSaving
                    ? null
                    : saveProduct,

                child: Text(

                  isEditing
                      ? 'Save Changes'
                      : 'Save Product',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}