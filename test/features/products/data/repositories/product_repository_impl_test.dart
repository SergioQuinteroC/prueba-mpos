import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:prueba_tecnica/core/error/exceptions.dart';
import 'package:prueba_tecnica/core/error/failures.dart';
import 'package:prueba_tecnica/features/products/data/datasources/product_remote_datasource.dart';
import 'package:prueba_tecnica/features/products/data/models/product_model.dart';
import 'package:prueba_tecnica/features/products/data/repositories/product_repository_impl.dart';

class _MockProductRemoteDataSource extends Mock
    implements ProductRemoteDataSource {}

void main() {
  late ProductRemoteDataSource remoteDataSource;
  late ProductRepositoryImpl repository;

  setUp(() {
    remoteDataSource = _MockProductRemoteDataSource();
    repository = ProductRepositoryImpl(remoteDataSource);
  });

  test('retorna lista de productos cuando datasource responde', () async {
    when(() => remoteDataSource.getProducts()).thenAnswer(
      (_) async => const [
        ProductModel(
          id: 1,
          title: 'A',
          price: 15,
          description: 'Desc',
          category: 'Cat',
          image: 'img',
        ),
      ],
    );

    final result = await repository.getProducts();

    expect(result, hasLength(1));
    expect(result.first.id, 1);
  });

  test('lanza ServerFailure cuando datasource lanza AppException', () async {
    when(() => remoteDataSource.getProducts())
        .thenThrow(ServerException('fallo'));

    expect(
      repository.getProducts,
      throwsA(isA<ServerFailure>()),
    );
  });
}
