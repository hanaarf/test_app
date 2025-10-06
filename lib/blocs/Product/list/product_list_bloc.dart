import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/blocs/Product/list/product_list_event.dart';
import 'package:test_app/blocs/Product/list/product_list_state.dart';
import 'package:test_app/repositori/ProductRepositori.dart';

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  final Productrepositori repository;

  ProductListBloc({required this.repository}) : super(ProductListInitial()) {
    on<FetchProductListLimited>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await repository.getProductsLimit();
        emit(ProductListLoaded(products));
      } catch (e) {
        emit(ProductListError(e.toString()));
      }
    });

    on<FetchProductList>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await repository.getProducts();
        emit(ProductListLoaded(products));
      } catch (e) {
        emit(ProductListError(e.toString()));
      }
    });
  }
}
