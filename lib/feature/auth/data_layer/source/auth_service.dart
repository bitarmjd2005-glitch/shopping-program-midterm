import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

class AuthService {
  final box = GetStorage();
  Dio dio = Dio();
  Future<bool> login({required String phone}) async {
    try {
      Response response = await dio.post(
        'https://training.tamkeen-dev.com/herafi/public/api/login',
        data: {'phone': phone},
        options: Options(headers: {'Accept': 'application/json'}),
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

  Future<bool> opt(String phone, String otp) async {
    try {
      Response response = await dio.post(
        'https://training.tamkeen-dev.com/herafi/public/api/verify',
        data: {"phone": phone, "otp": otp},
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200) {
        box.write("token", response.data["data"]["token"]);
        return true;
        // return response.data["token"];
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error, please check u internt';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }
  // Future <String> tpto()async{

  // }
  Future<bool> register(String name, String phone, String email) async {
    try {
      Response response = await dio.post(
        'https://training.tamkeen-dev.com/herafi/public/api/register',
        data: {'name': name, 'phone': phone, 'email': email},
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200) {
        box.write("token", response.data["data"]["token"]);
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error, please check u internt';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }
}
// import 'package:dio/dio.dart';
// import 'package:get/get.dart';
// import 'package:get/state_manager.dart';
// import 'package:midterm_proj/feature/auth/presentaion_layer/screen/done.dart';

// class AuthService {
//   Dio dio = Dio();

//   Future<bool> login({required String phone}) async {
//     Response response = await dio.post(
//       'https://training.tamkeen-dev.com/herafi/public/api/login',
//       data: {'phone': phone},
//       options: Options(headers: {'Accept': 'application/json'}),
//     );

//     if (response.statusCode == 200) {
//       // final data = response.data;
//       // Get.to(Done());
//       return true;
//     } else {
//       return false;
//     }
//   }
// }
