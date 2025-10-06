import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/blocs/Product/create/product_create_event.dart';
import 'package:test_app/blocs/Product/create/product_create_state.dart';
import 'package:test_app/repositori/ProductRepositori.dart';

class ProductCreateBloc extends Bloc<ProductCreateEvent, ProductCreateState> {
  final Productrepositori repository;

  ProductCreateBloc({required this.repository}) : super(ProductCreateInitial()) {
    on<AddProduct>((event, emit) async {
      emit(ProductCreateLoading());
      try {
        await repository.addProduct(event.productRequest);
        emit(ProductAdded('Product berhasil ditambahkan'));
      } catch (e) {
        emit(ProductCreateError(e.toString()));
      }
    });
  }
}
