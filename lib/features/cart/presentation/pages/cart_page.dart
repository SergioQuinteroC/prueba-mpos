import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/widgets/responsive_layout.dart';
import '../bloc/cart_bloc.dart';
import '../widgets/cart_item_tile.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        if (state.items.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.shopping_cart_outlined, size: 48),
                  const SizedBox(height: 12),
                  const Text(
                    'Tu carrito esta vacio',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => context.go('/'),
                    child: const Text('Ir al catalogo'),
                  ),
                ],
              ),
            ),
          );
        }

        final content = ListView.separated(
          itemCount: state.items.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final item = state.items[index];
            return CartItemTile(
              item: item,
              onIncrease: () => context.read<CartBloc>().add(
                CartItemQuantityUpdated(
                  productId: item.product.id,
                  quantity: item.quantity + 1,
                ),
              ),
              onDecrease: () => context.read<CartBloc>().add(
                CartItemQuantityUpdated(
                  productId: item.product.id,
                  quantity: item.quantity - 1,
                ),
              ),
              onRemove: () => context.read<CartBloc>().add(
                CartItemRemoved(item.product.id),
              ),
            );
          },
        );

        return ResponsiveLayout(
          mobile: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Expanded(child: content),
                const SizedBox(height: 12),
                _SummaryCard(
                  total: state.totalPrice,
                  totalItems: state.totalItems,
                ),
              ],
            ),
          ),
          tablet: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(flex: 2, child: content),
                const SizedBox(width: 16),
                Expanded(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: _SummaryCard(
                        total: state.totalPrice,
                        totalItems: state.totalItems,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.total, required this.totalItems});

  final double total;
  final int totalItems;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$totalItems ${totalItems == 1 ? 'item' : 'items'}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Total: \$${total.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => context.push('/checkout'),
                icon: const Icon(Icons.payments_outlined),
                label: const Text('Pagar'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => context.go('/'),
                icon: const Icon(Icons.storefront_outlined),
                label: const Text('Volver al catalogo'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
