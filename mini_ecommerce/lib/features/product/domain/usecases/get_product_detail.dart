import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failures.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class GetProductDetail {
  GetProductDetail(this._repository);

  final ProductRepository _repository;

  Future<Either<Failure, ProductEntity>> call(String id) =>
      _repository.getProductById(id);
}
