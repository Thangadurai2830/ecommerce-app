import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/checkout_repository.dart';

@LazySingleton(as: CheckoutRepository)
class CheckoutRepositoryImpl implements CheckoutRepository {
  @override
  Future<Either<Failure, OrderEntity>> placeOrder(
    List<String> productIds,
    double total,
  ) async {
    return Right(OrderEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: [],
      total: total,
      status: 'placed',
    ));
  }

  @override
  Future<Either<Failure, OrderEntity>> getOrder(String orderId) async {
    return Left(const ServerFailure('Not implemented'));
  }
}
