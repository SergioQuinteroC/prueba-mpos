part of 'product_bloc.dart';

sealed class ProductEvent {
  const ProductEvent();
}

class ProductsFetched extends ProductEvent {
  const ProductsFetched();
}
