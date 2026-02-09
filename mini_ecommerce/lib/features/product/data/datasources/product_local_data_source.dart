import '../models/product_model.dart';

/// Local data source contract for products (cache, Hive, etc.).
abstract class ProductLocalDataSource {
  Future<List<ProductModel>?> getCachedProducts();
  Future<void> cacheProducts(List<ProductModel> products);
}
