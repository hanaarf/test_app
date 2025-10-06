import 'package:test_app/models/response/product_model.dart';

abstract class ProductListState {}

class ProductListInitial extends ProductListState {}

class ProductLoading extends ProductListState {}

class ProductListLoaded extends ProductListState {
  final List<ProductModel> products;
  ProductListLoaded(this.products);
}

class ProductListError extends ProductListState {
  final String message;
  ProductListError(this.message);
}