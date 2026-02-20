import 'package:go_router/go_router.dart';

import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/checkout/presentation/pages/checkout_page.dart';
import '../../features/checkout/presentation/pages/order_confirmation_page.dart';
import '../../features/products/presentation/pages/home_page.dart';
import '../../shared/widgets/app_scaffold.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return AppScaffold(
            title: _titleForPath(state.matchedLocation),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomePage(),
          ),
          GoRoute(
            path: '/cart',
            builder: (context, state) => const CartPage(),
          ),
          GoRoute(
            path: '/checkout',
            builder: (context, state) => const CheckoutPage(),
          ),
          GoRoute(
            path: '/checkout/confirmation',
            builder: (context, state) => OrderConfirmationPage(
              orderId: (state.extra as String?) ?? 'ORD-SIN-ID',
            ),
          ),
        ],
      ),
    ],
  );
}

String _titleForPath(String path) {
  if (path == '/cart') return 'Carrito';
  if (path == '/checkout') return 'Checkout';
  if (path == '/checkout/confirmation') return 'Confirmacion';
  return 'Catalogo';
}
