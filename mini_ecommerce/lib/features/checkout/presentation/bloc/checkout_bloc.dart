import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repositories/checkout_repository.dart';
import 'checkout_event.dart';
import 'checkout_state.dart';

@injectable
class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc(this._repository) : super(CheckoutInitial()) {
    on<CheckoutSubmitted>(_onSubmit);
  }

  final CheckoutRepository _repository;

  Future<void> _onSubmit(CheckoutSubmitted event, Emitter<CheckoutState> emit) async {
    emit(CheckoutLoading());
    final result = await _repository.placeOrder(event.productIds, event.total);
    result.fold(
      (f) => emit(CheckoutError(f.message)),
      (order) => emit(CheckoutSuccess(order)),
    );
  }
}
