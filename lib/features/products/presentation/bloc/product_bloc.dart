import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc(this._getProducts) : super(const ProductInitial()) {
    on<ProductsFetched>(_onProductsFetched);
  }

  final GetProducts _getProducts;

  Future<void> _onProductsFetched(
    ProductsFetched event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductLoading());
    try {
      final products = await _getProducts();
      emit(ProductLoaded(products));
    } catch (error) {
      final message = error is Exception
          ? error.toString()
          : 'Error inesperado';
      emit(ProductError(message));
    }
  }
}
