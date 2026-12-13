// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/product.dart';
import 'catalog_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Liste kapatılsa da sepet, ana sayfa açık olduğu sürece korunur.
  final cart = <Product>[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mini Katalog')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  'assets/images/banner.png',
                  semanticLabel: 'Gift Store',
                ),
                const SizedBox(height: 24),
                Text(
                  'Kataloğa hoş geldiniz',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Telefon, tablet ve diğer ürünleri inceleyip sepetinize ekleyebilirsiniz.',
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => CatalogScreen(cart: cart),
                      ),
                    );
                  },
                  child: const Text('Ürünleri gör'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
