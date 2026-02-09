import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/loaders/app_loader.dart';
import '../../features/cart/presentation/bloc/cart_bloc.dart';
import '../../features/cart/presentation/bloc/cart_event.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/product/domain/entities/product_entity.dart';
import '../../features/product/presentation/bloc/product_bloc.dart';
import '../../features/product/presentation/bloc/product_state.dart';
import '../../features/product/presentation/pages/product_detail_page.dart';
import '../../features/product/presentation/pages/products_page.dart';
import '../../features/product/presentation/widgets/product_card_compact.dart';
import 'category_chip.dart';
import 'sale_banner.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zeymur Store'),
        leading: IconButton(
          icon: const Icon(Icons.search),
          onPressed: () => _openProducts(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () => _openCart(context),
          ),
        ],
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) return const Center(child: AppLoader());
          if (state is ProductError) {
            return Center(child: Text(state.message));
          }
          if (state is ProductLoaded) {
            final products = state.products;
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SaleBanner(),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        CategoryChip(label: 'Accessories', icon: Icons.watch, onTap: () => _openProducts(context)),
                        CategoryChip(label: 'Hoodies', icon: Icons.checkroom, onTap: () => _openProducts(context)),
                        CategoryChip(label: 'Others', icon: Icons.category, onTap: () => _openProducts(context)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  _SectionHeader(
                    title: 'Featured Items',
                    onShowAll: () => _openProducts(context),
                  ),
                  SizedBox(
                    height: 280,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: products.length,
                      itemBuilder: (context, i) {
                        final p = products[i];
                        return ProductCardCompact(
                          product: p,
                          rating: 4.0,
                          reviewCount: (i % 3) + 1,
                          onTap: () => _openProductDetail(context, p),
                          onAddToCart: () => _addToCart(context, p),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  _SectionHeader(
                    title: 'Popular Items',
                    onShowAll: () => _openProducts(context),
                  ),
                  SizedBox(
                    height: 280,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: products.length,
                      itemBuilder: (context, i) {
                        final p = products[i];
                        return ProductCardCompact(
                          product: p,
                          rating: 4.5,
                          reviewCount: (i % 5) + 1,
                          onTap: () => _openProductDetail(context, p),
                          onAddToCart: () => _addToCart(context, p),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          }
          return const Center(child: Text('Pull to load'));
        },
      ),
    );
  }

  void _openProducts(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: context.read<ProductBloc>(),
          child: const ProductsPage(),
        ),
      ),
    );
  }

  void _openProductDetail(BuildContext context, ProductEntity product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailPage(product: product),
      ),
    );
  }

  void _addToCart(BuildContext context, ProductEntity product) {
    context.read<CartBloc>().add(CartItemAdded(product));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.title} added to cart')),
    );
  }

  void _openCart(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: context.read<CartBloc>(),
          child: const CartPage(),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.onShowAll});

  final String title;
  final VoidCallback onShowAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(
            onPressed: onShowAll,
            child: const Text('Show All', style: TextStyle(color: AppColors.orange)),
          ),
        ],
      ),
    );
  }
}
