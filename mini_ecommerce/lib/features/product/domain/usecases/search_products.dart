import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failures.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class SearchProducts {
  SearchProducts(this._repository);

  final ProductRepository _repository;

  Future<Either<Failure, List<ProductEntity>>> call(String query) =>
      _repository.searchProducts(query);
}
