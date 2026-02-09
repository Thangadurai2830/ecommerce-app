import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repositories/cart_repository.dart';
import 'cart_event.dart';
import 'cart_state.dart';

@injectable
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc(this._repository) : super(CartInitial()) {
    on<CartLoadRequested>(_onLoad);
    on<CartItemAdded>(_onItemAdded);
    on<CartItemRemoved>(_onItemRemoved);
  }

  final CartRepository _repository;

  Future<void> _onLoad(CartLoadRequested event, Emitter<CartState> emit) async {
    emit(CartLoading());
    final result = await _repository.getCart();
    result.fold(
      (f) => emit(CartError(f.message)),
      (items) => emit(CartLoaded(items)),
    );
  }

  Future<void> _onItemAdded(CartItemAdded event, Emitter<CartState> emit) async {
    final result = await _repository.addToCart(event.product, event.quantity);
    result.fold(
      (f) => emit(CartError(f.message)),
      (_) => add(const CartLoadRequested()),
    );
  }

  Future<void> _onItemRemoved(CartItemRemoved event, Emitter<CartState> emit) async {
    final result = await _repository.removeFromCart(event.productId);
    result.fold(
      (f) => emit(CartError(f.message)),
      (_) => add(const CartLoadRequested()),
    );
  }
}
