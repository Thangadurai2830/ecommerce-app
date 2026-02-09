import 'package:equatable/equatable.dart';

import '../../domain/entities/product_entity.dart';

abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  const ProductLoaded(this.products, {this.hasMore = true});
  final List<ProductEntity> products;
  final bool hasMore;
}

class ProductError extends ProductState {
  const ProductError(this.message);
  final String message;
}
