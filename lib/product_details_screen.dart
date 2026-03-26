import 'package:deep_linking_test/product.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class ProductDetailsScreen extends StatelessWidget {
  static const routeName = "/product";

  final int productId;

  const ProductDetailsScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final product = products.where((p) => p.id == productId).firstOrNull;
    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Error")),
        body: const Center(child: Text(" Product not found")),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // https://abanoub6.github.io/pop.github.io >> الدومين بتاعي
              //deep_linking_test >> باقي ال path
              // products?id   >> query param
              final productLink =
                  'https://abanoub6.github.io/pop.github.io/deep_linking_test/products?id=${product.id}';

              SharePlus.instance.share(
                ShareParams(text: productLink, subject: product.name),
              );
            },
          ),
        ],
      ),
      body: Center(child: Text("Product ID: ${product.id}")),
    );
  }
}
