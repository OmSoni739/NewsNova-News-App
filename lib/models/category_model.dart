class CategoryModel {
  String? categoryName;
  String? image;

  CategoryModel({this.categoryName, this.image});

  Map<String, dynamic> toJson() {
    return {
      'categoryName': categoryName,
      'image': image,
    };
  }

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      categoryName: json['categoryName'],
      image: json['image'],
    );
  }
}
