import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:prueba_tecnica/features/cart/domain/entities/cart_item.dart';
import 'package:prueba_tecnica/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:prueba_tecnica/features/products/domain/entities/product.dart';

class _MockStorage extends Mock implements Storage {}

void main() {
  late Storage storage;
  late Product product;
  const expectedProduct = Product(
    id: 1,
    title: 'Test Product',
    price: 20,
    description: 'Desc',
    category: 'Cat',
    image: 'img',
  );

  setUp(() {
    storage = _MockStorage();
    when(() => storage.read(any())).thenReturn(null);
    when(() => storage.write(any(), any<dynamic>())).thenAnswer((_) async {});
    when(() => storage.delete(any())).thenAnswer((_) async {});
    when(() => storage.clear()).thenAnswer((_) async {});
    HydratedBloc.storage = storage;

    product = expectedProduct;
  });

  blocTest<CartBloc, CartState>(
    'agrega producto y aumenta cantidad si se repite',
    build: CartBloc.new,
    act: (bloc) {
      bloc.add(CartItemAdded(product));
      bloc.add(CartItemAdded(product));
    },
    expect: () => [
      const CartState(items: [CartItem(product: expectedProduct, quantity: 1)]),
      const CartState(items: [CartItem(product: expectedProduct, quantity: 2)]),
    ],
  );

  blocTest<CartBloc, CartState>(
    'actualiza cantidad y elimina cuando llega a 0',
    build: CartBloc.new,
    seed: () => CartState(items: [CartItem(product: product, quantity: 2)]),
    act: (bloc) {
      bloc.add(const CartItemQuantityUpdated(productId: 1, quantity: 1));
      bloc.add(const CartItemQuantityUpdated(productId: 1, quantity: 0));
    },
    expect: () => [
      CartState(items: [CartItem(product: product, quantity: 1)]),
      const CartState(items: []),
    ],
  );

  test('serializa y deserializa estado', () {
    final bloc = CartBloc();
    final state = CartState(items: [CartItem(product: product, quantity: 3)]);
    final json = bloc.toJson(state);
    final restored = bloc.fromJson(json!);

    expect(restored, state);
  });
}
