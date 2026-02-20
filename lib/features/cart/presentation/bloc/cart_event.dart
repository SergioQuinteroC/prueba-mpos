part of 'cart_bloc.dart';

sealed class CartEvent {
  const CartEvent();
}

class CartItemAdded extends CartEvent {
  const CartItemAdded(this.product);

  final Product product;
}

class CartItemRemoved extends CartEvent {
  const CartItemRemoved(this.productId);

  final int productId;
}

class CartItemQuantityUpdated extends CartEvent {
  const CartItemQuantityUpdated({
    required this.productId,
    required this.quantity,
  });

  final int productId;
  final int quantity;
}

class CartCleared extends CartEvent {
  const CartCleared();
}
