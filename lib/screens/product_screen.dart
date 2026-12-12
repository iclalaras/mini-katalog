// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final heading = Theme.of(context).textTheme.titleMedium;
    return Scaffold(
      appBar: AppBar(title: const Text('Ürün detayı')),
      body: ListView(
        children: [
          Image.asset(product.imageAsset, height: 300, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Text(product.tagline),
                const SizedBox(height: 16),
                Text('Açıklama', style: heading),
                Text(product.description),
                const SizedBox(height: 16),
                Text('Teknik özellikler', style: heading),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final spec in product.specs.entries)
                      Chip(label: Text('${spec.key}: ${spec.value}')),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                product.price,
                style: const TextStyle(color: Colors.blue, fontSize: 20),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Sepete ekle'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
