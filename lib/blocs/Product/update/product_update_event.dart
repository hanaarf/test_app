import 'package:test_app/models/request/product_request.dart';

abstract class ProductUpdateEvent {}

class UpdateProduct extends ProductUpdateEvent {
  final String productId;
  final ProductRequest productRequest;

  UpdateProduct(this.productId, this.productRequest);
}
