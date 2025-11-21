import 'package:flutter/material.dart';

class Product {
  int id;
  String title;
  String description;
  num price;
  String image;
  bool is_favorite;
  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    required this.is_favorite
  });
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['name'],
      description: json['description'],
      price: json['price'],
      image: json['image'],
      is_favorite: json['is_favorite']
    );
  }
  static List<Product> fromjsonList(Map<String, dynamic> json) {
    List<Product> list = [];
    json["data"].forEach((element) => list.add(Product.fromJson(element)));
    return list;
  }
}
// } return Product(
//       id: json['id'],
//       title: json['name'] ?? '',
//       description: json['description'] ?? '',
//       price: json['price'] ?? 0,
//       image: json['image'] ?? '',
//     );
    //   print('fromjsonList json: $json'); 
    // List dataList = json['data'] ?? [];
    
    // return dataList.map((item) => Product.fromJson(item)).toList();