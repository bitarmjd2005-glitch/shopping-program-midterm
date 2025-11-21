import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:midterm_proj/feature/auth/busines_logic_layer/auth_controller.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  AuthController authController = AuthController();
  TextEditingController namec = TextEditingController();
  TextEditingController phonec = TextEditingController();
  TextEditingController emailc = TextEditingController();
  final GlobalKey<FormState> keyform = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(40),
        child: Form(
          key: keyform,
          child: Column(
            children: [
              TextFormField(
                controller: namec,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  label: Text('enter your name'),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 2) {
                    return 'enter your name!';
                  }
                },
              ),
              TextFormField(
                controller: phonec,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  label: Text('enter your phone'),
                  prefixIcon: Icon(Icons.phone),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 10) {
                    return 'enter your phone !';
                  }
                },
              ),
              TextFormField(
                controller: emailc,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  label: Text('enter your email'),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty ||
                      value.contains('@email')) {
                    return 'enter your email!';
                  }
                },
              ),
              Obx(() {
                if (authController.isloading.value) {
                  return const CircularProgressIndicator();
                } else {
                return  ElevatedButton(
                    onPressed: () {
                      if (keyform.currentState!.validate()) {
                        authController.register(
                          namec.text,
                          phonec.text,
                          emailc.text,
                        );
                      }
                    },
                    child: Text('تم'),
                  );
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}
