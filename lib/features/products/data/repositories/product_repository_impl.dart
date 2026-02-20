import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this._remoteDataSource);

  final ProductRemoteDataSource _remoteDataSource;

  @override
  Future<List<Product>> getProducts() async {
    try {
      return await _remoteDataSource.getProducts();
    } on AppException catch (error) {
      throw ServerFailure(error.message);
    } catch (_) {
      throw const ServerFailure('No se pudo cargar el catalogo');
    }
  }
}
