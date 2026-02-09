import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failures.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class GetProducts {
  GetProducts(this._repository);

  final ProductRepository _repository;

  Future<Either<Failure, List<ProductEntity>>> call({
    int page = 1,
    int limit = 20,
  }) =>
      _repository.getProducts(page: page, limit: limit);
}
