import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/blocs/Product/update/product_update_event.dart';
import 'package:test_app/blocs/Product/update/product_update_state.dart';
import 'package:test_app/repositori/ProductRepositori.dart';

class ProductUpdateBloc extends Bloc<ProductUpdateEvent, ProductUpdateState> {
  final Productrepositori repository;

  ProductUpdateBloc({required this.repository})
    : super(ProductUpdateInitial()) {
    on<UpdateProduct>(_onUpdateProduct);
  }

  void _onUpdateProduct(UpdateProduct event,Emitter<ProductUpdateState> emit,
  ) async {
    emit(ProductUpdateLoading());
    try {
      await repository.updateProduct(event.productId, event.productRequest);
      emit(ProductUpdateSuccess('Product updated successfully!'));
    } catch (e) {
      emit(ProductUpdateError(e.toString()));
    }
  }
}
