class ClassCategory {
  int id;
  String name;
  String image;
  ClassCategory({
    required this.id,
    required this.name,
    required this.image,
  });
  factory ClassCategory.fromJson(Map<String, dynamic> json) {
    return ClassCategory(
      id: json["id"],
      name: json["name"],
      image: json["image"],
    );
  }
  static List<ClassCategory> fromjsonList(Map<String, dynamic> json) {
    List<ClassCategory> list = [];
    json["data"].forEach(
      (element) => list.add(ClassCategory.fromJson(element)),
    );
    return list;
  }

  
}
