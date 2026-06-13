// class CartModel {
//   dynamic depoCode;
//   dynamic distno;
//   double teamid;
//   int srno;
//   int productid;
//   String hsnCode;
//   dynamic taxRate;
//   dynamic mrp;
//   dynamic dp;
//   dynamic pv;
//   dynamic bv;
//   dynamic qty;
//   dynamic itemRate;
//   dynamic amount;
//   dynamic totalPv;
//   dynamic totalBv;
//   int packageId;
//   String productName;
//   String imagePath;
//   int saleType;
//   String isFree;
//   int offerCode;
//   String ordertype;
//   String ispackageItem;
//
//   CartModel({
//     required this.depoCode,
//     required this.distno,
//     required this.srno,
//     required this.productid,
//     required this.hsnCode,
//     required this.taxRate,
//     required this.mrp,
//     required this.dp,
//     required this.pv,
//     required this.bv,
//     required this.qty,
//     required this.itemRate,
//     required this.amount,
//     required this.totalPv,
//     required this.totalBv,
//     required this.packageId,
//     required this.productName,
//     required this.imagePath,
//     required this.saleType,
//     required this.isFree,
//     required this.offerCode,
//     required this.ordertype,
//     required this.teamid,
//     required this.ispackageItem,
//
//   });
//
//   factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
//         depoCode: json["depo_code"],
//         distno: json["distno"],
//         srno: json["srno"],
//         productid: json["productid"],
//         hsnCode: json["hsn_code"],
//         taxRate: json["tax_rate"],
//         mrp: json["MRP"],
//         dp: json["DP"],
//         pv: json["PV"],
//         bv: json["BV"],
//         qty: json["qty"],
//         itemRate: json["item_rate"],
//         amount: json["amount"],
//         totalPv: json["totalPV"],
//         totalBv: json["totalBV"],
//         packageId: json["package_id"],
//         productName: json["product_name"],
//         imagePath: json["ImagePath"],
//         saleType: json["sale_type"],
//         isFree: json["is_free"],
//         offerCode: json["offer_code"],
//         ordertype: json["order_type"],
//         teamid: json["team_id"],
//         ispackageItem: json["is_package_item"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "depo_code": depoCode,
//         "distno": distno,
//         "srno": srno,
//         "productid": productid,
//         "hsn_code": hsnCode,
//         "taxrate": taxRate,
//         "MRP": mrp,
//         "DP": dp,
//         "PV": pv,
//         "BV": bv,
//         "qty": qty,
//         "item_rate": dp,
//         "amount": amount,
//         "totalPV": totalPv,
//         "totalBV": totalBv,
//         "package_id": packageId,
//         "product_name": productName,
//         "ImagePath": imagePath,
//         "sale_type": saleType,
//         "is_free": isFree,
//         "offer_code": offerCode,
//         "order_type": ordertype,
//         "team_id": teamid,
//         "is_package_item": ispackageItem,
//       };
//
//
// }
class CartModel {
  dynamic depoCode;
  dynamic distno;
  double teamid;
  int srno;
  int productid;
  String hsnCode;
  dynamic taxRate;
  dynamic mrp;
  dynamic dp;
  dynamic pv;
  dynamic bv;
  dynamic qty;
  dynamic itemRate;
  dynamic amount;
  dynamic totalPv;
  dynamic totalBv;
  int packageId;
  String productName;
  String imagePath;
  int saleType;
  String isFree;
  int offerCode;
  String ordertype;
  String ispackageItem;

  CartModel({
    required this.depoCode,
    required this.distno,
    required this.srno,
    required this.productid,
    required this.hsnCode,
    required this.taxRate,
    required this.mrp,
    required this.dp,
    required this.pv,
    required this.bv,
    required this.qty,
    required this.itemRate,
    required this.amount,
    required this.totalPv,
    required this.totalBv,
    required this.packageId,
    required this.productName,
    required this.imagePath,
    required this.saleType,
    required this.isFree,
    required this.offerCode,
    required this.ordertype,
    required this.teamid,
    required this.ispackageItem,
  });

  /// ✅ Factory method to create CartModel from JSON
  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
    depoCode: json["depo_code"],
    distno: json["distno"],
    srno: json["srno"],
    productid: json["productid"],
    hsnCode: json["hsn_code"] ?? '',
    taxRate: json["tax_rate"],
    mrp: json["MRP"],
    dp: json["DP"],
    pv: json["PV"],
    bv: json["BV"],
    qty: json["qty"],
    itemRate: json["item_rate"],
    amount: json["amount"],
    totalPv: json["totalPV"],
    totalBv: json["totalBV"],
    packageId: json["package_id"],
    productName: json["product_name"] ?? '',
    imagePath: json["ImagePath"] ?? '',
    saleType: json["sale_type"] ?? 0,
    isFree: json["is_free"] ?? 'N',
    offerCode: json["offer_code"] ?? 0,
    ordertype: json["order_type"] ?? '',
    teamid: double.tryParse(json["team_id"].toString()) ?? 0.0,
    ispackageItem: json["is_package_item"] ?? 'N',
  );

  /// ✅ Convert CartModel to JSON
  Map<String, dynamic> toJson() => {
    "depo_code": depoCode,
    "distno": distno,
    "srno": srno,
    "productid": productid,
    "hsn_code": hsnCode,
    "tax_rate": taxRate,
    "MRP": mrp,
    "DP": dp,
    "PV": pv,
    "BV": bv,
    "qty": qty,
    "item_rate": itemRate,
    "amount": amount,
    "totalPV": totalPv,
    "totalBV": totalBv,
    "package_id": packageId,
    "product_name": productName,
    "ImagePath": imagePath,
    "sale_type": saleType,
    "is_free": isFree,
    "offer_code": offerCode,
    "order_type": ordertype,
    "team_id": teamid,
    "is_package_item": ispackageItem,
  };

  /// ✅ Copy method to avoid shared references
  CartModel copy() {
    return CartModel(
      depoCode: depoCode,
      distno: distno,
      srno: srno,
      productid: productid,
      hsnCode: hsnCode,
      taxRate: taxRate,
      mrp: mrp,
      dp: dp,
      pv: pv,
      bv: bv,
      qty: qty,
      itemRate: itemRate,
      amount: amount,
      totalPv: totalPv,
      totalBv: totalBv,
      packageId: packageId,
      productName: productName,
      imagePath: imagePath,
      saleType: saleType,
      isFree: isFree,
      offerCode: offerCode,
      ordertype: ordertype,
      teamid: teamid,
      ispackageItem: ispackageItem,
    );
  }
}