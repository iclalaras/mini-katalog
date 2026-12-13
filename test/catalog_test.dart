import 'dart:convert';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/data/catalog.dart';
import 'package:mini_katalog/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('20 ürün JSON kaydı ve yerel görselleriyle eşleşir', () async {
    final products = await loadProducts();
    final source = jsonDecode(
      await rootBundle.loadString('assets/data/products.json'),
    );
    expect(products.length, 20);
    final byId = {for (final product in products) product.id: product};
    for (final row in source['data']) {
      final product = byId[row['id']]!;
      expect(product.toJson(), row);
      expect(
        (await rootBundle.load(product.imageAsset)).lengthInBytes,
        greaterThan(0),
      );
    }
    expect(
      (await rootBundle.load('assets/images/banner.png')).lengthInBytes,
      greaterThan(0),
    );
  });

  testWidgets('Kategoriden ürün seçilir, sepete eklenir ve çıkarılır', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(393, 852);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    Future<void> openCatalog() async {
      await tester.runAsync(() async {
        await tester.tap(find.text('Ürünleri gör'));
        await tester.pump();
        await loadProducts();
      });
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const MiniKatalogApp());
    await tester.pumpAndSettle();
    expect(find.text('Kataloğa hoş geldiniz'), findsOneWidget);
    await openCatalog();
    expect(find.bySemanticsLabel('Gift Store'), findsOneWidget);
    expect(find.text('AirPods Pro (2nd Gen)'), findsOneWidget);
    expect(find.widgetWithText(Badge, '0'), findsOneWidget);

    final bannerPosition = tester.getTopLeft(
      find.bySemanticsLabel('Gift Store'),
    );
    expect(find.text('1 / 5'), findsOneWidget);
    expect(
      tester
          .widget<IconButton>(
            find.widgetWithIcon(IconButton, Icons.chevron_left),
          )
          .onPressed,
      isNull,
    );
    for (var page = 2; page <= 5; page++) {
      await tester.tap(find.byTooltip('Sonraki sayfa'));
      await tester.pumpAndSettle();
      expect(find.text('$page / 5'), findsOneWidget);
      expect(
        tester.getTopLeft(find.bySemanticsLabel('Gift Store')),
        bannerPosition,
      );
    }
    expect(
      tester
          .widget<IconButton>(
            find.widgetWithIcon(IconButton, Icons.chevron_right),
          )
          .onPressed,
      isNull,
    );
    await tester.tap(find.byTooltip('Önceki sayfa'));
    await tester.pumpAndSettle();
    expect(find.text('4 / 5'), findsOneWidget);
    await tester.tap(find.byTooltip('Kategori filtresi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Telefon'));
    await tester.pumpAndSettle();
    expect(find.text('Telefon · 5 ürün'), findsOneWidget);
    expect(find.text('1 / 2'), findsOneWidget);
    await tester.tap(find.byTooltip('Sonraki sayfa'));
    await tester.pumpAndSettle();
    expect(find.text('iPhone SE'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'iPhone 15');
    await tester.pumpAndSettle();
    expect(find.text('iPhone 15 Pro'), findsOneWidget);
    expect(find.byTooltip('Sonraki sayfa'), findsNothing);
    await tester.enterText(find.byType(TextField), 'HomePod');
    await tester.pumpAndSettle();
    expect(find.text('Aramana uygun ürün bulunamadı.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'İPHONE 15 pro');
    await tester.pumpAndSettle();
    await tester.tap(find.text('iPhone 15 Pro'));
    await tester.pumpAndSettle();
    expect(find.text('Açıklama'), findsOneWidget);
    expect(find.text('chip: A17 Pro'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Sepeti aç'));
    await tester.pumpAndSettle();
    expect(find.text('Sepetin boş'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    for (var i = 0; i < 2; i++) {
      await tester.tap(find.text('iPhone 15 Pro'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sepete ekle'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(Badge, '${i + 1}'), findsOneWidget);
    }
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Ürünleri gör'), findsOneWidget);
    await openCatalog();
    expect(find.widgetWithText(Badge, '2'), findsOneWidget);
    await tester.tap(find.byTooltip('Sepeti aç'));
    await tester.pumpAndSettle();
    expect(find.text('iPhone 15 Pro'), findsNWidgets(2));
    await tester.tap(find.byTooltip('iPhone 15 Pro sepetten çıkar').first);
    await tester.pumpAndSettle();
    expect(find.text('iPhone 15 Pro'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(Badge, '1'), findsOneWidget);
    await tester.tap(find.byTooltip('Sepeti aç'));
    await tester.pumpAndSettle();
    expect(find.text('iPhone 15 Pro'), findsOneWidget);

    await tester.tap(find.text('Sepeti tamamla'));
    await tester.pumpAndSettle();
    expect(find.text('Sepetin boş'), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(Badge, '0'), findsOneWidget);
  });
}
