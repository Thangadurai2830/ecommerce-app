import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_ecommerce/core/errors/failures.dart';
import 'package:mini_ecommerce/features/cart/domain/entities/cart_item_entity.dart';
import 'package:mini_ecommerce/features/cart/domain/repositories/cart_repository.dart';
import 'package:mini_ecommerce/features/product/domain/entities/product_entity.dart';
import 'package:mini_ecommerce/features/product/domain/repositories/product_repository.dart';
import 'package:mini_ecommerce/injection_container.dart';

/// Resets GetIt and registers mocks for unit/widget tests.
void configureTestDependencies() {
  getIt.reset();

  // Register mock implementations (replace with Mockito mocks when needed)
  getIt.registerSingleton<ProductRepository>(_MockProductRepository());
  getIt.registerSingleton<CartRepository>(_MockCartRepository());

  // BLoCs can be created with mocked deps
  // getIt.registerFactory(() => ProductBloc(getIt(), getIt()));
}

class _MockProductRepository implements ProductRepository {
  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts(
          {int page = 1, int limit = 20}) async =>
      const Right(<ProductEntity>[]);

  @override
  Future<Either<Failure, ProductEntity>> getProductById(String id) async =>
      Left(ServerFailure('Not implemented'));

  @override
  Future<Either<Failure, List<ProductEntity>>> searchProducts(
          String query) async =>
      const Right(<ProductEntity>[]);
}

class _MockCartRepository implements CartRepository {
  @override
  Future<Either<Failure, List<CartItemEntity>>> getCart() async =>
      const Right([]);

  @override
  Future<Either<Failure, void>> addToCart(ProductEntity product,
          [int quantity = 1]) async =>
      const Right(null);

  @override
  Future<Either<Failure, void>> removeFromCart(String productId) async =>
      const Right(null);

  @override
  Future<Either<Failure, void>> updateQuantity(
          String productId, int quantity) async =>
      const Right(null);
}

void main() {
  setUp(() {
    configureTestDependencies();
  });

  tearDown(() {
    getIt.reset();
  });

  test('GetIt resolves ProductRepository after test config', () {
    expect(getIt<ProductRepository>(), isNotNull);
  });

  test('GetIt resolves CartRepository after test config', () {
    expect(getIt<CartRepository>(), isNotNull);
  });
}
