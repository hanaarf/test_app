import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/blocs/Product/delete/product_delete_event.dart';
import 'package:test_app/blocs/Product/delete/product_delete_state.dart';
import 'package:test_app/repositori/ProductRepositori.dart';

class ProductDeleteBloc extends Bloc<ProductDeleteEvent, ProductDeleteState> {
  final Productrepositori repository;

  ProductDeleteBloc({required this.repository})
    : super(ProductDeleteInitial()) {
    on<DeleteProduct>(_onDeleteProduct);
  }

  void _onDeleteProduct(
    DeleteProduct event,
    Emitter<ProductDeleteState> emit,
  ) async {
    emit(ProductDeleteLoading());
    try {
      await repository.deleteProduct(event.productId);
      emit(ProductDeleteSuccess('Product deleted successfully'));
    } catch (e) {
      emit(ProductDeleteError(e.toString()));
    }
  }
}
