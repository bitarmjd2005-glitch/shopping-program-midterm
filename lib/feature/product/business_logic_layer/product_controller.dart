import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:midterm_proj/feature/product/data_layer/source/product_service.dart';
import 'package:midterm_proj/feature/product/presentaion_layer/widget/product.dart';

class ProductController extends GetxController {
  RxList<Product> products = <Product>[].obs;
  ProductService productService = ProductService();
  var isloading = false.obs;
  @override
  Future<void> loadproducts({String? productname, int? categoryid}) async {
    try {
      isloading.value = true;
      products.value = await productService.fetchProduct(
        productname: productname,
        categoryid: categoryid,
      );
      isloading.value = false;
      Get.snackbar(
        "done product ",
        "welcom !",
        colorText: Colors.black,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        "fetch product failed",
        e.toString(),
        colorText: Colors.black,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    // isloading.value = true;
    // products.value = await productService.fetchProduct(
    //   productname: productname,
    // );
    // // categoryid: categoryid,);
    // print('عدد المنتجات: ${products.length}');
    // isloading.value = false;
  }
}
