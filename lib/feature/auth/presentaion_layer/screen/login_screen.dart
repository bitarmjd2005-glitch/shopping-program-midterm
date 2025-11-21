// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_instance/get_instance.dart';
// import 'package:get/state_manager.dart';
// import 'package:midterm_proj/feature/auth/busines_logic_layer/auth_controller.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//  final AuthController authController = Get.put(AuthController());
//     final GlobalKey<FormState> keyform = GlobalKey<FormState>();
//  final TextEditingController phone_controller = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Form(
//         key:keyform ,
//         child: Column(
//           children: [
//             Center(child: Text('LOGIN')),
//             TextFormField(
//               controller: phone_controller,
//               keyboardType: TextInputType.phone,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 label: Text(' enter your phone'),
//                 prefix: Icon(Icons.phone),
//               ),
//               // validator: (value) {
//               //   if (value == null || value.length < 10) {
//               //     return "enter your phone";
//               //   } else {
//               //     return null;
//               //   }
//               // },
//             ),
//             SizedBox(height: 20),

//             Obx(() {
//               if (authController.isloading.value) {
//                 return const CircularProgressIndicator();
//               } else {
//                 return ElevatedButton(
//                   onPressed: () {
//                     authController.login(phone_controller.text);
//                   },
//                   child: Text('تسجيل دخول '),
//                 );
//               }
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:midterm_proj/feature/auth/busines_logic_layer/auth_controller.dart';
import 'package:midterm_proj/feature/auth/presentaion_layer/screen/register.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final AuthController authController = Get.put(AuthController());
  final TextEditingController phonecontoller = TextEditingController();
  final GlobalKey<FormState> keyform = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Form(
              key: keyform,
              child: TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 10) {
                    return 'enter right phone';
                  } else {
                    return null;
                  }
                },
                controller: phonecontoller,
                decoration: const InputDecoration(
                  labelText: 'PhoneNumber',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 40),

            Obx(() {
              if (authController.isloading.value
              ) {
                return const CircularProgressIndicator();
              } else {
                return SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (keyform.currentState!.validate()) {
                        authController.login(
                          phonecontoller.text,
                          // emailController.text.trim(),
                          // passwordController.text.trim(),
                        );
                      }
                    },
                    child: const Text('تسجيل الدخول'),
                  ),
                );
              }
            }),

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.to(Register());
                },
                child: Text('creat acount'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
