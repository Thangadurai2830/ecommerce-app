import 'package:equatable/equatable.dart';

import '../../../product/domain/entities/product_entity.dart';

class CartItemEntity extends Equatable {
  const CartItemEntity({
    required this.product,
    required this.quantity,
  });

  final ProductEntity product;
  final int quantity;

  @override
  List<Object?> get props => [product, quantity];
}
