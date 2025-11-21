import 'package:dio/dio.dart';
import 'package:midterm_proj/feature/product/presentaion_layer/widget/product.dart';

class ProductService {
  Dio dio = Dio();
  Future<List<Product>> fetchProduct({
    String? productname,
    int? categoryid,
  }) async {
    try {
      final Response response = await dio.get(
        'https://training.tamkeen-dev.com/herafi/public/api/product',
        queryParameters: {
          if (productname != null )
            "search": productname,
          if (categoryid != null) "category_id": categoryid,
        },
      );
      print('Response status: ${response.statusCode}');
      print('Response data: ${response.data}');
      if (response.statusCode == 200) {
        return Product.fromjsonList(response.data);
      } else {
        return [];
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error . please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }

  // Future<List<Product>> fetchfilter({
  //   String? productname,
  //   int? categoryid,
  // }) async {
  //   final Response response = await dio.get(
  //     '',
  //     queryParameters: {
  //       if (productname != null) "search": productname,
  //       if (categoryid != null) "category_id": categoryid,
  //     },
  //   );
  //   if (response.statusCode == 200) {
  //     return Product.fromjsonList(response.data);
  //   } else {
  //     return [];
  //   }
  // }
}
