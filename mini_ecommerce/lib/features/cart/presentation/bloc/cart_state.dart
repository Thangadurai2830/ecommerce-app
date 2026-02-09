import 'package:equatable/equatable.dart';

import '../../domain/entities/cart_item_entity.dart';

abstract class CartState extends Equatable {
  const CartState();
  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  const CartLoaded(this.items);
  final List<CartItemEntity> items;
}

class CartError extends CartState {
  const CartError(this.message);
  final String message;
}
