import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/blocs/Product/detail/product_detail_event.dart';
import 'package:test_app/blocs/Product/detail/product_detail_state.dart';
import 'package:test_app/repositori/ProductRepositori.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  final Productrepositori repository;

  ProductDetailBloc({required this.repository})
    : super(ProductDetailInitial()) {
    on<FetchProductDetail>(_onFetchProductDetail);
  }

  void _onFetchProductDetail(
    FetchProductDetail event,
    Emitter<ProductDetailState> emit,
  ) async {
    emit(ProductDetailLoading());
    try {
      final product = await repository.getProductDetail(event.productId);
      emit(ProductDetailLoaded(product));
    } catch (e) {
      emit(ProductDetailError(e.toString()));
    }
  }
}
