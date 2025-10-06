abstract class ProductDeleteEvent {}

class DeleteProduct extends ProductDeleteEvent {
  final String productId;

  DeleteProduct(this.productId);
}
