abstract class ProductDeleteState {}

class ProductDeleteInitial extends ProductDeleteState {}

class ProductDeleteLoading extends ProductDeleteState {}

class ProductDeleteSuccess extends ProductDeleteState {
  final String message;

  ProductDeleteSuccess(this.message);
}

class ProductDeleteError extends ProductDeleteState {
  final String message;

  ProductDeleteError(this.message);
}
