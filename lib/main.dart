// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'models/product.dart';
import 'screens/catalog_screen.dart';
import 'screens/product_screen.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog Uygulaması',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)
            .copyWith(primary: Colors.black, surface: Colors.white),
        appBarTheme: const AppBarTheme(centerTitle: false),
      ),
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        overscroll: false,
      ),
      home: const CatalogScreen(),
      routes: {
        '/product': (context) {
          final product = ModalRoute.of(context)!.settings.arguments as Product;
          return ProductScreen(product: product);
        },
      },
    );
  }
}
