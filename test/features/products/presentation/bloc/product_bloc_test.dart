import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:prueba_tecnica/features/products/domain/entities/product.dart';
import 'package:prueba_tecnica/features/products/domain/usecases/get_products.dart';
import 'package:prueba_tecnica/features/products/presentation/bloc/product_bloc.dart';

class _MockGetProducts extends Mock implements GetProducts {}

void main() {
  late GetProducts getProducts;

  setUp(() {
    getProducts = _MockGetProducts();
  });

  blocTest<ProductBloc, ProductState>(
    'emite loading y loaded cuando fetch es exitoso',
    build: () {
      when(() => getProducts()).thenAnswer(
        (_) async => const [
          Product(
            id: 1,
            title: 'Test',
            price: 10,
            description: 'Desc',
            category: 'Cat',
            image: 'img',
          ),
        ],
      );
      return ProductBloc(getProducts);
    },
    act: (bloc) => bloc.add(const ProductsFetched()),
    expect: () => [
      const ProductLoading(),
      const ProductLoaded([
        Product(
          id: 1,
          title: 'Test',
          price: 10,
          description: 'Desc',
          category: 'Cat',
          image: 'img',
        ),
      ]),
    ],
  );

  blocTest<ProductBloc, ProductState>(
    'emite loading y error cuando falla fetch',
    build: () {
      when(() => getProducts()).thenThrow(Exception('boom'));
      return ProductBloc(getProducts);
    },
    act: (bloc) => bloc.add(const ProductsFetched()),
    expect: () => [
      const ProductLoading(),
      const ProductError('Exception: boom'),
    ],
  );
}
