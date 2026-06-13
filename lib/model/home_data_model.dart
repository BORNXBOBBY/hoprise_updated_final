import 'dart:convert';

HomeDataModel homeDataModelFromJson(String str) =>
    HomeDataModel.fromJson(json.decode(str));

String homeDataModelToJson(HomeDataModel data) => json.encode(data.toJson());

class HomeDataModel {
  List<AppInfo> appInfo;
  List<Banner> homePageBanner;
  List<Banner> bottomBanner;
  List<Banner> newsBanner;
  List<Banner> offerBanner;
  List<HomePageVideo> homePageVideo;
  List<ProductBrandList> productBrandList;
  List<ProductCateList> productCateList;
  List<ProductListAll> productListAll;
  List<ProductListModel> bestSellerList;
  List<ProductListModel> featuredProduct;
  List<ProductListModel> newArrival;
  List<Testimonial> testimonial;
  List<AchieverList> achieverList;
  List<Link> quickLink;
  List<Link> socialLink;
  List<Link> policyLink;

  HomeDataModel({
    required this.appInfo,
    required this.homePageBanner,
    required this.bottomBanner,
    required this.newsBanner,
    required this.offerBanner,
    required this.homePageVideo,
    required this.productBrandList,
    required this.productCateList,
    required this.productListAll,
    required this.bestSellerList,
    required this.featuredProduct,
    required this.newArrival,
    required this.testimonial,
    required this.achieverList,
    required this.quickLink,
    required this.socialLink,
    required this.policyLink,
  });

