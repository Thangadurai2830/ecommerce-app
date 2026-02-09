import 'package:equatable/equatable.dart';

import '../../../cart/domain/entities/cart_item_entity.dart';

class OrderEntity extends Equatable {
  const OrderEntity({
    required this.id,
    required this.items,
    required this.total,
    this.status = 'pending',
  });

  final String id;
  final List<CartItemEntity> items;
  final double total;
  final String status;

  @override
  List<Object?> get props => [id, items, total, status];
}
