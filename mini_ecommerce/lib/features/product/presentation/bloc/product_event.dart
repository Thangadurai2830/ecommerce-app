import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

class ProductLoadRequested extends ProductEvent {
  const ProductLoadRequested({this.page = 1});
  final int page;
}

class ProductSearchRequested extends ProductEvent {
  const ProductSearchRequested(this.query);
  final String query;
}
