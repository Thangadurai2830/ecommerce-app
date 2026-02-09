import 'package:equatable/equatable.dart';

/// Business entity representing a product.
class ProductEntity extends Equatable {
  const ProductEntity({
    required this.id,
    required this.title,
    required this.price,
    this.description,
    this.imageUrl,
  });

  final String id;
  final String title;
  final double price;
  final String? description;
  final String? imageUrl;

  @override
  List<Object?> get props => [id, title, price, description, imageUrl];
}
