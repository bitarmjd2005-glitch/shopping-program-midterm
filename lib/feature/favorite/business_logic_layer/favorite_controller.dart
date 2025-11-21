import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:midterm_proj/feature/favorite/data_layer/source/favorite_service.dart';
import 'package:midterm_proj/feature/favorite/presentaion/widget/favorite.dart';

class FavoriteController extends GetxController {
  RxBool islaoding = false.obs;
  FavoriteService favoriteService = FavoriteService();
  RxList<Favorite> favorites = <Favorite>[].obs;
  @override

  Future<void> loadfavorites() async {
    try {
      islaoding.value = true;
      favorites.value = await favoriteService.fetchfavorite();
      islaoding.value = false;
    } catch (e) {
      islaoding.value = false;
      // Get.snackbar("failed load", e.toString());
    }
  }

  Future<void> favoriteadd(int idproduct) async {
    try {
      islaoding.value = false;
      bool success = await favoriteService.addTofav(idproduct);
      islaoding.value = true;
      if (success) {
        Get.snackbar(
          'done add to fav',
          'welcome !',
          colorText: Colors.black,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      islaoding.value = false;
      Get.snackbar(
        'add to fav failed',
        e.toString(),
        colorText: Colors.black,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
  Future <void> delete()async{}
}
