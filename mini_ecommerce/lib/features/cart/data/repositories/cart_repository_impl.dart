import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../../product/domain/entities/product_entity.dart';

@LazySingleton(as: CartRepository)
class CartRepositoryImpl implements CartRepository {
  final List<CartItemEntity> _items = [];

  @override
  Future<Either<Failure, List<CartItemEntity>>> getCart() async {
    return Right(List.from(_items));
  }

  @override
  Future<Either<Failure, void>> addToCart(ProductEntity product, [int quantity = 1]) async {
    final index = _items.indexWhere((e) => e.product.id == product.id);
    if (index >= 0) {
      _items[index] = CartItemEntity(
        product: _items[index].product,
        quantity: _items[index].quantity + quantity,
      );
    } else {
      _items.add(CartItemEntity(product: product, quantity: quantity));
    }
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> removeFromCart(String productId) async {
    _items.removeWhere((e) => e.product.id == productId);
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> updateQuantity(String productId, int quantity) async {
    final index = _items.indexWhere((e) => e.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index] = CartItemEntity(
          product: _items[index].product,
          quantity: quantity,
        );
      }
    }
    return const Right(null);
  }
}
