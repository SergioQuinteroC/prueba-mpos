import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/cart/presentation/bloc/cart_bloc.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({required this.child, required this.title, super.key});

  final Widget child;
  final String title;

  @override
  Widget build(BuildContext context) {
    final currentPath = GoRouter.of(
      context,
    ).routeInformationProvider.value.uri.path;
    final isCartScreen = currentPath.startsWith('/cart');

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 12,
        title: _HeaderTitle(title: title),
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              final badgeText = state.totalItems > 99
                  ? '99+'
                  : state.totalItems.toString();
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    TextButton.icon(
                      onPressed: isCartScreen
                          ? null
                          : () => context.go('/cart'),
                      icon: const Icon(Icons.shopping_cart_outlined),
                      label: const Text('Carrito'),
                    ),
                    if (state.totalItems > 0)
                      Positioned(
                        right: -4,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 2,
                          ),
                          constraints: const BoxConstraints(minWidth: 20),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            badgeText,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onPrimary,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(child: child),
    );
  }
}

class _HeaderTitle extends StatelessWidget {
  const _HeaderTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final subtitle = switch (title) {
      'Carrito' => 'Revisa y ajusta tus productos',
      'Checkout' => 'Confirma tu compra',
      'Confirmacion' => 'Tu orden fue procesada',
      _ => 'Encuentra lo que necesitas',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
