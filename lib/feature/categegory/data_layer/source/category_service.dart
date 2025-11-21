import 'package:dio/dio.dart';
import 'package:flutter/rendering.dart';
import 'package:midterm_proj/feature/categegory/presentaion_later/widget/class_category.dart';

class CategoryService {
  Dio dio = Dio();
  Future<List<ClassCategory>> fetchcategory() async {
    try {
     final Response response = await dio.get('https://training.tamkeen-dev.com/herafi/public/api/category',
      );
      if (response.statusCode == 200) {
        return ClassCategory.fromjsonList(response.data);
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
}
