class AchieversDetailList {
  int offerId;
  String offerName;
  String username;
  String name;
  String displayMessage;
  String? profileImgUrl;

  AchieversDetailList({
    required this.offerId,
    required this.offerName,
    required this.username,
    required this.name,
    required this.displayMessage,
    required this.profileImgUrl,
  });

  factory AchieversDetailList.fromJson(Map<String, dynamic> json) =>
      AchieversDetailList(
        offerId: json["offer_id"],
        offerName: json["offer_name"],
        username: json["username"],
        name: json["name"],
        displayMessage: json["display_message"],
        profileImgUrl: json["profile_img_url"],
      );

  Map<String, dynamic> toJson() => {
        "offer_id": offerId,
        "offer_name": offerName,
        "username": username,
        "name": name,
        "display_message": displayMessage,
        "profile_img_url": profileImgUrl,
      };
}
