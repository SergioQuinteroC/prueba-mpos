import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prueba_tecnica/features/products/domain/entities/product.dart';
import 'package:prueba_tecnica/features/products/presentation/widgets/product_card.dart';

void main() {
  testWidgets('renderiza titulo y boton agregar', (tester) async {
    var tapped = false;
    const product = Product(
      id: 1,
      title: 'Producto Test',
      price: 12.5,
      description: 'Desc',
      category: 'Cat',
      image: 'https://example.com/img.png',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProductCard(
            product: product,
            quantityInCart: 0,
            onAdd: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('Producto Test'), findsOneWidget);
    expect(find.text('Agregar'), findsOneWidget);

    await tester.tap(find.byType(FilledButton));
    expect(tapped, isTrue);
  });
}
