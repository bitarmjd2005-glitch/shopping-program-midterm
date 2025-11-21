import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:midterm_proj/feature/favorite/presentaion/widget/favorite.dart';

class FavoriteService {
  Dio dio = Dio();
  final box = GetStorage();
  Future<List<Favorite>> fetchfavorite() async {
    try {
      final Response response = await dio.get(
        'https://training.tamkeen-dev.com/herafi/public/api/favorite',
        options: Options(
          headers: {
            'Accept': 'application/json',
            "Authorization": "Bearer ${box.read("token")}",
          },
        ),
      );

      if (response.statusCode == 200) {
        return Favorite.fromjsonList(response.data);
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

  Future<bool> addTofav(int productId) async {
    try {
      Response response = await dio.post(
        "https://training.tamkeen-dev.com/herafi/public/api/favorite",
        data: {"product_id": productId},
        options: Options(
          headers: {
            'Accept': 'application/json',
            "Authorization":  "Bearer ${box.read("token")}",
          },
        ),
      );
      if (response.statusCode == 200) {
        // if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
        // log(response.data);
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw 'connection error . please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error:$e';
    }
  }

  Future<bool> delfromfav(int productId) async {
    try {
      Response response = await dio.get(
        "https://training.tamkeen-dev.com/herafi/public/api/favorite/$productId",
        // مافيها body يعني مافي data
        // data: {
        //   "product_id":productId
        // },
        options: Options(
          headers: {
            'Accept': 'application/json',
            "Authorization": "Bearer ${box.read("token")}",
          },
        ),
      );
      if (response.statusCode == 200) {
        // if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
        // log(response.data);
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw 'connection error . please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error:$e';
    }
  }
}
