import 'package:flutter/material.dart';

import '../../domain/entities/product_entity.dart';
import 'product_card.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({
    required this.products,
    this.onProductTap,
    this.onAddToCart,
    super.key,
  });

  final List<ProductEntity> products;
  final void Function(ProductEntity)? onProductTap;
  final void Function(ProductEntity)? onAddToCart;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          product: product,
          onTap: onProductTap != null ? () => onProductTap!(product) : null,
          onAddToCart: onAddToCart != null ? () => onAddToCart!(product) : null,
        );
      },
    );
  }
}
