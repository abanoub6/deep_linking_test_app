import 'dart:async';
import 'package:deep_linking_test/product_details_screen.dart';
import 'package:deep_linking_test/products_screen.dart';
import 'package:flutter/material.dart';
import 'package:app_links/app_links.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _appLinks = AppLinks();
  StreamSubscription? _sub;
  // بنعمل بيه navigation بدل ال context
  final navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();

    // stream
    _sub = _appLinks.uriLinkStream.listen(_handleLink);

    _initLink();
  }

  Future<void> _initLink() async {
    final uri = await _appLinks.getInitialLink();
    if (uri != null) _handleLink(uri);
  }

  void _handleLink(Uri uri) {
    if (uri.path.contains("/products")) {
      final id = int.tryParse(uri.queryParameters['id'] ?? '');

      if (id != null) {
        navigatorKey.currentState?.pushNamed(
          ProductDetailsScreen.routeName,
          arguments: id,
        );
      }
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //بنستخدمه ال navigator key عشان هنحتاج نعمل navigation لاكن لسه مش معانا context فهو بيسمحلك ب ده
      navigatorKey: navigatorKey,
      initialRoute: ProductsScreen.routeName,

      routes: {
        ProductsScreen.routeName: (_) => const ProductsScreen(),

        ProductDetailsScreen.routeName: (context) {
          final id = ModalRoute.of(context)!.settings.arguments as int;
          return ProductDetailsScreen(productId: id);
        },
      },
    );
  }
}
