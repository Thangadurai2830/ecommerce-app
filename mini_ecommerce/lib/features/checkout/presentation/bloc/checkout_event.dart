import 'package:equatable/equatable.dart';

abstract class CheckoutEvent extends Equatable {
  const CheckoutEvent();
  @override
  List<Object?> get props => [];
}

class CheckoutSubmitted extends CheckoutEvent {
  const CheckoutSubmitted(this.productIds, this.total);
  final List<String> productIds;
  final double total;
}
