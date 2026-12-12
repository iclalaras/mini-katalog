import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

Future<List<Product>> loadProducts() async {
  final text = await rootBundle.loadString('assets/data/products.json');
  final json = jsonDecode(text);
  final products = <Product>[];
  for (final row in json['data']) {
    products.add(Product.fromJson(row));
  }

  // Örnek Keşfet ekranı AirPods ve HomePod kartlarıyla başlıyor.
  return [
    ...products.where((product) => product.category == 'Ses'),
    ...products.where((product) => product.category != 'Ses'),
  ];
}
