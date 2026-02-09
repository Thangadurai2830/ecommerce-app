import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/order_entity.dart';

abstract class CheckoutRepository {
  Future<Either<Failure, OrderEntity>> placeOrder(List<String> productIds, double total);
  Future<Either<Failure, OrderEntity>> getOrder(String orderId);
}
