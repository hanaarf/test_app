abstract class ProductCreateState {}

class ProductCreateInitial extends ProductCreateState {}

class ProductCreateLoading extends ProductCreateState {}

class ProductAdded extends ProductCreateState {
  final String message;
  ProductAdded(this.message);
}

class ProductCreateError extends ProductCreateState {
  final String message;
  ProductCreateError(this.message);
}
