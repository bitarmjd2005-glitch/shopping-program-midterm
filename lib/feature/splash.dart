import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:midterm_proj/feature/auth/presentaion_layer/screen/login_screen.dart';
import 'package:midterm_proj/feature/product/presentaion_layer/screen/home_product.dart';
import 'package:midterm_proj/yy.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  final box = GetStorage();
  @override
  void initState() {
    super.initState();
    checktoken();
  }

  Future<void> checktoken() async {
    await Future.delayed(Duration(seconds: 1));
    if (box.read('token') != null) {
      Get.off(HomeProductt());
    } else {
      Get.off(LoginScreen());
    }
  }

  Widget build(BuildContext context) {
     return Scaffold(
      backgroundColor: const Color.fromARGB(182, 207, 225, 239),
      body: Center(
        child: Column(
          children: [
            Icon(Icons.light_mode_outlined, size: 250),
            Text('flutter', style: TextStyle(fontSize: 150)),
          ],
        ),
      ),
    );
  }
}
