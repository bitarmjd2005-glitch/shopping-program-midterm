import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:midterm_proj/feature/auth/data_layer/source/auth_service.dart';
import 'package:midterm_proj/feature/auth/presentaion_layer/screen/opt.dart';
import 'package:midterm_proj/feature/product/presentaion_layer/screen/home_product.dart';
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  final AuthService authService = AuthService();
  RxBool isloading = false.obs;
  Future<void> login(String phone) async {
    try {
      isloading.value = true;
      bool success = await authService.login(phone: phone);
      isloading.value = false;
      if (success) {
        Get.snackbar(
          'login successful',
          'welcome!',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        Get.off(opts(phone: phone));
        log('trueeee');
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'login failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }

  Future<void> opt(String phone, String opt) async {
    try {
      isloading.value = true;
      // bool successopt = await authService.opt(phone, opt);
      bool success  = await authService.opt(phone, opt);
      isloading.value = false;
      if (success ) {
        Get.snackbar(
          'opt successull',
          'welcome !',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        Get.off(HomeProductt());
        log('true opt');
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'login failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,

      );
    }
  }

  Future<void> register(String name, String phone, String email) async {
    try {
      isloading.value = true;
       bool success = await authService.register(name, phone, email);
      
      isloading.value = false;
      if (success) {
        Get.snackbar(
          'register success',
          'welcome!',
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.black,
        );
        Get.off(HomeProductt());
      }
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        'login failed',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.black,
      );
    }
  }
}
// import 'dart:developer';

// import 'package:get/get.dart';
// import 'package:midterm_proj/feature/auth/presentaion_layer/screen/done.dart';


// class AuthController extends GetxController {
//   final AuthService _authService = AuthService();
//   RxBool isloading = false.obs;
//   // RxBool isError = false.obs;
//   Future<void> login(String phone) async {
    
//       isloading.value = true;
//       // isError.value = false;

//       bool success = await _authService.login(
//         phone: phone,
//       );

//         isloading.value = false;
//       if (success) {
//         Get.to(Done());
//         log("Success");

//       } else {
//         log("error");
//         // isError.value = true;
//       }
    
//   }
