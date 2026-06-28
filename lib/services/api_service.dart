import 'package:dio/dio.dart';
import '../models/product_model.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<List<Product>> getProducts() async {
    try {
      // Dio-ს გამოყენება გარე API-სთვის (ლექტორის მოთხოვნა #4)
      final response = await _dio.get('https://fakestoreapi.com/products');

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('სერვერმა დააბრუნა ერორი: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('მონაცემების წამოღება ვერ მოხერხდა: $e');
    }
  }
}
