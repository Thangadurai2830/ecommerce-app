import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/empty_states/empty_state.dart';
import '../../../../core/widgets/loaders/app_loader.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../cart/presentation/bloc/cart_event.dart';
import '../bloc/product_bloc.dart';
import '../bloc/product_state.dart';
import '../pages/product_detail_page.dart';
import '../widgets/product_grid_style.dart';

/// Full-screen Products grid with design app bar (search, cart).
class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.shopping_bag_outlined), onPressed: () {}),
        ],
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) return const Center(child: AppLoader());
          if (state is ProductError) return EmptyState(message: state.message);
          if (state is ProductLoaded) {
            final products = state.products;
            if (products.isEmpty) return const EmptyState(message: 'No products found.');
            return ProductGridStyle(
              products: products,
              onProductTap: (p) => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ProductDetailPage(product: p),
                ),
              ),
              onAddToCart: (p) {
                context.read<CartBloc>().add(CartItemAdded(p));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${p.title} added to cart')),
                );
              },
            );
          }
          return const EmptyState(message: 'Load products.');
        },
      ),
    );
  }
}
