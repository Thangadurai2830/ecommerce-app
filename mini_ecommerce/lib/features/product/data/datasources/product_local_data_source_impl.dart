import 'package:injectable/injectable.dart';

import '../models/product_model.dart';
import 'product_local_data_source.dart';

@LazySingleton(as: ProductLocalDataSource)
class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  List<ProductModel>? _cache;

  @override
  Future<List<ProductModel>?> getCachedProducts() async => _cache;

  @override
  Future<void> cacheProducts(List<ProductModel> products) async {
    _cache = products;
  }
}
