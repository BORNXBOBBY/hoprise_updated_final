import 'dart:convert';

RatingReviewModel ratingReviewModelFromJson(String str) =>
    RatingReviewModel.fromJson(json.decode(str));

String ratingReviewModelToJson(RatingReviewModel data) =>
    json.encode(data.toJson());

class RatingReviewModel {
  RatingStar ratingStar;
  List<RatingComment> ratingComment;

  RatingReviewModel({
    required this.ratingStar,
    required this.ratingComment,
  });

  factory RatingReviewModel.fromJson(Map<String, dynamic> json) =>
      RatingReviewModel(
        ratingStar: RatingStar.fromJson(json["rating_star"]),
        ratingComment: List<RatingComment>.from(
            json["rating_comment"].map((x) => RatingComment.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "rating_star": ratingStar.toJson(),
        "rating_comment":
            List<dynamic>.from(ratingComment.map((x) => x.toJson())),
      };
}

class RatingComment {
  String custId;
  String custName;
  int productId;
  String productStar;
  String productComment;
  String commentDate;

  RatingComment({
    required this.custId,
    required this.custName,
    required this.productId,
    required this.productStar,
    required this.productComment,
    required this.commentDate,
  });

  factory RatingComment.fromJson(Map<String, dynamic> json) => RatingComment(
        custId: json["cust_id"],
        custName: json["cust_name"],
        productId: json["product_id"],
        productStar: json["product_star"],
        productComment: json["product_comment"],
        commentDate: json["comment_date"],
      );

  Map<String, dynamic> toJson() => {
        "cust_id": custId,
        "cust_name": custName,
        "product_id": productId,
        "product_star": productStar,
        "product_comment": productComment,
        "comment_date": commentDate,
      };
}

class RatingStar {
  int productId;
  String ratingStar;
  String ratingStar5;
  String ratingStar4;
  String ratingStar3;
  String ratingStar2;
  String ratingStar1;
  String totalPerson;

  RatingStar({
    this.productId = 0,
    this.ratingStar = "0",
    this.ratingStar5 = "0",
    this.ratingStar4 = "0",
    this.ratingStar3 = "0",
    this.ratingStar2 = "0",
    this.ratingStar1 = "0",
    this.totalPerson = "0",
  });

  factory RatingStar.fromJson(Map<String, dynamic> json) => RatingStar(
        productId: json["product_id"],
        ratingStar: json["rating_star"],
        ratingStar5: json["rating_star_5"],
        ratingStar4: json["rating_star_4"],
        ratingStar3: json["rating_star_3"],
        ratingStar2: json["rating_star_2"],
        ratingStar1: json["rating_star_1"],
        totalPerson: json["total_person"],
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "rating_star": ratingStar,
        "rating_star_5": ratingStar5,
        "rating_star_4": ratingStar4,
        "rating_star_3": ratingStar3,
        "rating_star_2": ratingStar2,
        "rating_star_1": ratingStar1,
        "total_person": totalPerson,
      };
}
