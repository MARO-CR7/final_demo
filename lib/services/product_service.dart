import 'package:dio/dio.dart';
import 'package:final_demo/models/product_model.dart';

class ProductService {
  static Dio dio = Dio();

  static Future<Product> getAll()async{
    try{
      Response response = await dio.get("https://e-shoppingapi.runasp.net/api/products");

      return Product.fromJson(response.data);
    }on DioException catch(dioError) {
      throw Exception(dioError.message);
    }catch(other) {
      throw Exception(other.toString());
    }
  }
}