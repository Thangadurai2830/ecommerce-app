import 'package:injectable/injectable.dart';

import '../models/product_model.dart';
import 'product_remote_data_source.dart';

@LazySingleton(as: ProductRemoteDataSource)
class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  @override
  Future<List<ProductModel>> getProducts({int page = 1, int limit = 20}) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return [
      const ProductModel(
        id: '1',
        title: 'Sample Product 1',
        price: 9.99,
        description: 'Description 1',
      ),
      const ProductModel(
        id: '2',
        title: 'Sample Product 2',
        price: 19.99,
        description: 'Description 2',
      ),
    ];
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return const ProductModel(
      id: '1',
      title: 'Sample Product',
      price: 9.99,
      description: 'Detail description',
    );
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (query.isEmpty) return [];
    return [
      const ProductModel(
        id: '1',
        title: 'Sample Product 1',
        price: 9.99,
      ),
    ];
  }
}
