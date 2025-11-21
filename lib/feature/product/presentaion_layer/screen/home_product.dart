// import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:midterm_proj/feature/categegory/busines_logic_layer/category_controller.dart';
import 'package:midterm_proj/feature/favorite/business_logic_layer/favorite_controller.dart';
import 'package:midterm_proj/feature/favorite/presentaion/screen/favorite_screen.dart';
import 'package:midterm_proj/feature/product/business_logic_layer/product_controller.dart';
import 'package:midterm_proj/feature/product/presentaion_layer/widget/product.dart';

class HomeProductt extends StatefulWidget {
  const HomeProductt({super.key});

  @override
  State<HomeProductt> createState() => _HomeProductState();
}

class _HomeProductState extends State<HomeProductt> {
  ProductController productC = Get.put(ProductController());
  TextEditingController searchccontroller = TextEditingController();
  CategoryController categoryController = Get.put(CategoryController());
  FavoriteController favoriteController = Get.put(FavoriteController());
  @override
  void initState() {
    super.initState();
    productC.loadproducts();
    favoriteController.loadfavorites();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Get.to(FavoriteScreen());
              },
              icon: Icon(Icons.favorite, color: Colors.red),
            ),
            SizedBox(
              width: 300,
              child: TextFormField(
                decoration: InputDecoration(label: Text('search')),
                controller: searchccontroller,
                onChanged: (value) {
                  productC.loadproducts(
                    productname: searchccontroller.text,
                    // categoryid: categoryController.categories.id,
                  );
                },
              ),
            ),
          ],
        ),
      ),
      body: 
      // RefreshIndicator(
      //   onRefresh: () {
      //   return productC.loadproducts() ;
      //   },
      //   child:
         SingleChildScrollView(
          child: Column(
            children: [
              Obx(() {
                if (categoryController.isloading.value) {
                  return const CircularProgressIndicator();
                } else {
                  return SizedBox(
                    height: 100,
                    width: 600,
                    child: ListView.builder(
                      // shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      // physics: NeverScrollableScrollPhysics(),
                      itemCount: categoryController.categories.length,
                      itemBuilder: (context, index) {
                        final categorry = categoryController.categories[index];
                        return TextButton(
                          onPressed: () {
                            
                            categoryController.current.value = categorry.id;
                            productC.loadproducts(
                              categoryid: categorry.id,
                            );
                          },
                          child: Text(categorry.name)
                        );
                        //  Container(
                        //   decoration: BoxDecoration(
                        //     color: Colors.white,
                        //     borderRadius: BorderRadius.circular(20),
                        //   ),
                        //   width: 59,
                      },
                    ),
                  );
                }
              }),

              Obx(() {
                if (productC.isloading.value) {
                  return const CircularProgressIndicator();
                } else {
                  return SizedBox(
                    height: 700,
                    width: 500,
                    child: GridView.builder(
                      padding: EdgeInsets.all(10),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.7,
                      ),
                      itemCount: productC.products.length,
                      // physics: NeverScrollableScrollPhysics(),
                      // shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final Produc = productC.products[index];
                        return Container(
                          decoration: BoxDecoration(
                            // border: BoxBorder.all(width: 5),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 5,
                                color: Colors.grey.withValues(alpha: 0.9),
                              ),
                            ],
                            color: const Color.fromARGB(255, 196, 222, 235),
                          ),
                          // height: MediaQuery.of(context).size.height * 0.4,
                          child: Column(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    height: 150,
                                    child: Image.network(
                                      Produc.image,
                                      fit: BoxFit.fitHeight,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      favoriteController.favoriteadd(
                                        productC.products[index].id,
                                      );
                                    },
                                    icon: Icon(
                                      Icons.favorite,
                                      color: Produc.is_favorite
                                          ? Colors.red
                                          : Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              Text(Produc.title),
                              SizedBox(height: 10),
                              Text(Produc.description),
                              SizedBox(height: 8),
                              Text('price: ${Produc.price}'),
                            ],
                          ),
                        );
                        // return Container(
                        //   height: 100,
                        //   width: 100,
                        //   padding: EdgeInsets.all(50),
                        //   margin: EdgeInsets.all(40),
                        //   color: const Color.fromARGB(255, 160, 72, 72),
                        //   child: Text('hiiii'),
                        // );
                      },
                    ),
                  );
                }
              }),
            ],
          ),
        ),
      // ),
    );
  }
}
