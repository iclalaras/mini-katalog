// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../models/product.dart';
import 'cart_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final products = loadProducts();
  final cart = <Product>[];
  static const pageSize = 4;
  int page = 0;
  String query = '';
  String category = 'Tümü';

  Future<void> openProduct(Product product) async {
    // Detay sayfası, kullanıcı sepete eklediğinde true döndürür.
    final added = await Navigator.pushNamed<bool>(
      context,
      '/product',
      arguments: product,
    );
    if (added == true && mounted) {
      setState(() => cart.add(product));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} sepete eklendi.'),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Keşfet',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Sepeti aç',
            icon: Badge(
              label: Text(
                '${cart.length}',
                semanticsLabel: 'Sepette ${cart.length} ürün',
              ),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => CartScreen(cart: cart),
                ),
              );
              // Sepetten dönünce çıkarılan ürünleri de sayıya yansıt.
              if (mounted) setState(() {});
            },
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<List<Product>>(
          future: products,
          builder: (context, snapshot) {
            if (snapshot.hasError)
              return const Center(child: Text('Katalog yüklenemedi.'));
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            return buildCatalog(snapshot.data!);
          },
        ),
      ),
    );
  }

  Widget buildCatalog(List<Product> products) {
    final search = query
        .trim()
        .replaceAll('İ', 'i')
        .replaceAll('ı', 'i')
        .toLowerCase();
    final results = products.where((product) {
      return (category == 'Tümü' || product.category == category) &&
          product.name.toLowerCase().contains(search);
    }).toList();
    final categories = {
      'Tümü',
      for (final product in products) product.category,
    };

    final pageCount = (results.length / pageSize).ceil();
    final visibleProducts = results
        .skip(page * pageSize)
        .take(pageSize)
        .toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, bounds) {
          // Klavye açıldığında arama ve sonuçlar için yer bırak.
          final compact = bounds.maxHeight < 330;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!compact) const Text('Aradığınız cihazı bulun.'),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: 'Ürün ara',
                        prefixIcon: Icon(Icons.search),
                        filled: true,
                        border: OutlineInputBorder(borderSide: BorderSide.none),
                      ),
                      onChanged: (value) => setState(() {
                        query = value;
                        page = 0;
                      }),
                    ),
                  ),
                  PopupMenuButton<String>(
                    tooltip: 'Kategori filtresi',
                    icon: const Icon(Icons.tune),
                    initialValue: category,
                    onSelected: (value) => setState(() {
                      category = value;
                      page = 0;
                    }),
                    itemBuilder: (context) => [
                      for (final item in categories)
                        PopupMenuItem(value: item, child: Text(item)),
                    ],
                  ),
                ],
              ),
              if (!compact) ...[
                const SizedBox(height: 8),
                Image.asset(
                  'assets/images/banner.png',
                  height: 76,
                  fit: BoxFit.contain,
                  semanticLabel: 'Gift Store',
                ),
                const SizedBox(height: 8),
              ],
              if (category != 'Tümü')
                Text('$category · ${results.length} ürün'),
              Expanded(
                child: results.isEmpty
                    ? const Center(
                        child: Text('Aramana uygun ürün bulunamadı.'),
                      )
                    : LayoutBuilder(
                        builder: (context, gridBounds) {
                          final rowHeight = (gridBounds.maxHeight - 8) / 2;
                          // Dar ekranda ya da büyük yazıda kartların içeriği okunabilsin.
                          final minHeight =
                              MediaQuery.textScalerOf(context).scale(90) + 56;
                          return GridView.builder(
                            key: ValueKey(page),
                            primary: false,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                  mainAxisExtent: rowHeight < minHeight
                                      ? minHeight
                                      : rowHeight,
                                ),
                            itemCount: visibleProducts.length,
                            itemBuilder: (context, index) {
                              final product = visibleProducts[index];
                              return _ProductCard(
                                product: product,
                                onTap: () => openProduct(product),
                              );
                            },
                          );
                        },
                      ),
              ),
              if (pageCount > 1)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      tooltip: 'Önceki sayfa',
                      icon: const Icon(Icons.chevron_left),
                      onPressed: page > 0 ? () => setState(() => page--) : null,
                    ),
                    Text('${page + 1} / $pageCount'),
                    IconButton(
                      tooltip: 'Sonraki sayfa',
                      icon: const Icon(Icons.chevron_right),
                      onPressed: page + 1 < pageCount
                          ? () => setState(() => page++)
                          : null,
                    ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.asset(
                product.imageAsset,
                fit: BoxFit.cover,
                cacheWidth: 480,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    product.tagline,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    product.price,
                    style: const TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
