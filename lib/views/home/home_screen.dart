import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/product_provider.dart';
import '../product_form/product_form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ProductProvider>().fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),

      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          // LOADING
          if (provider.isLoading) {
            return const Center(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [
                    CircularProgressIndicator(),

                    SizedBox(height: 20),

                    Text('Loading Products...'),
                  ],
                ),
              ),
            );
          }

          // ERROR
          if (provider.hasError) {
            return Center(child: Text(provider.errorMessage!));
          }

          // EMPTY
          if (provider.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Icon(
                    Icons.inventory_2_outlined,

                    size: 120,

                    color: Colors.grey,
                  ),

                  SizedBox(height: 20),

                  Text(
                    'No Products Yet',

                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Tap the button below to add products',

                    style: TextStyle(color: Colors.blueGrey),
                  ),
                ],
              ),
            );
          }

          // PRODUCT LIST
          return ListView.builder(
            itemCount: provider.products.length,

            itemBuilder: (context, index) {
              final product = provider.products[index];

              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),

                      blurRadius: 10,

                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),

                  title: Text(
                    product.name,

                    style: const TextStyle(
                      fontWeight: FontWeight.bold,

                      fontSize: 18,
                    ),
                  ),

                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),

                    child: Text(
                      '\$${product.price}',

                      style: TextStyle(
                        color: Colors.deepPurple.shade400,

                        fontWeight: FontWeight.w600,

                        fontSize: 16,
                      ),
                    ),
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      // EDIT
                      CircleAvatar(
                        backgroundColor: Colors.blue.shade50,

                        child: IconButton(
                          icon: const Icon(Icons.edit),

                          color: Colors.blue,

                          onPressed: () {
                            Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (_) =>
                                    ProductFormScreen(product: product),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(width: 10),

                      // DELETE
                      CircleAvatar(
                        backgroundColor: Colors.red.shade50,

                        child: IconButton(
                          icon: const Icon(Icons.delete),

                          color: Colors.red,

                          onPressed: () {
                            provider.deleteProduct(product.id!);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurple,

        foregroundColor: Colors.white,

        onPressed: () {
          Navigator.push(
            context,

            MaterialPageRoute(builder: (_) => const ProductFormScreen()),
          );
        },

        icon: const Icon(Icons.add),

        label: const Text('Add Product'),
      ),
    );
  }
}
