import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prueba_tecnica/features/cart/domain/entities/cart_item.dart';
import 'package:prueba_tecnica/features/cart/presentation/widgets/cart_item_tile.dart';
import 'package:prueba_tecnica/features/products/domain/entities/product.dart';

void main() {
  testWidgets('renderiza subtotal y botones de accion', (tester) async {
    var increased = false;
    var decreased = false;
    var removed = false;

    const product = Product(
      id: 10,
      title: 'Producto Carrito',
      price: 30,
      description: 'Desc',
      category: 'Cat',
      image: 'img',
    );
    const item = CartItem(product: product, quantity: 2);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CartItemTile(
            item: item,
            onIncrease: () => increased = true,
            onDecrease: () => decreased = true,
            onRemove: () => removed = true,
          ),
        ),
      ),
    );

    expect(find.text('Subtotal: \$60.00'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
    expect(find.byIcon(Icons.remove), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.remove));
    await tester.tap(find.byIcon(Icons.delete_outline));

    expect(increased, isTrue);
    expect(decreased, isTrue);
    expect(removed, isTrue);
  });
}
