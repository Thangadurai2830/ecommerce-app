import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/empty_states/empty_state.dart';
import '../../../../core/widgets/loaders/app_loader.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../cart/presentation/bloc/cart_event.dart';
import '../bloc/product_bloc.dart';
import '../bloc/product_state.dart';
import '../pages/product_detail_page.dart';
import '../widgets/product_grid.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) return const AppLoader();
        if (state is ProductError) {
          return EmptyState(message: state.message);
        }
        if (state is ProductLoaded) {
          final products = state.products;
          if (products.isEmpty) {
            return const EmptyState(message: 'No products found.');
          }
          return ProductGrid(
            products: products,
            onProductTap: (product) => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => ProductDetailPage(product: product),
              ),
            ),
            onAddToCart: (product) {
              context.read<CartBloc>().add(CartItemAdded(product));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${product.title} added to cart')),
              );
            },
          );
        }
        return const EmptyState(message: 'Pull to load products.');
      },
    );
  }
}
