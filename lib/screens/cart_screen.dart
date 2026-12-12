// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/product.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key, required this.cart});

  final List<Product> cart;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cart = widget.cart;
    return Scaffold(
      appBar: AppBar(title: const Text('Sepet')),
      body: cart.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 44,
                    color: Colors.grey,
                  ),
                  Text('Sepetin boş'),
                  Text('Ürünleri inceleyip sepetine ekleyebilirsin.'),
                ],
              ),
            )
          : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final product = cart[index];
                return ListTile(
                  leading: Image.asset(
                    product.imageAsset,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    cacheWidth: 160,
                  ),
                  title: Text(product.name),
                  subtitle: Text('${product.tagline}\n${product.price}'),
                  isThreeLine: true,
                  trailing: IconButton(
                    tooltip: '${product.name} sepetten çıkar',
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: () => setState(() => cart.removeAt(index)),
                  ),
                );
              },
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: cart.isEmpty
                ? null
                : () {
                    setState(() => cart.clear());
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Sipariş simülasyonu tamamlandı.'),
                      ),
                    );
                  },
            child: const Text('Sepeti tamamla'),
          ),
        ),
      ),
    );
  }
}
