part of 'cart_bloc.dart';

class CartState extends Equatable {
  const CartState({this.items = const []});

  final List<CartItem> items;

  int get totalItems => items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      items.fold<double>(0, (sum, item) => sum + item.subtotal);

  int quantityForProduct(int productId) {
    for (final item in items) {
      if (item.product.id == productId) {
        return item.quantity;
      }
    }
    return 0;
  }

  CartState copyWith({List<CartItem>? items}) {
    return CartState(items: items ?? this.items);
  }

  Map<String, dynamic> toMap() {
    return {'items': items.map((item) => item.toMap()).toList()};
  }

  factory CartState.fromMap(Map<String, dynamic> map) {
    final rawItems = map['items'] as List<dynamic>? ?? <dynamic>[];
    return CartState(
      items: rawItems
          .map(
            (item) => CartItem.fromMap(Map<String, dynamic>.from(item as Map)),
          )
          .toList(),
    );
  }

  @override
  List<Object?> get props => [items];
}
