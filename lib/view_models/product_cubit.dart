import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/api_service.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ApiService apiService;

  // საწყისი სტატუსი არის Loading
  ProductCubit(this.apiService) : super(ProductLoading());

  Future<void> fetchProducts() async {
    emit(ProductLoading());
    try {
      final products = await apiService.getProducts();
      emit(ProductLoaded(products)); // თუ წარმატებულია, ვაგზავნით მონაცემებს
    } catch (e) {
      emit(ProductError(e.toString())); // თუ ერორია, ვაგზავნით ტექსტს
    }
  }
}
