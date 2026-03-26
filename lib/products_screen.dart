import 'package:deep_linking_test/product.dart';
import 'package:deep_linking_test/product_details_screen.dart';
import 'package:flutter/material.dart';

class ProductsScreen extends StatelessWidget {
  static const routeName = "/";

  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (_, index) {
          final product = products[index];

          return ListTile(
            title: Text(product.name),
            onTap: () {
              Navigator.pushNamed(
                context,
                ProductDetailsScreen.routeName,
                arguments: product.id,
              );
            },
          );
        },
      ),
    );
  }
}
