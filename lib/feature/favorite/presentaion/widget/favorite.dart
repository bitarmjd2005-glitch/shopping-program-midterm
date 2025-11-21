import 'package:midterm_proj/feature/product/presentaion_layer/widget/product.dart';

class Favorite {
  int id;
  // String title;
  // String description;
  // num price;
  // String image;
  Product product;
  Favorite({
    required this.id,
    required this.product
    // required this.title,
    // required this.description,
    // required this.price,
    // required this.image,
  });
  factory Favorite.fromJson(Map<String, dynamic> js) {
    return Favorite(
      id: js["id"],
      product: Product.fromJson(js["product"])
      // product: js["product"] غلط 
      // title: json['name'],
      // description: json['description'],
      // price: json['price'],
      // image: json['image'],
    );
  }
  static List<Favorite> fromjsonList(Map<String, dynamic> json) {
    List<Favorite> list = [];
    json["data"].forEach((element) => list.add(Favorite.fromJson(element)));
    return list;
  }
}
