import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../product/domain/entities/product_entity.dart';
import '../entities/cart_item_entity.dart';

abstract class CartRepository {
  Future<Either<Failure, List<CartItemEntity>>> getCart();
  Future<Either<Failure, void>> addToCart(ProductEntity product, [int quantity = 1]);
  Future<Either<Failure, void>> removeFromCart(String productId);
  Future<Either<Failure, void>> updateQuantity(String productId, int quantity);
}
