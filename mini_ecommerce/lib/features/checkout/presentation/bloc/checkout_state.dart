import 'package:equatable/equatable.dart';

import '../../domain/entities/order_entity.dart';

abstract class CheckoutState extends Equatable {
  const CheckoutState();
  @override
  List<Object?> get props => [];
}

class CheckoutInitial extends CheckoutState {}

class CheckoutLoading extends CheckoutState {}

class CheckoutSuccess extends CheckoutState {
  const CheckoutSuccess(this.order);
  final OrderEntity order;
}

class CheckoutError extends CheckoutState {
  const CheckoutError(this.message);
  final String message;
}
