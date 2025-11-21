import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:midterm_proj/feature/categegory/data_layer/source/category_service.dart';
import 'package:midterm_proj/feature/categegory/presentaion_later/widget/class_category.dart';

class CategoryController extends GetxController {
  RxBool isloading = false.obs;
  RxList<ClassCategory> categories = <ClassCategory>[].obs;
  CategoryService categoryService = CategoryService();
  RxInt current = 0.obs;
  @override
  void onInit() {
    super.onInit();
    loadcategory();
  }

  Future<void> loadcategory() async {
    try {
      isloading.value = true;
      categories.value = await categoryService.fetchcategory();
      isloading.value = false;
      // Get.snackbar(
      //   "done cate",
      //   "welcom!",
      //   colorText: Colors.black,
      //   snackPosition: SnackPosition.BOTTOM,
      // );
    } catch (e) {
      isloading.value = false;
      Get.snackbar(
        "fetch category failer",
        e.toString(),
        colorText: Colors.black,
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(minutes: 1)
      );
    }
  }
}
