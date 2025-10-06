
import 'package:test_app/models/request/product_request.dart';

abstract class ProductCreateEvent {}

class AddProduct extends ProductCreateEvent {
  final ProductRequest productRequest;

  AddProduct(this.productRequest);
}
