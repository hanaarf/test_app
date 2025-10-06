abstract class ProductUpdateState {}

class ProductUpdateInitial extends ProductUpdateState {}

class ProductUpdateLoading extends ProductUpdateState {}

class ProductUpdateSuccess extends ProductUpdateState {
  final String message;

  ProductUpdateSuccess(this.message);
}

class ProductUpdateError extends ProductUpdateState {
  final String message;

  ProductUpdateError(this.message);
}
