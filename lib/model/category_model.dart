import 'dart:convert';

List<CategoryModel> categoryFromJson(String str) => List<CategoryModel>.from(
    json.decode(str).map((x) => CategoryModel.fromJson(x)));

String categoryToJson(List<CategoryModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CategoryModel {
  dynamic cateId;
  String cateName;
  String iconImg;
  String bannerImg;
  String description;

  CategoryModel({
    required this.cateId,
    required this.cateName,
    required this.iconImg,
    required this.bannerImg,
    required this.description,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
        cateId: json["cate_id"],
        cateName: json["cate_name"] ?? "",
        iconImg: json["icon_img"],
        bannerImg: json["banner_img"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "cate_id": cateId,
        "cate_name": cateName,
        "icon_img": iconImg,
        "banner_img": bannerImg,
        "description": description,
      };
}
