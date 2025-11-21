import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:midterm_proj/feature/auth/busines_logic_layer/auth_controller.dart';
import 'package:pinput/pinput.dart';

class opts extends StatefulWidget {
  opts({super.key, required this.phone});
  final String phone;
  @override
  State<opts> createState() => _opttState();
}

class _opttState extends State<opts> {
  AuthController authController = Get.put(AuthController());
  TextEditingController otpcontroller = TextEditingController();
  // TextEditingController tryopt=TextEditingController();
  final GlobalKey<FormState> keyform = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // TextFormField(
          //  keyboardType: TextInputType.number,
          //  controller: tryopt,
          // ),
          Padding(
            padding: EdgeInsetsGeometry.all(40),
            child: Form(
              child: Pinput(
                length: 5,
                validator: (value) {
                  if (value==null||value.isEmpty) {
                    return 'enter the opt';
                  } else {
                    return null;
                  }
                },
                controller: otpcontroller,
              ),
            ),
          ),
          SizedBox(height: 30),
          Obx(() {
            if (authController.isloading.value) {
              return const CircularProgressIndicator();
            } else {
              return ElevatedButton(
                onPressed: () {
                  // if (keyform.currentState!.validate()) {
                  authController.opt(widget.phone, otpcontroller.text);
                  // }
                },
                child: Text('انتقال '),
              );
            }
          }),
        ],
      ),
    );
  }
}
