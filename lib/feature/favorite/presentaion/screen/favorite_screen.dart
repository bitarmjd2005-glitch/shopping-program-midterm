import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:midterm_proj/feature/favorite/business_logic_layer/favorite_controller.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  FavoriteController favoriteController = Get.put(FavoriteController());
  @override
   void initState() {
    super.initState();
   favoriteController.loadfavorites();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('F A V O R I T E ')),
      body: 
      // SingleChildScrollView(
      //   child: Column(
      //     children: [
            ListView.builder(
              itemCount: favoriteController.favorites.length,
              itemBuilder: (context, index) {
                final fav = favoriteController.favorites[index];
                return Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Row(children: [
                    Image.network(fav.product.image,width: 150,height: 150,),
                    Spacer(),
                    IconButton(onPressed: (){}, icon: Icon(Icons.favorite)),
                  Text(fav.product.title),
                  ],)
                );
              },
            ),
      //     ],
      //   ),
      // ),
    );
  }
}
