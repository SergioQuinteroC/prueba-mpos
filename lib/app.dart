import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/network/api_client.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'features/checkout/presentation/bloc/checkout_bloc.dart';
import 'features/products/data/datasources/product_remote_datasource.dart';
import 'features/products/data/repositories/product_repository_impl.dart';
import 'features/products/domain/usecases/get_products.dart';
import 'features/products/presentation/bloc/product_bloc.dart';

class App extends StatelessWidget {
  App({super.key});

  final ApiClient _apiClient = ApiClient();
  late final ProductRemoteDataSource _productRemoteDataSource =
      ProductRemoteDataSourceImpl(_apiClient);
  late final ProductRepositoryImpl _productRepository = ProductRepositoryImpl(
    _productRemoteDataSource,
  );
  late final GetProducts _getProducts = GetProducts(_productRepository);
  final GoRouter _router = createAppRouter();

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider<GetProducts>.value(value: _getProducts)],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => CartBloc()),
          BlocProvider(
            create: (context) =>
                ProductBloc(context.read<GetProducts>())
                  ..add(const ProductsFetched()),
          ),
          BlocProvider(create: (_) => CheckoutBloc()),
        ],
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Shopping Cart',
          theme: AppTheme.light,
          routerConfig: _router,
        ),
      ),
    );
  }
}