  factory HomeDataModel.fromJson(Map<String, dynamic> json) => HomeDataModel(
        appInfo:
            List<AppInfo>.from(json["AppInfo"].map((x) => AppInfo.fromJson(x))),
        homePageBanner: List<Banner>.from(
            json["HomePageBanner"].map((x) => Banner.fromJson(x))),
        bottomBanner: List<Banner>.from(
            json["BottomBanner"].map((x) => Banner.fromJson(x))),
        newsBanner: List<Banner>.from(
            json["NewsBanner"].map((x) => Banner.fromJson(x))),
        offerBanner: List<Banner>.from(
            json["OfferBanner"].map((x) => Banner.fromJson(x))),
        homePageVideo: List<HomePageVideo>.from(
            json["HomePageVideo"].map((x) => HomePageVideo.fromJson(x))),
        productBrandList: List<ProductBrandList>.from(
            json["ProductBrandList"].map((x) => ProductBrandList.fromJson(x))),
        productCateList: List<ProductCateList>.from(
            json["ProductCateList"].map((x) => ProductCateList.fromJson(x))),
        productListAll: List<ProductListAll>.from(
            json["ProductListAll"].map((x) => ProductListAll.fromJson(x))),
        bestSellerList: List<ProductListModel>.from(
            json["BestSellerList"].map((x) => ProductListModel.fromJson(x))),
        featuredProduct: List<ProductListModel>.from(
            json["FeaturedProduct"].map((x) => ProductListModel.fromJson(x))),
        newArrival: List<ProductListModel>.from(
            json["NewArrival"].map((x) => ProductListModel.fromJson(x))),
        testimonial: List<Testimonial>.from(
            json["Testimonial"].map((x) => Testimonial.fromJson(x))),
        achieverList: List<AchieverList>.from(
            json["AchieverList"].map((x) => AchieverList.fromJson(x))),
        quickLink:
            List<Link>.from(json["QuickLink"].map((x) => Link.fromJson(x))),
        socialLink:
            List<Link>.from(json["SocialLink"].map((x) => Link.fromJson(x))),
        policyLink:
            List<Link>.from(json["PolicyLink"].map((x) => Link.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "AppInfo": List<dynamic>.from(appInfo.map((x) => x.toJson())),
        "HomePageBanner":
            List<dynamic>.from(homePageBanner.map((x) => x.toJson())),
        "BottomBanner": List<dynamic>.from(bottomBanner.map((x) => x.toJson())),
        "NewsBanner": List<dynamic>.from(newsBanner.map((x) => x.toJson())),
        "OfferBanner": List<dynamic>.from(offerBanner.map((x) => x.toJson())),
        "HomePageVideo":
            List<dynamic>.from(homePageVideo.map((x) => x.toJson())),
        "ProductBrandList":
            List<dynamic>.from(productBrandList.map((x) => x.toJson())),
        "ProductCateList":
            List<dynamic>.from(productCateList.map((x) => x.toJson())),
        "ProductListAll":
            List<dynamic>.from(productListAll.map((x) => x.toJson())),
        "BestSellerList":
            List<dynamic>.from(bestSellerList.map((x) => x.toJson())),
        "FeaturedProduct":
            List<dynamic>.from(featuredProduct.map((x) => x.toJson())),
        "NewArrival": List<dynamic>.from(newArrival.map((x) => x.toJson())),
        "AchieverList": List<dynamic>.from(achieverList.map((x) => x.toJson())),
        "Testimonial": List<dynamic>.from(testimonial.map((x) => x.toJson())),
        "QuickLink": List<dynamic>.from(quickLink.map((x) => x.toJson())),
        "SocialLink": List<dynamic>.from(socialLink.map((x) => x.toJson())),
        "PolicyLink": List<dynamic>.from(policyLink.map((x) => x.toJson())),
      };
}

class AchieverList {
  int achId;
  String achName;
  String achIconImg;

  AchieverList({
    required this.achId,
    required this.achName,
    required this.achIconImg,
  });

  factory AchieverList.fromJson(Map<String, dynamic> json) => AchieverList(
        achId: json["ach_id"],
        achName: json["ach_name"],
        achIconImg: json["ach_icon_img"],
      );

  Map<String, dynamic> toJson() => {
        "ach_id": achId,
        "ach_name": achName,
        "ach_icon_img": achIconImg,
      };
}

class Link {
  int linkId;
  String linkName;
  String linkIconUrl;
  String linkUrl;
  String linkType;

  Link({
    required this.linkId,
    required this.linkName,
    required this.linkIconUrl,
    required this.linkUrl,
    required this.linkType,
  });

  factory Link.fromJson(Map<String, dynamic> json) => Link(
        linkId: json["link_id"],
        linkName: json["link_name"],
        linkIconUrl: json["link_icon_url"],
        linkUrl: json["link_url"],
        linkType: json["link_type"],
      );

  Map<String, dynamic> toJson() => {
        "link_id": linkId,
        "link_name": linkName,
        "link_icon_url": linkIconUrl,
        "link_url": linkUrl,
        "link_type": linkType,
      };
}

class AppInfo {
  int appId;
  String appStatus;
  String appMsg;
  String appversion;

  AppInfo({
    required this.appId,
    required this.appStatus,
    required this.appMsg,
    required this.appversion,
  });

  factory AppInfo.fromJson(Map<String, dynamic> json) => AppInfo(
        appId: json["app_id"],
        appStatus: json["app_status"],
        appMsg: json["app_msg"],
        appversion: json["app_version"],
      );

  Map<String, dynamic> toJson() => {
        "app_id": appId,
        "app_status": appStatus,
        "app_msg": appMsg,
        "app_version": appversion,
      };
}

class ProductDetailModel {
  int productid;
  List<ProductListModel> productDetails;
  List<ImgList> imgList;

  ProductDetailModel({
    required this.productid,
    required this.productDetails,
    required this.imgList,
  });

  factory ProductDetailModel.fromJson(Map<String, dynamic> json) =>
      ProductDetailModel(
        productid: json["productid"],
        productDetails: List<ProductListModel>.from(
            json["product_details"].map((x) => ProductListModel.fromJson(x))),
        imgList:
            List<ImgList>.from(json["imgList"].map((x) => ImgList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "productid": productid,
        "product_details":
            List<dynamic>.from(productDetails.map((x) => x.toJson())),
        "imgList": List<dynamic>.from(imgList.map((x) => x.toJson())),
      };
}

class ImgList {
  int productid;
  String name;
  String imgUrl;
  int displayOrder;

  ImgList({
    required this.productid,
    required this.name,
    required this.imgUrl,
    required this.displayOrder,
  });

  factory ImgList.fromJson(Map<String, dynamic> json) => ImgList(
        productid: json["productid"],
        name: json["name"],
        imgUrl: json["img_url"],
        displayOrder: json["display_order"],
      );

  Map<String, dynamic> toJson() => {
        "productid": productid,
        "name": name,
        "img_url": imgUrl,
        "display_order": displayOrder,
      };
}

class ProductListModel {
  int cateId;
  String cateName;
  String brandName;
  int productid;
  String name;
  dynamic mrp;
  dynamic dp;
  dynamic pv;
  dynamic bv;
  String imgUrl;
  String brandIconUrl;
  String availableStock;
  String shortDesc;
  String longDesc;
  String wishList;
  int wishListQty;
  int totalStar;
  int totalPerson;
  String returnExchangePolicy;

  ProductListModel({
    required this.cateId,
    required this.cateName,
    required this.brandName,
    required this.productid,
    required this.name,
    required this.mrp,
    required this.dp,
    required this.pv,
    required this.bv,
    required this.imgUrl,
    required this.brandIconUrl,
    required this.availableStock,
    required this.shortDesc,
    required this.longDesc,
    required this.wishList,
    required this.wishListQty,
    required this.totalStar,
    required this.totalPerson,
    required this.returnExchangePolicy,
  });

  factory ProductListModel.fromJson(Map<String, dynamic> json) =>
      ProductListModel(
        cateId: json["cate_id"],
        cateName: json["cate_name"] ?? "",
        brandName: json["brand_name"] ?? "",
        productid: json["productid"],
        name: json["name"],
        mrp: json["MRP"],
        dp: json["DP"],
        pv: json["PV"],
        bv: json["BV"],
        imgUrl: json["img_url"],
        brandIconUrl: json["brand_icon_url"] ?? "",
        availableStock: json["available_stock"] ?? "",
        shortDesc: json["short_desc"],
        longDesc: json["long_desc"] ?? "",
        wishList: json["wish_list"],
        wishListQty: json["wish_list_qty"],
        totalStar: json["total_star"] ?? 0,
        totalPerson: json["total_person"] ?? 0,
        returnExchangePolicy: json["return_exchange_policy"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "cate_id": cateId,
        "cate_name": cateName,
        "brand_name": brandName,
        "productid": productid,
        "name": name,
        "MRP": mrp,
        "DP": dp,
        "PV": pv,
        "BV": bv,
        "img_url": imgUrl,
        "brand_icon_url": brandIconUrl,
        "available_stock": availableStock,
        "short_desc": shortDesc,
        "long_desc": longDesc,
        "wish_list": wishList,
        "wish_list_qty": wishListQty,
        "total_star": totalStar,
        "total_person": totalPerson,
        "return_exchange_policy": returnExchangePolicy,
      };
}

class Banner {
  String cateId;
  String? desc;
  int imgid;
  String imgUrl;

  Banner({
    required this.cateId,
    required this.desc,
    required this.imgid,
    required this.imgUrl,
  });

  factory Banner.fromJson(Map<String, dynamic> json) => Banner(
        cateId: json["cate_id"],
        desc: json["desc"],
        imgid: json["imgid"],
        imgUrl: json["img_url"],
      );

  Map<String, dynamic> toJson() => {
        "cate_id": cateId,
        "desc": desc,
        "imgid": imgid,
        "img_url": imgUrl,
      };
}

class HomePageVideo {
  int videoId;
  String name;
  String imgUrl;
  String videoUrl;

  HomePageVideo({
    required this.videoId,
    required this.name,
    required this.imgUrl,
    required this.videoUrl,
  });

  factory HomePageVideo.fromJson(Map<String, dynamic> json) => HomePageVideo(
        videoId: json["video_id"],
        name: json["name"],
        imgUrl: json["img_url"],
        videoUrl: json["video_url"],
      );

  Map<String, dynamic> toJson() => {
        "video_id": videoId,
        "name": name,
        "img_url": imgUrl,
        "video_url": videoUrl,
      };
}

class ProductBrandList {
  int brandId;
  String brandName;
  String iconImg;
  String bannerImg;
  String description;

  ProductBrandList({
    required this.brandId,
    required this.brandName,
    required this.iconImg,
    required this.bannerImg,
    required this.description,
  });

  factory ProductBrandList.fromJson(Map<String, dynamic> json) =>
      ProductBrandList(
        brandId: json["brand_id"],
        brandName: json["brand_name"],
        iconImg: json["icon_img"],
        bannerImg: json["banner_img"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "brand_id": brandId,
        "brand_name": brandName,
        "icon_img": iconImg,
        "banner_img": bannerImg,
        "description": description,
      };
}

class ProductCateList {
  int cateId;
  String cateName;
  String iconImg;
  String bannerImg;
  String description;

  ProductCateList({
    required this.cateId,
    required this.cateName,
    required this.iconImg,
    required this.bannerImg,
    required this.description,
  });

  factory ProductCateList.fromJson(Map<String, dynamic> json) =>
      ProductCateList(
        cateId: json["cate_id"],
        cateName: json["cate_name"],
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

class ProductListAll {
  int productid;
  String name;

  ProductListAll({
    required this.productid,
    required this.name,
  });

  factory ProductListAll.fromJson(Map<String, dynamic> json) => ProductListAll(
        productid: json["productid"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "productid": productid,
        "name": name,
      };
}

class QuickLink {
  int linkId;
  String linkName;
  String linkUrl;
  LinkType linkType;

  QuickLink({
    required this.linkId,
    required this.linkName,
    required this.linkUrl,
    required this.linkType,
  });

  factory QuickLink.fromJson(Map<String, dynamic> json) => QuickLink(
        linkId: json["link_id"],
        linkName: json["link_name"],
        linkUrl: json["link_url"],
        linkType: linkTypeValues.map[json["link_type"]]!,
      );

  Map<String, dynamic> toJson() => {
        "link_id": linkId,
        "link_name": linkName,
        "link_url": linkUrl,
        "link_type": linkTypeValues.reverse[linkType],
      };
}

enum LinkType { QUICK, SOCIAL }

final linkTypeValues =
    EnumValues({"quick": LinkType.QUICK, "social": LinkType.SOCIAL});

class Testimonial {
  int testId;
  String name;
  String testMsg;
  String profileImg;

  Testimonial({
    required this.testId,
    required this.name,
    required this.testMsg,
    required this.profileImg,
  });

  factory Testimonial.fromJson(Map<String, dynamic> json) => Testimonial(
        testId: json["test_id"],
        name: json["name"],
        testMsg: json["test_msg"],
        profileImg: json["profile_img"],
      );

  Map<String, dynamic> toJson() => {
        "test_id": testId,
        "name": name,
        "test_msg": testMsg,
        "profile_img": profileImg,
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
