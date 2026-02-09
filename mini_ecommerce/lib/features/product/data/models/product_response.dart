import 'product_model.dart';

/// API response wrapper for product list (paginated or list endpoints).
class ProductResponse {
  const ProductResponse({
    required this.data,
    this.total,
    this.page,
    this.limit,
  });

  final List<ProductModel> data;
  final int? total;
  final int? page;
  final int? limit;

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    final list = json['data'] as List<dynamic>? ?? json['products'] as List<dynamic>? ?? <dynamic>[];
    return ProductResponse(
      data: list
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int?,
      page: json['page'] as int?,
      limit: json['limit'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'data': data.map((e) => e.toJson()).toList(),
        if (total != null) 'total': total,
        if (page != null) 'page': page,
        if (limit != null) 'limit': limit,
      };
}
