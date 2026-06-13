import 'dart:convert';

List<OrderListModel> orderListModelFromJson(String str) =>
    List<OrderListModel>.from(
        json.decode(str).map((x) => OrderListModel.fromJson(x)));

String orderListModelToJson(List<OrderListModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class OrderListModel {
  int orderNo;
  String orderNoDisplay;
  String orderDate;
  double amount;
  double cgstAmount;
  double sgstAmount;
  double igstAmount;
  double freightCharges;
  double otherCharges;
  double roundOff;
  double orderValue;
  double totalPv;
  double totalBv;
  String saleType;
  String orderStatus;
  List<ItemList> itemList;
  String shippingAddress;

  OrderListModel({
    required this.orderNo,
    required this.orderNoDisplay,
    required this.orderDate,
    required this.amount,
    required this.cgstAmount,
    required this.sgstAmount,
    required this.igstAmount,
    required this.freightCharges,
    required this.otherCharges,
    required this.roundOff,
    required this.orderValue,
    required this.totalPv,
    required this.totalBv,
    required this.saleType,
    required this.orderStatus,
    required this.itemList,
    required this.shippingAddress,
  });

  factory OrderListModel.fromJson(Map<String, dynamic> json) => OrderListModel(
        orderNo: json["order_no"],
        orderNoDisplay: json["order_no_display"],
        orderDate: json["order_date"],
        amount: json["amount"]?.toDouble(),
        cgstAmount: json["cgst_amount"],
        sgstAmount: json["sgst_amount"],
        igstAmount: json["igst_amount"]?.toDouble(),
        freightCharges: json["freight_charges"],
        otherCharges: json["other_charges"]?.toDouble(),
        roundOff: json["round_off"]?.toDouble(),
        orderValue: json["order_value"]?.toDouble(),
        totalPv: json["total_PV"],
        totalBv: json["total_BV"],
        saleType: json["sale_type"],
        orderStatus: json["order_status"],
        shippingAddress: json["shipping_address"],
        itemList: List<ItemList>.from(
            json["ItemList"].map((x) => ItemList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "order_no": orderNo,
        "order_no_display": orderNoDisplay,
        "order_date": orderDate,
        "amount": amount,
        "cgst_amount": cgstAmount,
        "sgst_amount": sgstAmount,
        "igst_amount": igstAmount,
        "freight_charges": freightCharges,
        "other_charges": otherCharges,
        "round_off": roundOff,
        "order_value": orderValue,
        "total_PV": totalPv,
        "total_BV": totalBv,
        "sale_type": saleType,
        "order_status": orderStatus,
        "shipping_address": shippingAddress,
        "ItemList": List<dynamic>.from(itemList.map((x) => x.toJson())),
      };
}

class ItemList {
  int orderNo;
  int srNo;
  int productId;
  String itemName;
  double itemQty;
  double itemRate;
  double dp;
  double unitPv;
  double unitBv;
  double totalPv;
  double totalBv;
  double totalAmount;
  String imgUrl;
  String customerName;

  ItemList({
    required this.orderNo,
    required this.srNo,
    required this.productId,
    required this.itemName,
    required this.itemQty,
    required this.itemRate,
    required this.dp,
    required this.unitPv,
    required this.unitBv,
    required this.totalPv,
    required this.totalBv,
    required this.totalAmount,
    required this.imgUrl,
    required this.customerName,
  });

  factory ItemList.fromJson(Map<String, dynamic> json) => ItemList(
        orderNo: json["order_no"],
        srNo: json["sr_no"],
        productId: json["product_id"],
        itemName: json["item_name"],
        itemQty: json["item_qty"],
        itemRate: json["item_rate"]?.toDouble(),
        dp: json["DP"],
        unitPv: json["unit_pv"],
        unitBv: json["unit_bv"],
        totalPv: json["total_PV"],
        totalBv: json["total_BV"],
        totalAmount: json["total_amount"]?.toDouble(),
        imgUrl: json["img_url"],
        customerName: json["customer_name"],
      );

  Map<String, dynamic> toJson() => {
        "order_no": orderNo,
        "sr_no": srNo,
        "product_id": productId,
        "item_name": itemName,
        "item_qty": itemQty,
        "item_rate": itemRate,
        "DP": dp,
        "unit_pv": unitPv,
        "unit_bv": unitBv,
        "total_PV": totalPv,
        "total_BV": totalBv,
        "total_amount": totalAmount,
        "customer_name": customerName,
        "img_url": imgUrl,
      };
}

///Distributor_Model
//   class DashboardMyDetails {
//     int distno;
//     String username;
//     String password;
//     String name;
//     String profilePhoto;
//     String joinDate;
//     String idStatus;
//     String stateName;
//     String packageName;
//     String activationDate;
//     String totalActivation;
//     String lsideActive;
//     String rsideActive;
//     String selfPv;
//     String kycStatus;
//     String rank;
//     String rankId;
//     String curMonthSelfBv;
//     String curMonthDownBv;
//     String totalSelfBv;
//     String totalBonusBv;
//     String totalDownBv;
//     String kycRejectMsg;
//     String appStatus;
//     String appMsg;
//     String unreadMsgPush;
//
//     DashboardMyDetails({
//       required this.distno,
//       required this.username,
//       required this.password,
//       required this.name,
//       required this.profilePhoto,
//       required this.joinDate,
//       required this.idStatus,
//       required this.stateName,
//       required this.packageName,
//       required this.activationDate,
//       required this.totalActivation,
//       required this.lsideActive,
//       required this.rsideActive,
//       required this.selfPv,
//       required this.kycStatus,
//       required this.rank,
//       required this.rankId,
//       required this.curMonthSelfBv,
//       required this.curMonthDownBv,
//       required this.totalSelfBv,
//       required this.totalBonusBv,
//       required this.totalDownBv,
//       required this.kycRejectMsg,
//       required this.appStatus,
//       required this.appMsg,
//       required this.unreadMsgPush,
//     });
//
//     factory DashboardMyDetails.fromJson(Map<String, dynamic> json) =>
//         DashboardMyDetails(
//           distno: json["distno"] is double
//               ? (json["distno"] as double).toInt()
//               : json["distno"],
//           username: json["username"],
//           password: json["password"],
//           name: json["name"],
//           profilePhoto: json["profile_photo"],
//           joinDate: json["join_date"],
//           idStatus: json["id_status"],
//           stateName: json["state_name"],
//           packageName: json["package_name"],
//           activationDate: json["activation_date"],
//           totalActivation: json["total_activation"].toString(),
//           lsideActive: json["lside_active"].toString(),
//           rsideActive: json["rside_active"].toString(),
//           selfPv: json["self_pv"].toString(),
//           kycStatus: json["kyc_status"],
//           rank: json["rank"],
//           rankId: json["rank_id"].toString(),
//           curMonthSelfBv: json["cur_month_self_BV"].toString(),
//           curMonthDownBv: json["cur_month_down_BV"].toString(),
//           totalSelfBv: json["total_self_BV"].toString(),
//           totalBonusBv: json["total_bonus_BV"].toString(),
//           totalDownBv: json["total_down_BV"].toString(),
//           kycRejectMsg: json["kyc_reject_msg"],
//           appStatus: json["app_status"],
//           appMsg: json["app_msg"],
//           unreadMsgPush: json["unread_msg_push"],
//         );
//
//     Map<String, dynamic> toJson() => {
//           "distno": distno,
//           "username": username,
//           "password": password,
//           "name": name,
//           "profile_photo": profilePhoto,
//           "join_date": joinDate,
//           "id_status": idStatus,
//           "state_name": stateName,
//           "package_name": packageName,
//           "activation_date": activationDate,
//           "total_activation": totalActivation,
//           "lside_active": lsideActive,
//           "rside_active": rsideActive,
//           "self_pv": selfPv,
//           "kyc_status": kycStatus,
//           "rank": rank,
//           "rank_id": rankId,
//           "cur_month_self_BV": curMonthSelfBv,
//           "cur_month_down_BV": curMonthDownBv,
//           "total_self_BV": totalSelfBv,
//           "total_bonus_BV": totalBonusBv,
//           "total_down_BV": totalDownBv,
//           "kyc_reject_msg": kycRejectMsg,
//           "app_status": appStatus,
//           "app_msg": appMsg,
//           "unread_msg_push": unreadMsgPush,
//         };
//   }

class DashboardMyDetails {
  int distno;
  String username;
  String password;
  String name;
  String profilePhoto;
  String joinDate;
  String idStatus;
  String stateName;
  String packageName;
  String activationDate;
  String totalActivation;
  String lsideActive;
  String rsideActive;
  String selfPv;
  String kycStatus;
  String rank;
  String rankId;
  String curMonthSelfBv;
  String curMonthDownBv;
  String totalSelfBv;
  String totalBonusBv;
  String totalDownBv;
  String kycRejectMsg;
  String appStatus;
  String appMsg;
  String unreadMsgPush;
  String dashboardImgUrl; // ✅ new field added

  DashboardMyDetails({
    required this.distno,
    required this.username,
    required this.password,
    required this.name,
    required this.profilePhoto,
    required this.joinDate,
    required this.idStatus,
    required this.stateName,
    required this.packageName,
    required this.activationDate,
    required this.totalActivation,
    required this.lsideActive,
    required this.rsideActive,
    required this.selfPv,
    required this.kycStatus,
    required this.rank,
    required this.rankId,
    required this.curMonthSelfBv,
    required this.curMonthDownBv,
    required this.totalSelfBv,
    required this.totalBonusBv,
    required this.totalDownBv,
    required this.kycRejectMsg,
    required this.appStatus,
    required this.appMsg,
    required this.unreadMsgPush,
    required this.dashboardImgUrl, // ✅ constructor updated
  });

  factory DashboardMyDetails.fromJson(Map<String, dynamic> json) =>
      DashboardMyDetails(
        distno: json["distno"] is double
            ? (json["distno"] as double).toInt()
            : json["distno"],
        username: json["username"],
        password: json["password"],
        name: json["name"],
        profilePhoto: json["profile_photo"],
        joinDate: json["join_date"],
        idStatus: json["id_status"],
        stateName: json["state_name"],
        packageName: json["package_name"],
        activationDate: json["activation_date"],
        totalActivation: json["total_activation"].toString(),
        lsideActive: json["lside_active"].toString(),
        rsideActive: json["rside_active"].toString(),
        selfPv: json["self_pv"].toString(),
        kycStatus: json["kyc_status"],
        rank: json["rank"],
        rankId: json["rank_id"].toString(),
        curMonthSelfBv: json["cur_month_self_BV"].toString(),
        curMonthDownBv: json["cur_month_down_BV"].toString(),
        totalSelfBv: json["total_self_BV"].toString(),
        totalBonusBv: json["total_bonus_BV"].toString(),
        totalDownBv: json["total_down_BV"].toString(),
        kycRejectMsg: json["kyc_reject_msg"],
        appStatus: json["app_status"],
        appMsg: json["app_msg"],
        unreadMsgPush: json["unread_msg_push"],
        dashboardImgUrl: json["dashboard_img_url"], // ✅ new field mapping
      );

  Map<String, dynamic> toJson() => {
    "distno": distno,
    "username": username,
    "password": password,
    "name": name,
    "profile_photo": profilePhoto,
    "join_date": joinDate,
    "id_status": idStatus,
    "state_name": stateName,
    "package_name": packageName,
    "activation_date": activationDate,
    "total_activation": totalActivation,
    "lside_active": lsideActive,
    "rside_active": rsideActive,
    "self_pv": selfPv,
    "kyc_status": kycStatus,
    "rank": rank,
    "rank_id": rankId,
    "cur_month_self_BV": curMonthSelfBv,
    "cur_month_down_BV": curMonthDownBv,
    "total_self_BV": totalSelfBv,
    "total_bonus_BV": totalBonusBv,
    "total_down_BV": totalDownBv,
    "kyc_reject_msg": kycRejectMsg,
    "app_status": appStatus,
    "app_msg": appMsg,
    "unread_msg_push": unreadMsgPush,
    "dashboard_img_url": dashboardImgUrl, // ✅ added in toJson
  };
}

///Account_Summary
class AccountSummaryDetails {
  int acctId;
  String acctName;
  double balance;

  AccountSummaryDetails({
    required this.acctId,
    required this.acctName,
    required this.balance,
  });

  factory AccountSummaryDetails.fromJson(Map<String, dynamic> json) {
    return AccountSummaryDetails(
      acctId: json["acct_id"],
      acctName: json["acct_name"],
      balance: (json["balance"] as num)
          .toDouble(), // Ensure balance is parsed as double
    );
  }

  Map<String, dynamic> toJson() => {
        "acct_id": acctId,
        "acct_name": acctName,
        "balance": balance,
      };
}

///Loyalty_Programme
class LoyaltyProgramStatus {
  int monthCode;
  String monthName;
  double amount;

  LoyaltyProgramStatus({
    required this.monthCode,
    required this.monthName,
    required this.amount,
  });

  factory LoyaltyProgramStatus.fromJson(Map<String, dynamic> json) =>
      LoyaltyProgramStatus(
        monthCode: json["month_code"],
        monthName: json["month_name"],
        amount: (json["amount"] as num).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "month_code": monthCode,
        "month_name": monthName,
        "amount": amount,
      };
}

///Bank_Details_Data
class AllBankData {
  int bankCode;
  String bankName;

  AllBankData({
    required this.bankCode,
    required this.bankName,
  });

  factory AllBankData.fromJson(Map<String, dynamic> json) => AllBankData(
        bankCode: json["bank_code"],
        bankName: json["bank_name"],
      );

  Map<String, dynamic> toJson() => {
        "bank_code": bankCode,
        "bank_name": bankName,
      };
}

///Payment_mode
class PaymentMode {
  String modeId;
  String name;

  PaymentMode({
    required this.modeId,
    required this.name,
  });

  factory PaymentMode.fromJson(Map<String, dynamic> json) => PaymentMode(
        modeId: json["mode_id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "mode_id": modeId,
        "name": name,
      };
}

///Company_BankName
class CompanyBankName {
  int bankCode;
  String bankName;

  CompanyBankName({
    required this.bankCode,
    required this.bankName,
  });

  factory CompanyBankName.fromJson(Map<String, dynamic> json) =>
      CompanyBankName(
        bankCode: json["bank_code"],
        bankName: json["bank_name"],
      );

  Map<String, dynamic> toJson() => {
        "bank_code": bankCode,
        "bank_name": bankName,
      };
}

///Bank_Deposit_View_Screen
class BankDepositViewModel {
  String voucherNo;
  String voucherDate;
  String paymentMode;
  String trNo;
  String depositeBankName;
  String depositeBranchName;
  String depositeBranchIfscCode;
  String depositeDate;
  double depositeAmount;
  String paidToCompanyBank;
  String decription;
  String status;
  String slipImgData;

  BankDepositViewModel({
    required this.voucherNo,
    required this.voucherDate,
    required this.paymentMode,
    required this.trNo,
    required this.depositeBankName,
    required this.depositeBranchName,
    required this.depositeBranchIfscCode,
    required this.depositeDate,
    required this.depositeAmount,
    required this.paidToCompanyBank,
    required this.decription,
    required this.status,
    required this.slipImgData,
  });

  factory BankDepositViewModel.fromJson(Map<String, dynamic> json) =>
      BankDepositViewModel(
        voucherNo: json["voucher_no"],
        voucherDate: json["voucher_date"],
        paymentMode: json["payment_mode"],
        trNo: json["tr_no"],
        depositeBankName: json["deposite_bank_name"],
        depositeBranchName: json["deposite_branch_name"],
        depositeBranchIfscCode: json["deposite_branch_ifsc_code"],
        depositeDate: json["deposite_date"],
        depositeAmount: json["deposite_amount"],
        paidToCompanyBank: json["paid_to_company_bank"],
        decription: json["decription"],
        status: json["status"],
        slipImgData: json["slip_img_data"],
      );

  Map<String, dynamic> toJson() => {
        "voucher_no": voucherNo,
        "voucher_date": voucherDate,
        "payment_mode": paymentMode,
        "tr_no": trNo,
        "deposite_bank_name": depositeBankName,
        "deposite_branch_name": depositeBranchName,
        "deposite_branch_ifsc_code": depositeBranchIfscCode,
        "deposite_date": depositeDate,
        "deposite_amount": depositeAmount,
        "paid_to_company_bank": paidToCompanyBank,
        "decription": decription,
        "status": status,
        "slip_img_data": slipImgData,
      };
}

///Account_Summary_View_Table_Model

class AccountSummaryViewTableModel {
  String voucherDate;
  String particulars;
  String remark;
  double drAmount;
  double crAmount;
  double balance;

  AccountSummaryViewTableModel({
    required this.voucherDate,
    required this.particulars,
    required this.remark,
    required this.drAmount,
    required this.crAmount,
    required this.balance,
  });

  factory AccountSummaryViewTableModel.fromJson(Map<String, dynamic> json) =>
      AccountSummaryViewTableModel(
        voucherDate: json["voucher_date"],
        particulars: json["particulars"],
        remark: json["remark"],
        drAmount: json["dr_amount"],
        crAmount: json["cr_amount"],
        balance: json["balance"],
      );

  Map<String, dynamic> toJson() => {
        "voucher_date": voucherDate,
        "particulars": particulars,
        "remark": remark,
        "dr_amount": drAmount,
        "cr_amount": crAmount,
        "balance": balance,
      };
}

class ViewOrderTableModel {
  int orderNo;
  String orderNoDisplay;
  String orderDate;
  double amount;
  double cgstAmount;
  double sgstAmount;
  double igstAmount;
  double freightCharges;
  double otherCharges;
  double roundOff;
  double orderValue;
  double totalPv;
  double totalBv;
  String saleType;
  String purchaseMethod;
  String orderStatus;
  String shippingAddress;
  List<ItemList> itemList;

  ViewOrderTableModel({
    required this.orderNo,
    required this.orderNoDisplay,
    required this.orderDate,
    required this.amount,
    required this.cgstAmount,
    required this.sgstAmount,
    required this.igstAmount,
    required this.freightCharges,
    required this.otherCharges,
    required this.roundOff,
    required this.orderValue,
    required this.totalPv,
    required this.totalBv,
    required this.saleType,
    required this.purchaseMethod,
    required this.orderStatus,
    required this.shippingAddress,
    required this.itemList,
  });

  factory ViewOrderTableModel.fromJson(Map<String, dynamic> json) {
    return ViewOrderTableModel(
      orderNo: json["order_no"] ?? 0,
      orderNoDisplay: json["order_no_display"] ?? '',
      orderDate: json["order_date"] ?? '',
      amount: (json["amount"] ?? 0.0).toDouble(),
      cgstAmount: (json["cgst_amount"] ?? 0.0).toDouble(),
      sgstAmount: (json["sgst_amount"] ?? 0.0).toDouble(),
      igstAmount: (json["igst_amount"] ?? 0.0).toDouble(),
      freightCharges: (json["freight_charges"] ?? 0.0).toDouble(),
      otherCharges: (json["other_charges"] ?? 0.0).toDouble(),
      roundOff: (json["round_off"] ?? 0.0).toDouble(),
      orderValue: (json["order_value"] ?? 0.0).toDouble(),
      totalPv: (json["total_PV"] ?? 0.0).toDouble(),
      totalBv: (json["total_BV"] ?? 0.0).toDouble(),
      saleType: json["sale_type"] ?? '',
      purchaseMethod: json["purchase_method"] ?? '',
      orderStatus: json["order_status"] ?? '',
      shippingAddress: json["shipping_address"] ?? '',
      itemList: json["ItemList"] != null
          ? List<ItemList>.from(
              json["ItemList"].map((x) => ItemList.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        "order_no": orderNo,
        "order_no_display": orderNoDisplay,
        "order_date": orderDate,
        "amount": amount,
        "cgst_amount": cgstAmount,
        "sgst_amount": sgstAmount,
        "igst_amount": igstAmount,
        "freight_charges": freightCharges,
        "other_charges": otherCharges,
        "round_off": roundOff,
        "order_value": orderValue,
        "total_PV": totalPv,
        "total_BV": totalBv,
        "sale_type": saleType,
        "purchase_method": purchaseMethod,
        "order_status": orderStatus,
        "shipping_address": shippingAddress,
        "ItemList": List<dynamic>.from(itemList.map((x) => x.toJson())),
      };
}

enum CustomerName { HOPRISE_WELLNESS_PRIVATE_LIMITED }

final customerNameValues = EnumValues(
    {"HOPRISE WELLNESS PRIVATE LIMITED.": CustomerName.HOPRISE_WELLNESS_PRIVATE_LIMITED});

enum OrderStatus { APPROVED, CANCEL }

final orderStatusValues = EnumValues(
    {"Approved": OrderStatus.APPROVED, "Cancel": OrderStatus.CANCEL});

enum SaleType { JOINING_SALE, REPURCHASE_SALE }

final saleTypeValues = EnumValues({
  "Joining Sale": SaleType.JOINING_SALE,
  "Repurchase Sale": SaleType.REPURCHASE_SALE
});

enum ShippingAddress { TEST_ADDRESS, TEST_ORDER }

final shippingAddressValues = EnumValues({
  "test address": ShippingAddress.TEST_ADDRESS,
  "test order": ShippingAddress.TEST_ORDER
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}

class GetOrderViewSaleTypeModel {
  int saleType;
  String name;

  GetOrderViewSaleTypeModel({
    required this.saleType,
    required this.name,
  });

  factory GetOrderViewSaleTypeModel.fromJson(Map<String, dynamic> json) =>
      GetOrderViewSaleTypeModel(
        saleType: json["sale_type"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "sale_type": saleType,
        "name": name,
      };
}

class GetPackageListModel {
  int packageId;
  String packageName;
  double packageValue;
  double boosterBonus;
  double directIncome;
  double bonusBv;
  int saletype;
  String status;
  String iboBuy;
  String hsBuy;
  String hsSale;
  int moqIbo;
  int moqIlo;
  int moqSs;
  int multipalQtyIbo;
  int multipalQtyIlo;
  int multipalQtySs;
  DateTime createdon;
  String? imagePath;
  String saletypeDisplay;

  GetPackageListModel({
    required this.packageId,
    required this.packageName,
    required this.packageValue,
    required this.boosterBonus,
    required this.directIncome,
    required this.bonusBv,
    required this.saletype,
    required this.status,
    required this.iboBuy,
    required this.hsBuy,
    required this.hsSale,
    required this.moqIbo,
    required this.moqIlo,
    required this.moqSs,
    required this.multipalQtyIbo,
    required this.multipalQtyIlo,
    required this.multipalQtySs,
    required this.createdon,
    required this.imagePath,
    required this.saletypeDisplay,
  });

  factory GetPackageListModel.fromJson(Map<String, dynamic> json) =>
      GetPackageListModel(
        packageId: json["package_id"],
        packageName: json["package_name"],
        packageValue: json["package_value"],
        boosterBonus: json["booster_bonus"],
        directIncome: json["direct_income"],
        bonusBv: json["bonus_bv"],
        saletype: json["saletype"],
        status: json["status"],
        iboBuy: json["ibo_buy"],
        hsBuy: json["hs_buy"],
        hsSale: json["hs_sale"],
        moqIbo: json["MOQ_IBO"],
        moqIlo: json["MOQ_ILO"],
        moqSs: json["MOQ_SS"],
        multipalQtyIbo: json["multipal_qty_IBO"],
        multipalQtyIlo: json["multipal_qty_ILO"],
        multipalQtySs: json["multipal_qty_SS"],
        createdon: DateTime.parse(json["createdon"]),
        imagePath: json["ImagePath"],
        saletypeDisplay: json["saletype_display"],
      );

  Map<String, dynamic> toJson() => {
        "package_id": packageId,
        "package_name": packageName,
        "package_value": packageValue,
        "booster_bonus": boosterBonus,
        "direct_income": directIncome,
        "bonus_bv": bonusBv,
        "saletype": saletype,
        "status": status,
        "ibo_buy": iboBuy,
        "hs_buy": hsBuy,
        "hs_sale": hsSale,
        "MOQ_IBO": moqIbo,
        "MOQ_ILO": moqIlo,
        "MOQ_SS": moqSs,
        "multipal_qty_IBO": multipalQtyIbo,
        "multipal_qty_ILO": multipalQtyIlo,
        "multipal_qty_SS": multipalQtySs,
        "createdon": createdon.toIso8601String(),
        "ImagePath": imagePath,
        "saletype_display": saletypeDisplay,
      };
}

class GetProductListModel {
  int srNo;
  String barCode;
  int productid;
  String name;
  String displayName;
  String hsnCode;
  String contentDesc;
  StatusNew statusNew;
  Disponnet disponnet;
  double purchasePrice;
  double mrp;
  double saleprice;
  double pv;
  double bv;
  double taxRate;
  CategoryName categoryName;
  Disponnet status;
  Createdby createdby;
  DateTime createdon;
  int categoryId;

  GetProductListModel({
    required this.srNo,
    required this.barCode,
    required this.productid,
    required this.name,
    required this.displayName,
    required this.hsnCode,
    required this.contentDesc,
    required this.statusNew,
    required this.disponnet,
    required this.purchasePrice,
    required this.mrp,
    required this.saleprice,
    required this.pv,
    required this.bv,
    required this.taxRate,
    required this.categoryName,
    required this.status,
    required this.createdby,
    required this.createdon,
    required this.categoryId,
  });

  factory GetProductListModel.fromJson(Map<String, dynamic> json) =>
      GetProductListModel(
        srNo: json["SrNo"],
        barCode: json["BarCode"],
        productid: json["productid"],
        name: json["Name"],
        displayName: json["display_name"],
        hsnCode: json["Hsn_code"],
        contentDesc: json["Content_Desc"],
        statusNew: statusNewValues.map[json["Status_new"]]!,
        disponnet: disponnetValues.map[json["disponnet"]]!,
        purchasePrice: json["PurchasePrice"]?.toDouble(),
        mrp: json["Mrp"],
        saleprice: json["Saleprice"],
        pv: json["PV"],
        bv: json["BV"],
        taxRate: json["tax_rate"],
        categoryName: categoryNameValues.map[json["category_name"]]!,
        status: disponnetValues.map[json["status"]]!,
        createdby: createdbyValues.map[json["createdby"]]!,
        createdon: DateTime.parse(json["createdon"]),
        categoryId: json["category_id"],
      );

  Map<String, dynamic> toJson() => {
        "SrNo": srNo,
        "BarCode": barCode,
        "productid": productid,
        "Name": name,
        "display_name": displayName,
        "Hsn_code": hsnCode,
        "Content_Desc": contentDesc,
        "Status_new": statusNewValues.reverse[statusNew],
        "disponnet": disponnetValues.reverse[disponnet],
        "PurchasePrice": purchasePrice,
        "Mrp": mrp,
        "Saleprice": saleprice,
        "PV": pv,
        "BV": bv,
        "tax_rate": taxRate,
        "category_name": categoryNameValues.reverse[categoryName],
        "status": disponnetValues.reverse[status],
        "createdby": createdbyValues.reverse[createdby],
        "createdon": createdon.toIso8601String(),
        "category_id": categoryId,
      };
}

enum CategoryName {
  AGRICULTURE,
  AQUA_ESSENTIALS,
  CLOTH,
  DAYJOY_ESSENTIAL,
  FOOD_PRODUCTS,
  GERMANIUM_MAGNETIC,
  HEALTH_CARE,
  HOME_CARE,
  PERSONAL_CARE
}

final categoryNameValues = EnumValues({
  "AGRICULTURE": CategoryName.AGRICULTURE,
  "AQUA ESSENTIALS": CategoryName.AQUA_ESSENTIALS,
  "CLOTH": CategoryName.CLOTH,
  "DAYJOY ESSENTIAL": CategoryName.DAYJOY_ESSENTIAL,
  "FOOD PRODUCTS": CategoryName.FOOD_PRODUCTS,
  "GERMANIUM & MAGNETIC": CategoryName.GERMANIUM_MAGNETIC,
  "HEALTH CARE": CategoryName.HEALTH_CARE,
  "HOME CARE": CategoryName.HOME_CARE,
  "PERSONAL CARE": CategoryName.PERSONAL_CARE
});

enum Createdby { ADMIN, GIRDHAR, IT }

final createdbyValues = EnumValues({
  "Admin": Createdby.ADMIN,
  "Girdhar": Createdby.GIRDHAR,
  "IT": Createdby.IT
});

enum Disponnet { A, I }

final disponnetValues = EnumValues({"A": Disponnet.A, "I": Disponnet.I});

enum StatusNew { ACTIVE }

final statusNewValues = EnumValues({"Active": StatusNew.ACTIVE});

class GetPriceUrlModel {
  String url;

  GetPriceUrlModel({
    required this.url,
  });

  factory GetPriceUrlModel.fromJson(Map<String, dynamic> json) =>
      GetPriceUrlModel(
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
      };
}

class GetMatchingIncomeReportlModel {
  int srNo;
  int payoutId;
  String payoutName;
  String payoutDate;

  double lsidePv;
  double rsidePv;
  double matchingPv;
  double matchingIncome;
  double mentorshipIncentive;
  double magnetiseClubbonus;
  double levelIncome;

  double totalAmount;
  double lessAmount;
  double netAmount;
  double tds;
  double payAmount;

  String paidStatus;
  String paidDate;

  GetMatchingIncomeReportlModel({
    required this.srNo,
    required this.payoutId,
    required this.payoutName,
    required this.payoutDate,
    required this.lsidePv,
    required this.rsidePv,
    required this.matchingPv,
    required this.matchingIncome,
    required this.mentorshipIncentive,
    required this.magnetiseClubbonus,
    required this.levelIncome,
    required this.totalAmount,
    required this.lessAmount,
    required this.netAmount,
    required this.tds,
    required this.payAmount,
    required this.paidStatus,
    required this.paidDate,
  });

  factory GetMatchingIncomeReportlModel.fromJson(Map<String, dynamic> json) {
    return GetMatchingIncomeReportlModel(
      srNo: json["sr_no"] ?? 0,
      payoutId: json["payout_id"] ?? 0,
      payoutName: json["payout_name"] ?? "",
      payoutDate: json["payout_date"] ?? "",

      lsidePv: (json["lsidePV"] ?? 0).toDouble(),
      rsidePv: (json["rsidePV"] ?? 0).toDouble(),
      matchingPv: (json["matchingPV"] ?? 0).toDouble(),
      matchingIncome: (json["matchingIncome"] ?? 0).toDouble(),
      mentorshipIncentive: (json["mentorshipIncentive"] ?? 0).toDouble(),
      magnetiseClubbonus: (json["magnetiseClubbonus"] ?? 0).toDouble(),
      levelIncome: (json["LevelIncome"] ?? 0).toDouble(),

      totalAmount: (json["totalAmount"] ?? 0).toDouble(),
      lessAmount: (json["lessAmount"] ?? 0).toDouble(),
      netAmount: (json["netAmount"] ?? 0).toDouble(),
      tds: (json["tds"] ?? 0).toDouble(),
      payAmount: (json["pay_amount"] ?? 0).toDouble(),

      paidStatus: json["paid_status"] ?? "",
      paidDate: json["paid_date"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
    "sr_no": srNo,
    "payout_id": payoutId,
    "payout_name": payoutName,
    "payout_date": payoutDate,
    "lsidePV": lsidePv,
    "rsidePV": rsidePv,
    "matchingPV": matchingPv,
    "matchingIncome": matchingIncome,
    "mentorshipIncentive": mentorshipIncentive,
    "magnetiseClubbonus": magnetiseClubbonus,
    "LevelIncome": levelIncome,
    "totalAmount": totalAmount,
    "lessAmount": lessAmount,
    "netAmount": netAmount,
    "tds": tds,
    "pay_amount": payAmount,
    "paid_status": paidStatus,
    "paid_date": paidDate,
  };
}



class MonthlyBusinessPrintShowModel {
  int payoutId;
  String incomeNo;
  String voucherDate;
  String distno;
  String username;
  String distName;
  String address;
  String state;
  String mobileNo;
  String payTo;
  String bankName;
  String acctNo;
  String ifscCode;
  String panNo;
  double teamABv;
  double teamBBv;
  double groupBv;
  double selfBv;
  double fastTrackBonus;
  double repMentorshipBonus;
  double startUpBonus;
  double travelBonus;
  double activeNonus;
  double superActiveNonus;
  double houseBonus;
  double carBonus;
  double leadershipBonus;
  double lifeStyleBonus;
  double lifetimeRoyaltyBonus;
  double totalAmount;
  double lessAmount;
  double netAmount;
  double tds;
  double payAmount;
  double referenceAmount;

  MonthlyBusinessPrintShowModel(
      {required this.payoutId,
      required this.incomeNo,
      required this.voucherDate,
      required this.distno,
      required this.username,
      required this.distName,
      required this.address,
      required this.state,
      required this.mobileNo,
      required this.payTo,
      required this.bankName,
      required this.acctNo,
      required this.ifscCode,
      required this.panNo,
      required this.teamABv,
      required this.teamBBv,
      required this.groupBv,
      required this.selfBv,
      required this.fastTrackBonus,
      required this.repMentorshipBonus,
      required this.startUpBonus,
      required this.travelBonus,
      required this.activeNonus,
      required this.superActiveNonus,
      required this.houseBonus,
      required this.carBonus,
      required this.leadershipBonus,
      required this.lifeStyleBonus,
      required this.lifetimeRoyaltyBonus,
      required this.totalAmount,
      required this.lessAmount,
      required this.netAmount,
      required this.tds,
      required this.payAmount,
      required this.referenceAmount});

  factory MonthlyBusinessPrintShowModel.fromJson(Map<String, dynamic> json) =>
      MonthlyBusinessPrintShowModel(
        payoutId: json["payout_id"] ?? 0,
        incomeNo: json["income_no"] ?? "",
        voucherDate: json["voucher_date"] ?? "",
        distno: json["distno"] ?? "",
        username: json["username"] ?? "",
        distName: json["dist_name"] ?? "",
        address: json["address"] ?? "",
        state: json["state"] ?? "",
        mobileNo: json["mobile_no"] ?? "",
        payTo: json["pay_to"] ?? "",
        bankName: json["bank_name"] ?? "",
        acctNo: json["acct_no"] ?? "",
        ifscCode: json["ifsc_code"] ?? "",
        panNo: json["pan_no"] ?? "",
        teamABv: json["teamA_BV"]?.toDouble() ?? 0.0,
        teamBBv: json["teamB_BV"]?.toDouble() ?? 0.0,
        groupBv: json["groupBV"]?.toDouble() ?? 0.0,
        selfBv: json["selfBV"]?.toDouble() ?? 0.0,
        fastTrackBonus: json["fastTrack_bonus"]?.toDouble() ?? 0.0,
        repMentorshipBonus: json["repMentorship_bonus"]?.toDouble() ?? 0.0,
        startUpBonus: json["start_up_bonus"]?.toDouble() ?? 0.0,
        travelBonus: json["travel_bonus"]?.toDouble() ?? 0.0,
        activeNonus: json["active_nonus"]?.toDouble() ?? 0.0,
        superActiveNonus: json["super_active_nonus"]?.toDouble() ?? 0.0,
        houseBonus: json["house_bonus"]?.toDouble() ?? 0.0,
        carBonus: json["car_bonus"]?.toDouble() ?? 0.0,
        leadershipBonus: json["leadership_bonus"]?.toDouble() ?? 0.0,
        lifeStyleBonus: json["lifeStyle_bonus"]?.toDouble() ?? 0.0,
        lifetimeRoyaltyBonus: json["lifetime_royalty_bonus"]?.toDouble() ?? 0.0,
        totalAmount: json["totalAmount"]?.toDouble() ?? 0.0,
        lessAmount: json["lessAmount"]?.toDouble() ?? 0.0,
        netAmount: json["netAmount"]?.toDouble() ?? 0.0,
        tds: json["tds"]?.toDouble() ?? 0.0,
        payAmount: json["pay_amount"]?.toDouble() ?? 0.0,
        referenceAmount: json["ref_income"]?.toDouble() ?? 0.0,
      );

  Map<String, dynamic> toJson() => {
        "payout_id": payoutId,
        "income_no": incomeNo,
        "voucher_date": voucherDate,
        "distno": distno,
        "username": username,
        "dist_name": distName,
        "address": address,
        "state": state,
        "mobile_no": mobileNo,
        "pay_to": payTo,
        "bank_name": bankName,
        "acct_no": acctNo,
        "ifsc_code": ifscCode,
        "pan_no": panNo,
        "teamA_BV": teamABv,
        "teamB_BV": teamBBv,
        "groupBV": groupBv,
        "selfBV": selfBv,
        "fastTrack_bonus": fastTrackBonus,
        "repMentorship_bonus": repMentorshipBonus,
        "start_up_bonus": startUpBonus,
        "travel_bonus": travelBonus,
        "active_nonus": activeNonus,
        "super_active_nonus": superActiveNonus,
        "house_bonus": houseBonus,
        "car_bonus": carBonus,
        "leadership_bonus": leadershipBonus,
        "lifeStyle_bonus": lifeStyleBonus,
        "lifetime_royalty_bonus": lifetimeRoyaltyBonus,
        "totalAmount": totalAmount,
        "lessAmount": lessAmount,
        "netAmount": netAmount,
        "tds": tds,
        "pay_amount": payAmount,
        "ref_income": referenceAmount
      };
}

class MentorShipIncentiveShowModel {
  int srNo;
  String username;
  String name;
  double matchingIncome;

  MentorShipIncentiveShowModel({
    required this.srNo,
    required this.username,
    required this.name,
    required this.matchingIncome,
  });

  factory MentorShipIncentiveShowModel.fromJson(Map<String, dynamic> json) =>
      MentorShipIncentiveShowModel(
        srNo: json["sr_no"],
        username: json["username"],
        name: json["name"],
        matchingIncome: json["matching_income"],
      );

  Map<String, dynamic> toJson() => {
        "sr_no": srNo,
        "username": username,
        "name": name,
        "matching_income": matchingIncome,
      };
}

class MatchingIncomePrintShowModel {
  int payoutId;
  String? payoutName;
  String payoutDate;
  String distno;
  String username;
  String distName;
  String address;
  String state;
  String mobileNo;
  String payTo;
  String bankName;
  String acctNo;
  String ifscCode;
  String panNo;

  num bfLsidepv;
  num bfRsidepv;
  num curLsidepv;
  num curRsidepv;
  num cfLsidepv;
  num cfRsidepv;
  num totalLsidepv;
  num totalRsidepv;
  num eligiblePv;

  num matchingIncome;
  num mentorshipIncentive;
  num magnetiseClubbonus;
  num levelIncome;
  num directincome;

  num totalAmount;
  num lessAmount;
  num netAmount;
  num tds;
  num payAmount;

  MatchingIncomePrintShowModel({
    required this.payoutId,
    this.payoutName,
    required this.payoutDate,
    required this.distno,
    required this.username,
    required this.distName,
    required this.address,
    required this.state,
    required this.mobileNo,
    required this.payTo,
    required this.bankName,
    required this.acctNo,
    required this.ifscCode,
    required this.panNo,
    required this.bfLsidepv,
    required this.bfRsidepv,
    required this.curLsidepv,
    required this.curRsidepv,
    required this.cfLsidepv,
    required this.cfRsidepv,
    required this.totalLsidepv,
    required this.totalRsidepv,
    required this.eligiblePv,
    required this.matchingIncome,
    required this.mentorshipIncentive,
    required this.magnetiseClubbonus,
    required this.levelIncome,
    required this.directincome,
    required this.totalAmount,
    required this.lessAmount,
    required this.netAmount,
    required this.tds,
    required this.payAmount,
  });

  factory MatchingIncomePrintShowModel.fromJson(Map<String, dynamic> json) {
    return MatchingIncomePrintShowModel(
      payoutId: json["payout_id"] ?? 0,
      payoutName: json["payout_name"],
      payoutDate: json["payout_date"] ?? "",
      distno: json["distno"] ?? "",
      username: json["username"] ?? "",
      distName: json["dist_name"] ?? "",
      address: json["address"] ?? "",
      state: json["state"] ?? "",
      mobileNo: json["mobile_no"] ?? "",
      payTo: json["pay_to"] ?? "",
      bankName: json["bank_name"] ?? "",
      acctNo: json["acct_no"] ?? "",
      ifscCode: json["ifsc_code"] ?? "",
      panNo: json["pan_no"] ?? "",

      bfLsidepv: json["bf_lsidepv"] ?? 0,
      bfRsidepv: json["bf_rsidepv"] ?? 0,
      curLsidepv: json["cur_lsidepv"] ?? 0,
      curRsidepv: json["cur_rsidepv"] ?? 0,
      cfLsidepv: json["cf_lsidepv"] ?? 0,
      cfRsidepv: json["cf_rsidepv"] ?? 0,
      totalLsidepv: json["total_lsidepv"] ?? 0,
      totalRsidepv: json["total_rsidepv"] ?? 0,
      eligiblePv: json["eligible_PV"] ?? 0,

      matchingIncome: json["matchingIncome"] ?? 0,
      mentorshipIncentive: json["mentorshipIncentive"] ?? 0,
      magnetiseClubbonus: json["magnetiseClubbonus"] ?? 0,
      levelIncome: json["LevelIncome"] ?? 0,
      directincome: json["directIncome"] ?? 0,

      totalAmount: json["totalAmount"] ?? 0,
      lessAmount: json["lessAmount"] ?? 0,
      netAmount: json["netAmount"] ?? 0,
      tds: json["tds"] ?? 0,
      payAmount: json["pay_amount"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    "payout_id": payoutId,
    "payout_name": payoutName,
    "payout_date": payoutDate,
    "distno": distno,
    "username": username,
    "dist_name": distName,
    "address": address,
    "state": state,
    "mobile_no": mobileNo,
    "pay_to": payTo,
    "bank_name": bankName,
    "acct_no": acctNo,
    "ifsc_code": ifscCode,
    "pan_no": panNo,

    "bf_lsidepv": bfLsidepv,
    "bf_rsidepv": bfRsidepv,
    "cur_lsidepv": curLsidepv,
    "cur_rsidepv": curRsidepv,
    "cf_lsidepv": cfLsidepv,
    "cf_rsidepv": cfRsidepv,
    "total_lsidepv": totalLsidepv,
    "total_rsidepv": totalRsidepv,
    "eligible_PV": eligiblePv,

    "matchingIncome": matchingIncome,
    "mentorshipIncentive": mentorshipIncentive,
    "magnetiseClubbonus": magnetiseClubbonus,
    "LevelIncome": levelIncome,
    "directIncome": directincome,

    "totalAmount": totalAmount,
    "lessAmount": lessAmount,
    "netAmount": netAmount,
    "tds": tds,
    "pay_amount": payAmount,
  };
}


class CombinedIncomeStatementPrintModel {
  String monthName;
  String distno;
  String username;
  String distName;
  String address;
  String state;
  String mobileNo;
  String payTo;
  String bankName;
  String acctNo;
  String ifscCode;
  String panNo;
  double performanceBonus;
  double fastTrackBonus;
  double repMentorshipBonus;
  double goldDirectorBonus;
  double goldDirectorRoyalty;
  double startupBonus;
  double travelFund;
  double activeBonus;
  double carFund;
  double superActiveBonus;
  double houseFund;
  double leadershipBonus;
  double lifeStyleFund;
  double lifetimeRoyaltyBonus;
  double bonanzaFund;
  double totalAmountA;
  double matchingIncome;
  double mentorshipIncome;
  double boosterBonus;
  double directIncome;
  double totalAmountB;
  double totalAmountAb;
  double rewardIncomeC;
  double totalAmountAbc;

  CombinedIncomeStatementPrintModel({
    required this.monthName,
    required this.distno,
    required this.username,
    required this.distName,
    required this.address,
    required this.state,
    required this.mobileNo,
    required this.payTo,
    required this.bankName,
    required this.acctNo,
    required this.ifscCode,
    required this.panNo,
    required this.performanceBonus,
    required this.fastTrackBonus,
    required this.repMentorshipBonus,
    required this.goldDirectorBonus,
    required this.goldDirectorRoyalty,
    required this.startupBonus,
    required this.travelFund,
    required this.activeBonus,
    required this.carFund,
    required this.superActiveBonus,
    required this.houseFund,
    required this.leadershipBonus,
    required this.lifeStyleFund,
    required this.lifetimeRoyaltyBonus,
    required this.bonanzaFund,
    required this.totalAmountA,
    required this.matchingIncome,
    required this.mentorshipIncome,
    required this.boosterBonus,
    required this.directIncome,
    required this.totalAmountB,
    required this.totalAmountAb,
    required this.rewardIncomeC,
    required this.totalAmountAbc,
  });

  factory CombinedIncomeStatementPrintModel.fromJson(
          Map<String, dynamic> json) =>
      CombinedIncomeStatementPrintModel(
        monthName: json["month_name"],
        distno: json["distno"],
        username: json["username"],
        distName: json["dist_name"],
        address: json["address"],
        state: json["state"],
        mobileNo: json["mobile_no"],
        payTo: json["pay_to"],
        bankName: json["bank_name"],
        acctNo: json["acct_no"],
        ifscCode: json["ifsc_code"],
        panNo: json["pan_no"],
        performanceBonus: json["performance_Bonus"],
        fastTrackBonus: json["fastTrack_Bonus"],
        repMentorshipBonus: json["repMentorship_bonus"]?.toDouble(),
        goldDirectorBonus: json["goldDirector_Bonus"],
        goldDirectorRoyalty: json["goldDirector_Royalty"],
        startupBonus: json["startup_Bonus"]?.toDouble(),
        travelFund: json["travelFund"]?.toDouble(),
        activeBonus: json["active_Bonus"]?.toDouble(),
        carFund: json["CarFund"],
        superActiveBonus: json["super_active_Bonus"]?.toDouble(),
        houseFund: json["HouseFund"]?.toDouble(),
        leadershipBonus: json["leadership_Bonus"]?.toDouble(),
        lifeStyleFund: json["LifeStyleFund"]?.toDouble(),
        lifetimeRoyaltyBonus: json["lifetime_royalty_bonus"]?.toDouble(),
        bonanzaFund: json["bonanzaFund"],
        totalAmountA: json["totalAmount_A"]?.toDouble(),
        matchingIncome: json["matching_income"],
        mentorshipIncome: json["mentorship_income"],
        boosterBonus: json["booster_bonus"],
        directIncome: json["direct_income"],
        totalAmountB: json["totalAmount_B"],
        totalAmountAb: json["totalAmount_AB"],
        rewardIncomeC: json["rewardIncome_C"],
        totalAmountAbc: json["totalAmount_ABC"],
      );

  Map<String, dynamic> toJson() => {
        "month_name": monthName,
        "distno": distno,
        "username": username,
        "dist_name": distName,
        "address": address,
        "state": state,
        "mobile_no": mobileNo,
        "pay_to": payTo,
        "bank_name": bankName,
        "acct_no": acctNo,
        "ifsc_code": ifscCode,
        "pan_no": panNo,
        "performance_Bonus": performanceBonus,
        "fastTrack_Bonus": fastTrackBonus,
        "repMentorship_bonus": repMentorshipBonus,
        "goldDirector_Bonus": goldDirectorBonus,
        "goldDirector_Royalty": goldDirectorRoyalty,
        "startup_Bonus": startupBonus,
        "travelFund": travelFund,
        "active_Bonus": activeBonus,
        "CarFund": carFund,
        "super_active_Bonus": superActiveBonus,
        "HouseFund": houseFund,
        "leadership_Bonus": leadershipBonus,
        "LifeStyleFund": lifeStyleFund,
        "lifetime_royalty_bonus": lifetimeRoyaltyBonus,
        "bonanzaFund": bonanzaFund,
        "totalAmount_A": totalAmountA,
        "matching_income": matchingIncome,
        "mentorship_income": mentorshipIncome,
        "booster_bonus": boosterBonus,
        "direct_income": directIncome,
        "totalAmount_B": totalAmountB,
        "totalAmount_AB": totalAmountAb,
        "rewardIncome_C": rewardIncomeC,
        "totalAmount_ABC": totalAmountAbc,
      };
}

class GetMonthlyCombinedIncomeModel {
  int srNo;
  String payoutId;
  String monthName;
  String monthDate;
  double totalIncome;

  GetMonthlyCombinedIncomeModel({
    required this.srNo,
    required this.payoutId,
    required this.monthName,
    required this.monthDate,
    required this.totalIncome,
  });

  factory GetMonthlyCombinedIncomeModel.fromJson(Map<String, dynamic> json) =>
      GetMonthlyCombinedIncomeModel(
        srNo: json["sr_no"],
        payoutId: json["payout_id"],
        monthName: json["month_name"],
        monthDate: json["month_date"],
        totalIncome: json["total_income"],
      );

  Map<String, dynamic> toJson() => {
        "sr_no": srNo,
        "payout_id": payoutId,
        "month_name": monthName,
        "month_date": monthDate,
        "total_income": totalIncome,
      };
}

class GetRewardIncomeModel {
  String distNo;
  String srNo;
  String period;
  double rewardAmount;
  String paidStatus;
  String paidDate;

  GetRewardIncomeModel({
    required this.distNo,
    required this.srNo,
    required this.period,
    required this.rewardAmount,
    required this.paidStatus,
    required this.paidDate,
  });

  factory GetRewardIncomeModel.fromJson(Map<String, dynamic> json) =>
      GetRewardIncomeModel(
        distNo: json["dist_no"],
        srNo: json["sr_no"],
        period: json["period"],
        rewardAmount: json["reward_amount"]?.toDouble(),
        paidStatus: json["paid_status"],
        paidDate: json["paid_date"],
      );

  Map<String, dynamic> toJson() => {
        "dist_no": distNo,
        "sr_no": srNo,
        "period": period,
        "reward_amount": rewardAmount,
        "paid_status": paidStatus,
        "paid_date": paidDate,
      };
}

class GetDirectSponsorIdModel {
  String srNo;
  String joindate;
  String username;
  String name;
  String mobile;
  String joinside; // Keep as String
  String greenDate;
  String selfPv;
  int totalIds;
  String profileImg;

  GetDirectSponsorIdModel({
    required this.srNo,
    required this.joindate,
    required this.username,
    required this.name,
    required this.mobile,
    required this.joinside,
    required this.greenDate,
    required this.selfPv,
    required this.totalIds,
    required this.profileImg,
  });

  factory GetDirectSponsorIdModel.fromJson(Map<String, dynamic> json) {
    return GetDirectSponsorIdModel(
      srNo: json["sr_no"],
      joindate: json["joindate"],
      username: json["username"],
      name: json["name"],
      mobile: json["mobile"],
      joinside: json["joinside"], // Directly map the string
      greenDate: json["green_date"],
      selfPv: json["self_pv"],
      totalIds: json["total_ids"],
      profileImg: json["profile_img"],
    );
  }

  Map<String, dynamic> toJson() => {
        "sr_no": srNo,
        "joindate": joindate,
        "username": username,
        "name": name,
        "mobile": mobile,
        "joinside": joinside,
        "green_date": greenDate,
        "self_pv": selfPv,
        "total_ids": totalIds,
        "profile_img": profileImg,
      };
}

class GetSponsorTeamReportModel {
  final int distno;
  final String username;
  final String name;
  final double totalPv;
  final double selfBv;
  final double groupBv;
  final double selfGroupBv;
  final double bonusBv;
  final double totalBv;
  final String rank;

  GetSponsorTeamReportModel({
    required this.distno,
    required this.username,
    required this.name,
    required this.totalPv,
    required this.selfBv,
    required this.groupBv,
    required this.selfGroupBv,
    required this.bonusBv,
    required this.totalBv,
    required this.rank,
  });

  factory GetSponsorTeamReportModel.fromJson(Map<String, dynamic> json) {
    return GetSponsorTeamReportModel(
      distno: json["distno"] is int
          ? json["distno"]
          : int.tryParse(json["distno"].toString()) ?? 0,
      username: json["username"] ?? "",
      name: json["name"] ?? "",
      totalPv: _parseDouble(json["total_pv"]),
      selfBv: _parseDouble(json["self_bv"]),
      groupBv: _parseDouble(json["group_bv"]),
      selfGroupBv: _parseDouble(json["self_group_bv"]),
      bonusBv: _parseDouble(json["bonus_bv"]),
      totalBv: _parseDouble(json["total_bv"]),
      rank: json["rank"] ?? "",
    );
  }
  static double _parseDouble(dynamic value) {
    if (value is double) {
      return value;
    } else if (value is int) {
      return value.toDouble();
    } else if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }

  @override
  String toString() {
    return 'GetSponsorTeamReportModel(distno: $distno, username: $username, name: $name, totalPv: $totalPv, selfBv: $selfBv, groupBv: $groupBv, selfGroupBv: $selfGroupBv, bonusBv: $bonusBv, totalBv: $totalBv, rank: $rank)';
  }
}

class GetKycDocumentModel {
  double distno;
  int documentId;
  String documentName;
  String documentNo;
  String imgUrl;

  GetKycDocumentModel({
    required this.distno,
    required this.documentId,
    required this.documentName,
    required this.documentNo,
    required this.imgUrl,
  });

  factory GetKycDocumentModel.fromJson(Map<String, dynamic> json) =>
      GetKycDocumentModel(
        distno: json["distno"],
        documentId: json["document_id"],
        documentName: json["document_name"],
        documentNo: json["document_no"],
        imgUrl: json["img_url"],
      );

  Map<String, dynamic> toJson() => {
        "distno": distno,
        "document_id": documentId,
        "document_name": documentName,
        "document_no": documentNo,
        "img_url": imgUrl,
      };
}

class GetPayoutModel {
  String tag;
  double totalIncome;
  double lastIncome;
  String lastIncomeRemark;

  GetPayoutModel({
    required this.tag,
    required this.totalIncome,
    required this.lastIncome,
    required this.lastIncomeRemark,
  });

  factory GetPayoutModel.fromJson(Map<String, dynamic> json) => GetPayoutModel(
        tag: json["tag"],
        totalIncome: json["total_income"]?.toDouble(),
        lastIncome: json["last_income"],
        lastIncomeRemark: json["last_income_remark"],
      );

  Map<String, dynamic> toJson() => {
        "tag": tag,
        "total_income": totalIncome,
        "last_income": lastIncome,
        "last_income_remark": lastIncomeRemark,
      };
}

class GrievanceType {
  String id;
  String desc;

  GrievanceType({
    required this.id,
    required this.desc,
  });
  factory GrievanceType.fromJson(Map<String, dynamic> json) {
    return GrievanceType(
      id: json['id'],
      desc: json['desc'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'desc': desc,
    };
  }
}

class RelatedTo {
  int id;
  String desc;

  RelatedTo({
    required this.id,
    required this.desc,
  });

  factory RelatedTo.fromJson(Map<String, dynamic> json) {
    return RelatedTo(
      id: json['id'],
      desc: json['desc'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'desc': desc,
    };
  }
}

class NewTicketSupportModel {
  double distno;
  String grievanceType;
  String relatedTo;
  String subject;
  String message;
  String image;

  NewTicketSupportModel({
    required this.distno,
    required this.grievanceType,
    required this.relatedTo,
    required this.subject,
    required this.message,
    required this.image,
  });

  factory NewTicketSupportModel.fromJson(Map<String, dynamic> json) {
    return NewTicketSupportModel(
      distno: json['distno'],
      grievanceType: json['grievance_type'],
      relatedTo: json['related_to'],
      subject: json['subject'],
      message: json['message'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'distno': distno,
      'grievance_type': grievanceType,
      'related_to': relatedTo,
      'subject': subject,
      'message': message,
      'image': image,
    };
  }
}

class InfoDetails {
  final String title;
  final String desc;

  InfoDetails({required this.title, required this.desc});

  factory InfoDetails.fromJson(Map<String, dynamic> json) {
    return InfoDetails(
      title: json['title'] as String,
      desc: json['desc'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'desc': desc,
    };
  }
}

class GstRegistrationModel {
  String nameAsGst;
  String gstNo;
  String gstStatus;
  String gstImgUrl;

  GstRegistrationModel({
    required this.nameAsGst,
    required this.gstNo,
    required this.gstStatus,
    required this.gstImgUrl,
  });

  factory GstRegistrationModel.fromJson(Map<String, dynamic> json) =>
      GstRegistrationModel(
        nameAsGst: json["name_as_gst"],
        gstNo: json["gst_no"],
        gstStatus: json["gst_status"],
        gstImgUrl: json["gst_img_url"],
      );

  Map<String, dynamic> toJson() => {
        "name_as_gst": nameAsGst,
        "gst_no": gstNo,
        "gst_status": gstStatus,
        "gst_img_url": gstImgUrl,
      };
}

class MenuIconModel {
  String menuId;
  String menuName;
  List<MenuDetail> menuDetails;

  MenuIconModel({
    required this.menuId,
    required this.menuName,
    required this.menuDetails,
  });

  factory MenuIconModel.fromJson(Map<String, dynamic> json) => MenuIconModel(
        menuId: json["menu_id"],
        menuName: json["menu_name"],
        menuDetails: List<MenuDetail>.from(
            json["menuDetails"].map((x) => MenuDetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "menu_id": menuId,
        "menu_name": menuName,
        "menuDetails": List<dynamic>.from(menuDetails.map((x) => x.toJson())),
      };
}

class MenuDetail {
  String menuId;
  String menuName;
  String imgUrl;

  MenuDetail({
    required this.menuId,
    required this.menuName,
    required this.imgUrl,
  });

  factory MenuDetail.fromJson(Map<String, dynamic> json) => MenuDetail(
        menuId: json["menu_id"],
        menuName: json["menu_name"],
        imgUrl: json["img_url"],
      );

  Map<String, dynamic> toJson() => {
        "menu_id": menuId,
        "menu_name": menuName,
        "img_url": imgUrl,
      };
}

class GstUpdateModel {
  String gstNo;
  String nameAsGst;
  String gstImgData;

  GstUpdateModel({
    required this.gstNo,
    required this.nameAsGst,
    required this.gstImgData,
  });

  factory GstUpdateModel.fromJson(Map<String, dynamic> json) => GstUpdateModel(
        gstNo: json["gst_no"],
        nameAsGst: json["name_as_gst"],
        gstImgData: json["gst_img_data"],
      );

  Map<String, dynamic> toJson() => {
        "gst_no": gstNo,
        "name_as_gst": nameAsGst,
        "gst_img_data": gstImgData,
      };
}

class ShoppingVoucherModel {
  double orderId;
  String userType;
  double distno;
  String trackingId;
  dynamic rzpPaymentid;
  String mobileNo;
  String email;
  double amount;
  double otherCharges;
  double totalAmount;
  DateTime createdon;
  double mId;
  String createdonDisplay;
  String username;
  String distname;

  ShoppingVoucherModel({
    required this.orderId,
    required this.userType,
    required this.distno,
    required this.trackingId,
    required this.rzpPaymentid,
    required this.mobileNo,
    required this.email,
    required this.amount,
    required this.otherCharges,
    required this.totalAmount,
    required this.createdon,
    required this.mId,
    required this.createdonDisplay,
    required this.username,
    required this.distname,
  });

  factory ShoppingVoucherModel.fromJson(Map<String, dynamic> json) =>
      ShoppingVoucherModel(
        orderId: json["order_id"],
        userType: json["user_type"],
        distno: json["distno"],
        trackingId: json["tracking_id"],
        rzpPaymentid: json["rzp_paymentid"],
        mobileNo: json["mobile_no"],
        email: json["email"],
        amount: json["amount"],
        otherCharges: json["other_charges"],
        totalAmount: json["total_amount"],
        createdon: DateTime.parse(json["createdon"]),
        mId: json["m_id"],
        createdonDisplay: json["createdon_display"],
        username: json["username"],
        distname: json["distname"],
      );

  Map<String, dynamic> toJson() => {
        "order_id": orderId,
        "user_type": userType,
        "distno": distno,
        "tracking_id": trackingId,
        "rzp_paymentid": rzpPaymentid,
        "mobile_no": mobileNo,
        "email": email,
        "amount": amount,
        "other_charges": otherCharges,
        "total_amount": totalAmount,
        "createdon": createdon.toIso8601String(),
        "m_id": mId,
        "createdon_display": createdonDisplay,
        "username": username,
        "distname": distname,
      };
}

class RepurchaseIncomeModel {
  int srNo;
  int payoutId;
  String payoutName;
  double groupBv;
  double selfBv;
  double performanceBonus;
  double fastTrackBonus;
  double goldDirectorBonus;
  double goldDirectorRoyalty;
  double platinumDirectorBonus;
  double travelFund;
  double emeraldVicePresidentBonus;
  double carFund;
  double sapphireVicePresidentBonus;
  double houseFund;
  double diamondPresidentBonus;
  double lifeStyleFund;
  double goodSale;
  double rewardAmount;
  double totalAmount;
  double tds;
  double payAmount;
  String paidStatus;
  String paidDate;
  double restallrbv;
  double lessamount;
  double netamount;
  double majorgroupbv;

  RepurchaseIncomeModel(
      {required this.srNo,
      required this.payoutId,
      required this.payoutName,
      required this.groupBv,
      required this.selfBv,
      required this.performanceBonus,
      required this.fastTrackBonus,
      required this.goldDirectorBonus,
      required this.goldDirectorRoyalty,
      required this.platinumDirectorBonus,
      required this.travelFund,
      required this.emeraldVicePresidentBonus,
      required this.carFund,
      required this.sapphireVicePresidentBonus,
      required this.houseFund,
      required this.diamondPresidentBonus,
      required this.lifeStyleFund,
      required this.goodSale,
      required this.rewardAmount,
      required this.totalAmount,
      required this.tds,
      required this.payAmount,
      required this.paidStatus,
      required this.paidDate,
      required this.restallrbv,
      required this.lessamount,
      required this.netamount,
      required this.majorgroupbv});

  factory RepurchaseIncomeModel.fromJson(Map<String, dynamic> json) {
    return RepurchaseIncomeModel(
      srNo: json["sr_no"],
      payoutId: json["payout_id"],
      payoutName: json["payout_name"],
      groupBv: json["groupBV"]?.toDouble() ?? 0.0,
      selfBv: json["selfBV"]?.toDouble() ?? 0.0,
      performanceBonus: json["performance_Bonus"]?.toDouble() ?? 0.0,
      fastTrackBonus: json["fastTrack_Bonus"]?.toDouble() ?? 0.0,
      goldDirectorBonus: json["goldDirector_Bonus"]?.toDouble() ?? 0.0,
      goldDirectorRoyalty: json["goldDirector_Royalty"]?.toDouble() ?? 0.0,
      platinumDirectorBonus: json["PlatinumDirector_Bonus"]?.toDouble() ?? 0.0,
      travelFund: json["travelFund"]?.toDouble() ?? 0.0,
      emeraldVicePresidentBonus:
          json["EmeraldVicePresident_Bonus"]?.toDouble() ?? 0.0,
      carFund: json["CarFund"]?.toDouble() ?? 0.0,
      sapphireVicePresidentBonus:
          json["SapphireVicePresident_Bonus"]?.toDouble() ?? 0.0,
      houseFund: json["HouseFund"]?.toDouble() ?? 0.0,
      diamondPresidentBonus: json["DiamondPresident_Bonus"]?.toDouble() ?? 0.0,
      lifeStyleFund: json["LifeStyleFund"]?.toDouble() ?? 0.0,
      goodSale: json["goodSale"]?.toDouble() ?? 0.0,
      rewardAmount: json["reward_amount"]?.toDouble() ?? 0.0,
      totalAmount: json["totalAmount"]?.toDouble() ?? 0.0,
      tds: json["tds"]?.toDouble() ?? 0.0,
      payAmount: json["pay_amount"]?.toDouble() ?? 0.0,
      paidStatus: json["paid_status"] ?? "NOT_PAID",
      paidDate: json["paid_date"],
      restallrbv: json["restAllRBV"]?.toDouble() ?? 0.0,
      lessamount: json["lessAmount"]?.toDouble() ?? 0.0,
      netamount: json["netAmount"]?.toDouble() ?? 0.0,
      majorgroupbv: json["majorgroupBV"]?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "sr_no": srNo,
      "payout_id": payoutId,
      "payout_name": payoutName,
      "groupBV": groupBv,
      "selfBV": selfBv,
      "performance_Bonus": performanceBonus,
      "fastTrack_Bonus": fastTrackBonus,
      "goldDirector_Bonus": goldDirectorBonus,
      "goldDirector_Royalty": goldDirectorRoyalty,
      "PlatinumDirector_Bonus": platinumDirectorBonus,
      "travelFund": travelFund,
      "EmeraldVicePresident_Bonus": emeraldVicePresidentBonus,
      "CarFund": carFund,
      "SapphireVicePresident_Bonus": sapphireVicePresidentBonus,
      "HouseFund": houseFund,
      "DiamondPresident_Bonus": diamondPresidentBonus,
      "LifeStyleFund": lifeStyleFund,
      "goodSale": goodSale,
      "reward_amount": rewardAmount,
      "totalAmount": totalAmount,
      "tds": tds,
      "pay_amount": payAmount,
      "paid_status": paidStatus,
      "paid_date": paidDate,
      "restAllRBV": restallrbv,
      "lessAmount": lessamount,
      "netAmount": netamount,
      "majorgroupBV": majorgroupbv,
    };
  }
}

class DirectIntroducerIdModel {
  String srNo;
  String joindate;
  String username;
  String name;
  String mobile;
  String joinside;
  String greenDate;
  String selfPv;
  int totalIds;
  String profileImg;

  DirectIntroducerIdModel({
    required this.srNo,
    required this.joindate,
    required this.username,
    required this.name,
    required this.mobile,
    required this.joinside,
    required this.greenDate,
    required this.selfPv,
    required this.totalIds,
    required this.profileImg,
  });

  factory DirectIntroducerIdModel.fromJson(Map<String, dynamic> json) {
    return DirectIntroducerIdModel(
      srNo: json["sr_no"] ?? '',
      joindate: json["joindate"] ?? '',
      username: json["username"] ?? '',
      name: json["name"] ?? '',
      mobile: json["mobile"] ?? '',
      joinside: json["joinside"] ?? '',
      greenDate: json["green_date"] ?? '',
      selfPv: json["self_pv"] ?? '',
      totalIds: json["total_ids"] ?? 0,
      profileImg: json["profile_img"] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        "sr_no": srNo,
        "joindate": joindate,
        "username": username,
        "name": name,
        "mobile": mobile,
        "joinside": joinside,
        "green_date": greenDate,
        "self_pv": selfPv,
        "total_ids": totalIds,
        "profile_img": profileImg,
      };
}

class DivaClubMemberModel {
  int srNo;
  double distno;
  String username;
  String distname;
  String mobile1;
  String stateName;
  String city;
  int packageId;
  String packageName;
  DateTime billDate;

  DivaClubMemberModel({
    required this.srNo,
    required this.distno,
    required this.username,
    required this.distname,
    required this.mobile1,
    required this.stateName,
    required this.city,
    required this.packageId,
    required this.packageName,
    required this.billDate,
  });

  factory DivaClubMemberModel.fromJson(Map<String, dynamic> json) =>
      DivaClubMemberModel(
        srNo: json["sr_no"],
        distno: json["distno"],
        username: json["username"],
        distname: json["distname"],
        mobile1: json["mobile1"],
        stateName: json["State_name"],
        city: json["city"],
        packageId: json["package_id"],
        packageName: json["package_name"],
        billDate: DateTime.parse(json["bill_date"]),
      );

  Map<String, dynamic> toJson() => {
        "sr_no": srNo,
        "distno": distno,
        "username": username,
        "distname": distname,
        "mobile1": mobile1,
        "State_name": stateName,
        "city": city,
        "package_id": packageId,
        "package_name": packageName,
        "bill_date": billDate.toIso8601String(),
      };
}

class AllWebViewModel {
  int pageId;
  String pageName;
  String pageUrl;

  AllWebViewModel({
    required this.pageId,
    required this.pageName,
    required this.pageUrl,
  });

  factory AllWebViewModel.fromJson(Map<String, dynamic> json) =>
      AllWebViewModel(
        pageId: json["page_id"],
        pageName: json["page_name"],
        pageUrl: json["page_url"],
      );

  Map<String, dynamic> toJson() => {
        "page_id": pageId,
        "page_name": pageName,
        "page_url": pageUrl,
      };
}

class DownLineAllModel {
  String srNo;
  String joindate;
  String username;
  String name;
  String mobile;
  String joinside;
  String paidDate;
  String rank;
  String kycStatus;
  String idStatus;

  DownLineAllModel({
    required this.srNo,
    required this.joindate,
    required this.username,
    required this.name,
    required this.mobile,
    required this.joinside,
    required this.paidDate,
    required this.rank,
    required this.kycStatus,
    required this.idStatus,
  });

  factory DownLineAllModel.fromJson(Map<String, dynamic> json) =>
      DownLineAllModel(
        srNo: json["sr_no"],
        joindate: json["joindate"],
        username: json["username"],
        name: json["name"],
        mobile: json["mobile"],
        joinside: json["joinside"],
        paidDate: json["paid_date"],
        rank: json["rank"],
        kycStatus: json["kyc_status"],
        idStatus: json["id_status"],
      );

  Map<String, dynamic> toJson() => {
        "sr_no": srNo,
        "joindate": joindate,
        "username": username,
        "name": name,
        "mobile": mobile,
        "joinside": joinside,
        "paid_date": paidDate,
        "rank": rank,
        "kyc_status": kycStatus,
        "id_status": idStatus,
      };

  @override
  String toString() {
    return 'DownLineAllModel(srNo: $srNo, joindate: $joindate, username: $username, name: $name, mobile: $mobile, joinside: $joinside, paidDate: $paidDate, rank: $rank, kycStatus: $kycStatus, idStatus: $idStatus)';
  }
}

class MeetingViewModel {
  String username;
  String distname;
  String dayName;
  int reqId;
  DateTime reqDate;
  double distno;
  String presentRank;
  String mobileNo;
  String baseLocation;
  int totalActiveId;
  double lastMonthPayout;
  double leaderId;
  String leaderUsername;
  String leaderName;
  String leaderMobileNo;
  String leaderRank;
  double leaderLastMonthPayout;
  double leaderLastMonthPv;
  double leaderLastMonthBv;
  double leaderSelfPv;
  double leaderSelfBv;
  DateTime tDate;
  String tTime;
  String tLocation;
  String tVenue;
  String totalExpected;
  String totalDistributor;
  String totalGuest;
  String lastVisitMonth;
  double hallRent;
  double screenCharge;
  double soundSys;
  double waterFacility;
  double totalAmount;
  String businessDevelopment;
  String productTraining;
  String ndop;
  String ldp;
  String paidTraing;
  String highEndWorkshop;
  String bop;
  String status;
  String statusRemark;
  DateTime statusDate;
  String statusChangedBy;
  DateTime createdon;
  String statusDisplay;

  MeetingViewModel({
    required this.username,
    required this.distname,
    required this.dayName,
    required this.reqId,
    required this.reqDate,
    required this.distno,
    required this.presentRank,
    required this.mobileNo,
    required this.baseLocation,
    required this.totalActiveId,
    required this.lastMonthPayout,
    required this.leaderId,
    required this.leaderUsername,
    required this.leaderName,
    required this.leaderMobileNo,
    required this.leaderRank,
    required this.leaderLastMonthPayout,
    required this.leaderLastMonthPv,
    required this.leaderLastMonthBv,
    required this.leaderSelfPv,
    required this.leaderSelfBv,
    required this.tDate,
    required this.tTime,
    required this.tLocation,
    required this.tVenue,
    required this.totalExpected,
    required this.totalDistributor,
    required this.totalGuest,
    required this.lastVisitMonth,
    required this.hallRent,
    required this.screenCharge,
    required this.soundSys,
    required this.waterFacility,
    required this.totalAmount,
    required this.businessDevelopment,
    required this.productTraining,
    required this.ndop,
    required this.ldp,
    required this.paidTraing,
    required this.highEndWorkshop,
    required this.bop,
    required this.status,
    required this.statusRemark,
    required this.statusDate,
    required this.statusChangedBy,
    required this.createdon,
    required this.statusDisplay,
  });

  factory MeetingViewModel.fromJson(Map<String, dynamic> json) =>
      MeetingViewModel(
        username: json["username"],
        distname: json["distname"],
        dayName: json["day_name"],
        reqId: json["req_id"],
        reqDate: DateTime.parse(json["req_date"]),
        distno: json["distno"],
        presentRank: json["present_rank"],
        mobileNo: json["mobile_no"],
        baseLocation: json["base_location"],
        totalActiveId: json["total_active_id"],
        lastMonthPayout: json["last_month_payout"],
        leaderId: json["leader_id"],
        leaderUsername: json["leader_username"],
        leaderName: json["leader_name"],
        leaderMobileNo: json["leader_mobile_no"],
        leaderRank: json["leader_rank"],
        leaderLastMonthPayout: json["leader_last_month_payout"],
        leaderLastMonthPv: json["leader_last_month_PV"],
        leaderLastMonthBv: json["leader_last_month_BV"],
        leaderSelfPv: json["leader_self_pv"],
        leaderSelfBv: json["leader_self_bv"],
        tDate: DateTime.parse(json["t_date"]),
        tTime: json["t_time"],
        tLocation: json["t_location"],
        tVenue: json["t_venue"],
        totalExpected: json["total_expected"],
        totalDistributor: json["total_distributor"],
        totalGuest: json["total_guest"],
        lastVisitMonth: json["last_visit_month"],
        hallRent: json["hall_rent"],
        screenCharge: json["screen_charge"],
        soundSys: json["sound_sys"],
        waterFacility: json["water_facility"],
        totalAmount: json["total_amount"],
        businessDevelopment: json["business_development"],
        productTraining: json["product_training"],
        ndop: json["NDOP"],
        ldp: json["LDP"],
        paidTraing: json["paid_traing"],
        highEndWorkshop: json["high_end_workshop"],
        bop: json["BOP"],
        status: json["status"],
        statusRemark: json["status_remark"],
        statusDate: DateTime.parse(json["status_date"]),
        statusChangedBy: json["status_changed_by"],
        createdon: DateTime.parse(json["createdon"]),
        statusDisplay: json["status_display"],
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "distname": distname,
        "day_name": dayName,
        "req_id": reqId,
        "req_date": reqDate.toIso8601String(),
        "distno": distno,
        "present_rank": presentRank,
        "mobile_no": mobileNo,
        "base_location": baseLocation,
        "total_active_id": totalActiveId,
        "last_month_payout": lastMonthPayout,
        "leader_id": leaderId,
        "leader_username": leaderUsername,
        "leader_name": leaderName,
        "leader_mobile_no": leaderMobileNo,
        "leader_rank": leaderRank,
        "leader_last_month_payout": leaderLastMonthPayout,
        "leader_last_month_PV": leaderLastMonthPv,
        "leader_last_month_BV": leaderLastMonthBv,
        "leader_self_pv": leaderSelfPv,
        "leader_self_bv": leaderSelfBv,
        "t_date": tDate.toIso8601String(),
        "t_time": tTime,
        "t_location": tLocation,
        "t_venue": tVenue,
        "total_expected": totalExpected,
        "total_distributor": totalDistributor,
        "total_guest": totalGuest,
        "last_visit_month": lastVisitMonth,
        "hall_rent": hallRent,
        "screen_charge": screenCharge,
        "sound_sys": soundSys,
        "water_facility": waterFacility,
        "total_amount": totalAmount,
        "business_development": businessDevelopment,
        "product_training": productTraining,
        "NDOP": ndop,
        "LDP": ldp,
        "paid_traing": paidTraing,
        "high_end_workshop": highEndWorkshop,
        "BOP": bop,
        "status": status,
        "status_remark": statusRemark,
        "status_date": statusDate.toIso8601String(),
        "status_changed_by": statusChangedBy,
        "createdon": createdon.toIso8601String(),
        "status_display": statusDisplay,
      };
}

class MyOffersModel {
  String offerId;
  String offerNameMain;
  List<OfferDetail> offerDetails;

  MyOffersModel({
    required this.offerId,
    required this.offerNameMain,
    required this.offerDetails,
  });

  factory MyOffersModel.fromJson(Map<String, dynamic> json) => MyOffersModel(
        offerId: json["offer_id"],
        offerNameMain: json["offer_name_main"],
        offerDetails: List<OfferDetail>.from(
            json["offerDetails"].map((x) => OfferDetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "offer_id": offerId,
        "offer_name_main": offerNameMain,
        "offerDetails": List<dynamic>.from(offerDetails.map((x) => x.toJson())),
      };
}

class OfferDetail {
  String offerName;
  String imgUrl;
  String pageUrl;

  OfferDetail({
    required this.offerName,
    required this.imgUrl,
    required this.pageUrl,
  });

  factory OfferDetail.fromJson(Map<String, dynamic> json) => OfferDetail(
        offerName: json["offer_name"],
        imgUrl: json["img_url"],
        pageUrl: json["page_url"],
      );

  Map<String, dynamic> toJson() => {
        "offer_name": offerName,
        "img_url": imgUrl,
        "page_url": pageUrl,
      };
}

class CurrentMonthBusinessStatusModel {
  List<MonthBv> monthBv;
  List<MonthPoint> monthPoint;

  CurrentMonthBusinessStatusModel({
    required this.monthBv,
    required this.monthPoint,
  });

  factory CurrentMonthBusinessStatusModel.fromJson(Map<String, dynamic> json) =>
      CurrentMonthBusinessStatusModel(
        monthBv: List<MonthBv>.from(
            json["month_bv"].map((x) => MonthBv.fromJson(x))),
        monthPoint: List<MonthPoint>.from(
            json["month_point"].map((x) => MonthPoint.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "month_bv": List<dynamic>.from(monthBv.map((x) => x.toJson())),
        "month_point": List<dynamic>.from(monthPoint.map((x) => x.toJson())),
      };
}

class MonthBv {
  String monthName;
  String usernameA;
  String usernameB;
  String usernameTotal;
  String usernameABv;
  String usernameBBv;
  String usernameTotalBv;

  MonthBv({
    required this.monthName,
    required this.usernameA,
    required this.usernameB,
    required this.usernameTotal,
    required this.usernameABv,
    required this.usernameBBv,
    required this.usernameTotalBv,
  });

  factory MonthBv.fromJson(Map<String, dynamic> json) => MonthBv(
        monthName: json["month_name"],
        usernameA: json["usernameA"],
        usernameB: json["usernameB"],
        usernameTotal: json["usernameTotal"],
        usernameABv: json["usernameA_BV"],
        usernameBBv: json["usernameB_BV"],
        usernameTotalBv: json["usernameTotal_BV"],
      );

  Map<String, dynamic> toJson() => {
        "month_name": monthName,
        "usernameA": usernameA,
        "usernameB": usernameB,
        "usernameTotal": usernameTotal,
        "usernameA_BV": usernameABv,
        "usernameB_BV": usernameBBv,
        "usernameTotal_BV": usernameTotalBv,
      };
}

class MonthPoint {
  String pointName;
  String pointValue;

  MonthPoint({
    required this.pointName,
    required this.pointValue,
  });

  factory MonthPoint.fromJson(Map<String, dynamic> json) => MonthPoint(
        pointName: json["point_name"],
        pointValue: json["point_value"],
      );

  Map<String, dynamic> toJson() => {
        "point_name": pointName,
        "point_value": pointValue,
      };
}

class QuickBuyFranchiseModel {
  double iloCode;
  String pucName;
  String iloName;
  String address;
  String mobile1;
  double stateCode;

  QuickBuyFranchiseModel({
    required this.iloCode,
    required this.pucName,
    required this.iloName,
    required this.address,
    required this.mobile1,
    required this.stateCode,
  });

  factory QuickBuyFranchiseModel.fromJson(Map<String, dynamic> json) =>
      QuickBuyFranchiseModel(
        iloCode: json["Ilo_Code"],
        pucName: json["puc_name"],
        iloName: json["Ilo_Name"],
        address: json["Address"],
        mobile1: json["mobile1"],
        stateCode: json["state_code"],
      );

  Map<String, dynamic> toJson() => {
        "Ilo_Code": iloCode,
        "puc_name": pucName,
        "Ilo_Name": iloName,
        "Address": address,
        "mobile1": mobile1,
        "state_code": stateCode,
      };
}

class QuickBuyTableListModel {
  int srNo;
  String barCode;
  int productid;
  String name;
  String displayName;
  String hsnCode;
  String contentDesc;
  StatusNew statusNew;
  Disponnet disponnet;
  double purchasePrice;
  double mrp;
  double saleprice;
  double pv;
  double bv;
  double taxRate;
  String categoryName;
  String status;
  String createdby;
  DateTime createdon;
  int categoryId;

  QuickBuyTableListModel({
    required this.srNo,
    required this.barCode,
    required this.productid,
    required this.name,
    required this.displayName,
    required this.hsnCode,
    required this.contentDesc,
    required this.statusNew,
    required this.disponnet,
    required this.purchasePrice,
    required this.mrp,
    required this.saleprice,
    required this.pv,
    required this.bv,
    required this.taxRate,
    required this.categoryName,
    required this.status,
    required this.createdby,
    required this.createdon,
    required this.categoryId,
  });

  factory QuickBuyTableListModel.fromJson(Map<String, dynamic> json) =>
      QuickBuyTableListModel(
        srNo: json["SrNo"],
        barCode: json["BarCode"],
        productid: json["productid"],
        name: json["Name"],
        displayName: json["display_name"],
        hsnCode: json["Hsn_code"],
        contentDesc: json["Content_Desc"],
        statusNew: statusNewValues.map[json["Status_new"]]!,
        disponnet: disponnetValues.map[json["disponnet"]]!,
        purchasePrice: json["PurchasePrice"]?.toDouble(),
        mrp: json["Mrp"],
        saleprice: json["Saleprice"],
        pv: json["PV"],
        bv: json["BV"],
        taxRate: json["tax_rate"],
        categoryName: json["category_name"],
        status: json["status"],
        createdby: json["createdby"],
        createdon: DateTime.parse(json["createdon"]),
        categoryId: json["category_id"],
      );

  Map<String, dynamic> toJson() => {
        "SrNo": srNo,
        "BarCode": barCode,
        "productid": productid,
        "Name": name,
        "display_name": displayName,
        "Hsn_code": hsnCode,
        "Content_Desc": contentDesc,
        "Status_new": statusNewValues.reverse[statusNew],
        "disponnet": disponnetValues.reverse[disponnet],
        "PurchasePrice": purchasePrice,
        "Mrp": mrp,
        "Saleprice": saleprice,
        "PV": pv,
        "BV": bv,
        "tax_rate": taxRate,
        "category_name": categoryNameValues.reverse[categoryName],
        "status": disponnetValues.reverse[status],
        "createdby": createdbyValues.reverse[createdby],
        "createdon": createdon.toIso8601String(),
        "category_id": categoryId,
      };
}

class TodayCurrentBusinessModel {
  int srNo;
  String remark;
  double lSide;
  double rSide;

  TodayCurrentBusinessModel({
    required this.srNo,
    required this.remark,
    required this.lSide,
    required this.rSide,
  });

  factory TodayCurrentBusinessModel.fromJson(Map<String, dynamic> json) =>
      TodayCurrentBusinessModel(
        srNo: json["Sr_No"],
        remark: json["Remark"],
        lSide: json["LSide"],
        rSide: json["RSide"],
      );

  Map<String, dynamic> toJson() => {
        "Sr_No": srNo,
        "Remark": remark,
        "LSide": lSide,
        "RSide": rSide,
      };
}

class OrderTrackingModel {
  String orderNo;
  String orderDate;
  String orderValue;
  String orderStatus;
  String orderStatusDatetime;
  String orderPlacedStatus;
  String orderPlacedDatetime;
  String orderPackedStatus;
  String orderPackedDatetime;
  String orderDispatchedStatus;
  String orderDispatchedDatetime;
  String trackUrl;
  String dispatchRemark;

  OrderTrackingModel({
    required this.orderNo,
    required this.orderDate,
    required this.orderValue,
    required this.orderStatus,
    required this.orderStatusDatetime,
    required this.orderPlacedStatus,
    required this.orderPlacedDatetime,
    required this.orderPackedStatus,
    required this.orderPackedDatetime,
    required this.orderDispatchedStatus,
    required this.orderDispatchedDatetime,
    required this.trackUrl,
    required this.dispatchRemark,
  });

  factory OrderTrackingModel.fromJson(Map<String, dynamic> json) =>
      OrderTrackingModel(
        orderNo: json["order_no"],
        orderDate: json["order_date"],
        orderValue: json["order_value"],
        orderStatus: json["order_status"],
        orderStatusDatetime: json["order_status_datetime"],
        orderPlacedStatus: json["order_placed_status"],
        orderPlacedDatetime: json["order_placed_datetime"],
        orderPackedStatus: json["order_packed_status"],
        orderPackedDatetime: json["order_packed_datetime"],
        orderDispatchedStatus: json["order_dispatched_status"],
        orderDispatchedDatetime: json["order_dispatched_datetime"],
        trackUrl: json["track_url"],
        dispatchRemark: json["dispatch_remark"],
      );

  Map<String, dynamic> toJson() => {
        "order_no": orderNo,
        "order_date": orderDate,
        "order_value": orderValue,
        "order_status": orderStatus,
        "order_status_datetime": orderStatusDatetime,
        "order_placed_status": orderPlacedStatus,
        "order_placed_datetime": orderPlacedDatetime,
        "order_packed_status": orderPackedStatus,
        "order_packed_datetime": orderPackedDatetime,
        "order_dispatched_status": orderDispatchedStatus,
        "order_dispatched_datetime": orderDispatchedDatetime,
        "track_url": trackUrl,
        "dispatch_remark": dispatchRemark,
      };
}

class AddMeetingReqModel {
  String username;
  String distname;
  String dayName;
  String reqId;
  DateTime reqDate;
  double distno;
  String presentRank;
  String mobileNo;
  String baseLocation;
  int totalActiveId;
  double lastMonthPayout;
  double leaderId;
  String leaderUsername;
  String leaderName;
  String leaderMobileNo;
  String leaderRank;
  double leaderLastMonthPayout;
  double leaderLastMonthPv;
  double leaderLastMonthBv;
  double leaderSelfPv;
  double leaderSelfBv;
  DateTime tDate;
  String tTime;
  String tLocation;
  String tVenue;
  String totalExpected;
  String totalDistributor;
  String totalGuest;
  String lastVisitMonth;
  double hallRent;
  double screenCharge;
  double soundSys;
  double waterFacility;
  double totalAmount;
  String businessDevelopment;
  String productTraining;
  String ndop;
  String ldp;
  String paidTraing;
  String highEndWorkshop;
  String bop;
  String status;
  String statusRemark;
  DateTime statusDate;
  String statusChangedBy;
  DateTime createdon;
  String statusDisplay;

  AddMeetingReqModel({
    required this.username,
    required this.distname,
    required this.dayName,
    required this.reqId,
    required this.reqDate,
    required this.distno,
    required this.presentRank,
    required this.mobileNo,
    required this.baseLocation,
    required this.totalActiveId,
    required this.lastMonthPayout,
    required this.leaderId,
    required this.leaderUsername,
    required this.leaderName,
    required this.leaderMobileNo,
    required this.leaderRank,
    required this.leaderLastMonthPayout,
    required this.leaderLastMonthPv,
    required this.leaderLastMonthBv,
    required this.leaderSelfPv,
    required this.leaderSelfBv,
    required this.tDate,
    required this.tTime,
    required this.tLocation,
    required this.tVenue,
    required this.totalExpected,
    required this.totalDistributor,
    required this.totalGuest,
    required this.lastVisitMonth,
    required this.hallRent,
    required this.screenCharge,
    required this.soundSys,
    required this.waterFacility,
    required this.totalAmount,
    required this.businessDevelopment,
    required this.productTraining,
    required this.ndop,
    required this.ldp,
    required this.paidTraing,
    required this.highEndWorkshop,
    required this.bop,
    required this.status,
    required this.statusRemark,
    required this.statusDate,
    required this.statusChangedBy,
    required this.createdon,
    required this.statusDisplay,
  });

  factory AddMeetingReqModel.fromJson(Map<String, dynamic> json) =>
      AddMeetingReqModel(
        username: json["username"],
        distname: json["distname"],
        dayName: json["day_name"],
        reqId: json["req_id"].toString(),
        reqDate: DateTime.parse(json["req_date"]),
        distno: json["distno"].toDouble(),
        presentRank: json["present_rank"],
        mobileNo: json["mobile_no"],
        baseLocation: json["base_location"],
        totalActiveId: json["total_active_id"],
        lastMonthPayout: json["last_month_payout"].toDouble(),
        leaderId: json["leader_id"].toDouble(),
        leaderUsername: json["leader_username"],
        leaderName: json["leader_name"],
        leaderMobileNo: json["leader_mobile_no"],
        leaderRank: json["leader_rank"],
        leaderLastMonthPayout: json["leader_last_month_payout"].toDouble(),
        leaderLastMonthPv: json["leader_last_month_PV"].toDouble(),
        leaderLastMonthBv: json["leader_last_month_BV"].toDouble(),
        leaderSelfPv: json["leader_self_pv"].toDouble(),
        leaderSelfBv: json["leader_self_bv"].toDouble(),
        tDate: DateTime.parse(json["t_date"]),
        tTime: json["t_time"],
        tLocation: json["t_location"],
        tVenue: json["t_venue"],
        totalExpected: json["total_expected"],
        totalDistributor: json["total_distributor"],
        totalGuest: json["total_guest"],
        lastVisitMonth: json["last_visit_month"],
        hallRent: json["hall_rent"].toDouble(),
        screenCharge: json["screen_charge"].toDouble(),
        soundSys: json["sound_sys"].toDouble(),
        waterFacility: json["water_facility"].toDouble(),
        totalAmount: json["total_amount"].toDouble(),
        businessDevelopment: json["business_development"],
        productTraining: json["product_training"],
        ndop: json["NDOP"],
        ldp: json["LDP"],
        paidTraing: json["paid_traing"],
        highEndWorkshop: json["high_end_workshop"],
        bop: json["BOP"],
        status: json["status"],
        statusRemark: json["status_remark"],
        statusDate: DateTime.parse(json["status_date"]),
        statusChangedBy: json["status_changed_by"],
        createdon: DateTime.parse(json["createdon"]),
        statusDisplay: json["status_display"],
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "distname": distname,
        "day_name": dayName,
        "req_id": reqId,
        "req_date": reqDate.toIso8601String(),
        "distno": distno,
        "present_rank": presentRank,
        "mobile_no": mobileNo,
        "base_location": baseLocation,
        "total_active_id": totalActiveId,
        "last_month_payout": lastMonthPayout,
        "leader_id": leaderId,
        "leader_username": leaderUsername,
        "leader_name": leaderName,
        "leader_mobile_no": leaderMobileNo,
        "leader_rank": leaderRank,
        "leader_last_month_payout": leaderLastMonthPayout,
        "leader_last_month_PV": leaderLastMonthPv,
        "leader_last_month_BV": leaderLastMonthBv,
        "leader_self_pv": leaderSelfPv,
        "leader_self_bv": leaderSelfBv,
        "t_date": tDate.toIso8601String(),
        "t_time": tTime,
        "t_location": tLocation,
        "t_venue": tVenue,
        "total_expected": totalExpected,
        "total_distributor": totalDistributor,
        "total_guest": totalGuest,
        "last_visit_month": lastVisitMonth,
        "hall_rent": hallRent,
        "screen_charge": screenCharge,
        "sound_sys": soundSys,
        "water_facility": waterFacility,
        "total_amount": totalAmount,
        "business_development": businessDevelopment,
        "product_training": productTraining,
        "NDOP": ndop,
        "LDP": ldp,
        "paid_traing": paidTraing,
        "high_end_workshop": highEndWorkshop,
        "BOP": bop,
        "status": status,
        "status_remark": statusRemark,
        "status_date": statusDate.toIso8601String(),
        "status_changed_by": statusChangedBy,
        "createdon": createdon.toIso8601String(),
        "status_display": statusDisplay,
      };
}

class GetRankCertificateModel {
  int distno;
  String username;
  String password;
  String name;
  String profilePhoto;
  String joinDate;
  String idStatus;
  String stateName;
  String packageName;
  String activationDate;
  String totalActivation;
  String lsideActive;
  String rsideActive;
  String selfPv;
  String kycStatus;
  String rank;
  String rankId;
  String curMonthSelfBv;
  String curMonthDownBv;
  String totalSelfBv;
  String totalBonusBv;
  String totalDownBv;
  String kycRejectMsg;
  String appStatus;
  String appMsg;

  GetRankCertificateModel({
    required this.distno,
    required this.username,
    required this.password,
    required this.name,
    required this.profilePhoto,
    required this.joinDate,
    required this.idStatus,
    required this.stateName,
    required this.packageName,
    required this.activationDate,
    required this.totalActivation,
    required this.lsideActive,
    required this.rsideActive,
    required this.selfPv,
    required this.kycStatus,
    required this.rank,
    required this.rankId,
    required this.curMonthSelfBv,
    required this.curMonthDownBv,
    required this.totalSelfBv,
    required this.totalBonusBv,
    required this.totalDownBv,
    required this.kycRejectMsg,
    required this.appStatus,
    required this.appMsg,
  });

  factory GetRankCertificateModel.fromJson(Map<String, dynamic> json) =>
      GetRankCertificateModel(
        distno: (json["distno"] is double)
            ? json["distno"].toInt()
            : json["distno"],
        username: json["username"] ?? "",
        password: json["password"] ?? "",
        name: json["name"] ?? "",
        profilePhoto: json["profile_photo"] ?? "",
        joinDate: json["join_date"] ?? "",
        idStatus: json["id_status"] ?? "",
        stateName: json["state_name"] ?? "",
        packageName: json["package_name"] ?? "",
        activationDate: json["activation_date"] ?? "",
        totalActivation: json["total_activation"].toString(),
        lsideActive: json["lside_active"].toString(),
        rsideActive: json["rside_active"].toString(),
        selfPv: json["self_pv"].toString(),
        kycStatus: json["kyc_status"] ?? "",
        rank: json["rank"] ?? "",
        rankId: json["rank_id"].toString(),
        curMonthSelfBv: json["cur_month_self_BV"].toString(),
        curMonthDownBv: json["cur_month_down_BV"].toString(),
        totalSelfBv: json["total_self_BV"].toString(),
        totalBonusBv: json["total_bonus_BV"].toString(),
        totalDownBv: json["total_down_BV"].toString(),
        kycRejectMsg: json["kyc_reject_msg"] ?? "",
        appStatus: json["app_status"] ?? "",
        appMsg: json["app_msg"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "distno": distno,
        "username": username,
        "password": password,
        "name": name,
        "profile_photo": profilePhoto,
        "join_date": joinDate,
        "id_status": idStatus,
        "state_name": stateName,
        "package_name": packageName,
        "activation_date": activationDate,
        "total_activation": totalActivation,
        "lside_active": lsideActive,
        "rside_active": rsideActive,
        "self_pv": selfPv,
        "kyc_status": kycStatus,
        "rank": rank,
        "rank_id": rankId,
        "cur_month_self_BV": curMonthSelfBv,
        "cur_month_down_BV": curMonthDownBv,
        "total_self_BV": totalSelfBv,
        "total_bonus_BV": totalBonusBv,
        "total_down_BV": totalDownBv,
        "kyc_reject_msg": kycRejectMsg,
        "app_status": appStatus,
        "app_msg": appMsg,
      };
}

class IntroducerTeamModel {
  final int distno;
  final String username;
  final String name;
  final double totalPv;
  final double selfBv;
  final double groupBv;
  final double selfGroupBv;
  final double bonusBv;
  final double totalBv;
  final String rank;

  IntroducerTeamModel({
    required this.distno,
    required this.username,
    required this.name,
    required this.totalPv,
    required this.selfBv,
    required this.groupBv,
    required this.selfGroupBv,
    required this.bonusBv,
    required this.totalBv,
    required this.rank,
  });

  factory IntroducerTeamModel.fromJson(Map<String, dynamic> json) {
    return IntroducerTeamModel(
      distno: json["distno"] is int
          ? json["distno"]
          : int.tryParse(json["distno"].toString()) ?? 0,
      username: json["username"] ?? "",
      name: json["name"] ?? "",
      totalPv: _parseDouble(json["total_pv"]),
      selfBv: _parseDouble(json["self_bv"]),
      groupBv: _parseDouble(json["group_bv"]),
      selfGroupBv: _parseDouble(json["self_group_bv"]),
      bonusBv: _parseDouble(json["bonus_bv"]),
      totalBv: _parseDouble(json["total_bv"]),
      rank: json["rank"] ?? "",
    );
  }

  static double _parseDouble(dynamic value) {
    if (value is double) {
      return value;
    } else if (value is int) {
      return value.toDouble();
    } else if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }

  @override
  String toString() {
    return 'IntroducerTeamModel(distno: $distno, username: $username, name: $name, totalPv: $totalPv, selfBv: $selfBv, groupBv: $groupBv, selfGroupBv: $selfGroupBv, bonusBv: $bonusBv, totalBv: $totalBv, rank: $rank)';
  }
}

class UpdateKycDocumentFileModel {
  double distno;
  List<DocumentsList> documentsList;

  UpdateKycDocumentFileModel({
    required this.distno,
    required this.documentsList,
  });

  factory UpdateKycDocumentFileModel.fromJson(Map<String, dynamic> json) =>
      UpdateKycDocumentFileModel(
        distno: json["distno"]?.toDouble(),
        documentsList: List<DocumentsList>.from(
            json["documentsList"].map((x) => DocumentsList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "distno": distno,
        "documentsList":
            List<dynamic>.from(documentsList.map((x) => x.toJson())),
      };
}

class DocumentsList {
  int documentId;
  String documentName;
  String documentNo;
  String imgData;

  DocumentsList({
    required this.documentId,
    required this.documentName,
    required this.documentNo,
    required this.imgData,
  });

  factory DocumentsList.fromJson(Map<String, dynamic> json) => DocumentsList(
        documentId: json["document_id"],
        documentName: json["document_name"],
        documentNo: json["document_no"],
        imgData: json["img_data"],
      );

  Map<String, dynamic> toJson() => {
        "document_id": documentId,
        "document_name": documentName,
        "document_no": documentNo,
        "img_data": imgData,
      };
}

class GetUpiFundModel {
  int distno;
  double amount;
  String qrImgUrl;
  String transId;

  GetUpiFundModel({
    required this.distno,
    required this.amount,
    required this.qrImgUrl,
    required this.transId,
  });

  factory GetUpiFundModel.fromJson(Map<String, dynamic> json) =>
      GetUpiFundModel(
        distno: json["distno"] is double
            ? (json["distno"] as double).toInt()
            : json["distno"],
        amount: json["amount"] is int
            ? (json["amount"] as int).toDouble()
            : json["amount"],
        qrImgUrl: json["qr_img_url"] ?? "",
        transId: json["transID"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "distno": distno,
        "amount": amount,
        "qr_img_url": qrImgUrl,
        "transID": transId,
      };
}

class UpdateMeetingViewRequestModel {
  int distno;
  String reqDate;
  String presentRank;
  String mobileNo;
  String baseLocation;
  String totalActiveId;
  String lastMonthPayout;
  String leaderUsername;
  String leaderName;
  String leaderMobileNo;
  String tDate;
  String tTime;
  String tLocation;
  String tVenue;
  String totalExpected;
  String totalDistributor;
  String totalGuest;
  String lastVisitMonth;
  int hallRent;
  int screenCharge;
  int soundSys;
  int waterFacility;
  int totalAmount;
  String businessDevelopment;
  String productTraining;
  String ndop;
  String ldp;
  String paidTraing;
  String highEndWorkshop;
  String bop;
  List<dynamic> imgList;

  UpdateMeetingViewRequestModel({
    required this.distno,
    required this.reqDate,
    required this.presentRank,
    required this.mobileNo,
    required this.baseLocation,
    required this.totalActiveId,
    required this.lastMonthPayout,
    required this.leaderUsername,
    required this.leaderName,
    required this.leaderMobileNo,
    required this.tDate,
    required this.tTime,
    required this.tLocation,
    required this.tVenue,
    required this.totalExpected,
    required this.totalDistributor,
    required this.totalGuest,
    required this.lastVisitMonth,
    required this.hallRent,
    required this.screenCharge,
    required this.soundSys,
    required this.waterFacility,
    required this.totalAmount,
    required this.businessDevelopment,
    required this.productTraining,
    required this.ndop,
    required this.ldp,
    required this.paidTraing,
    required this.highEndWorkshop,
    required this.bop,
    required this.imgList,
  });

  factory UpdateMeetingViewRequestModel.fromJson(Map<String, dynamic> json) =>
      UpdateMeetingViewRequestModel(
        distno: json["distno"],
        reqDate: json["req_date"],
        presentRank: json["present_rank"],
        mobileNo: json["mobile_no"],
        baseLocation: json["base_location"],
        totalActiveId: json["total_active_id"],
        lastMonthPayout: json["last_month_payout"],
        leaderUsername: json["leader_username"],
        leaderName: json["leader_name"],
        leaderMobileNo: json["leader_mobile_no"],
        tDate: json["t_date"],
        tTime: json["t_time"],
        tLocation: json["t_location"],
        tVenue: json["t_venue"],
        totalExpected: json["total_expected"],
        totalDistributor: json["total_distributor"],
        totalGuest: json["total_guest"],
        lastVisitMonth: json["last_visit_month"],
        hallRent: json["hall_rent"],
        screenCharge: json["screen_charge"],
        soundSys: json["sound_sys"],
        waterFacility: json["water_facility"],
        totalAmount: json["total_amount"],
        businessDevelopment: json["business_development"],
        productTraining: json["product_training"],
        ndop: json["NDOP"],
        ldp: json["LDP"],
        paidTraing: json["paid_traing"],
        highEndWorkshop: json["high_end_workshop"],
        bop: json["BOP"],
        imgList: List<dynamic>.from(json["ImgList"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "distno": distno,
        "req_date": reqDate,
        "present_rank": presentRank,
        "mobile_no": mobileNo,
        "base_location": baseLocation,
        "total_active_id": totalActiveId,
        "last_month_payout": lastMonthPayout,
        "leader_username": leaderUsername,
        "leader_name": leaderName,
        "leader_mobile_no": leaderMobileNo,
        "t_date": tDate,
        "t_time": tTime,
        "t_location": tLocation,
        "t_venue": tVenue,
        "total_expected": totalExpected,
        "total_distributor": totalDistributor,
        "total_guest": totalGuest,
        "last_visit_month": lastVisitMonth,
        "hall_rent": hallRent,
        "screen_charge": screenCharge,
        "sound_sys": soundSys,
        "water_facility": waterFacility,
        "total_amount": totalAmount,
        "business_development": businessDevelopment,
        "product_training": productTraining,
        "NDOP": ndop,
        "LDP": ldp,
        "paid_traing": paidTraing,
        "high_end_workshop": highEndWorkshop,
        "BOP": bop,
        "ImgList": List<dynamic>.from(imgList.map((x) => x)),
      };
}

class GetMatchingTeamReport {
  String distno;
  int totalLsideIds;
  int totalRsideIds;
  int totalLsideGreenIds;
  int totalRsideGreenIds;
  List<SideTeam> lSideTeam;
  List<SideTeam> rSideTeam;

  GetMatchingTeamReport({
    required this.distno,
    required this.totalLsideIds,
    required this.totalRsideIds,
    required this.totalLsideGreenIds,
    required this.totalRsideGreenIds,
    required this.lSideTeam,
    required this.rSideTeam,
  });

  factory GetMatchingTeamReport.fromJson(Map<String, dynamic> json) {
    return GetMatchingTeamReport(
      distno: json["distno"]?.toString() ?? '',
      totalLsideIds: json["total_Lside_ids"] ?? 0,
      totalRsideIds: json["total_Rside_ids"] ?? 0,
      totalLsideGreenIds: json["total_Lside_green_ids"] ?? 0,
      totalRsideGreenIds: json["total_Rside_green_ids"] ?? 0,
      lSideTeam: (json["LSide_Team"] as List?)
              ?.map((x) => SideTeam.fromJson(x))
              .toList() ??
          [],
      rSideTeam: (json["RSide_Team"] as List?)
              ?.map((x) => SideTeam.fromJson(x))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        "distno": distno,
        "total_Lside_ids": totalLsideIds,
        "total_Rside_ids": totalRsideIds,
        "total_Lside_green_ids": totalLsideGreenIds,
        "total_Rside_green_ids": totalRsideGreenIds,
        "LSide_Team": lSideTeam.map((x) => x.toJson()).toList(),
        "RSide_Team": rSideTeam.map((x) => x.toJson()).toList(),
      };

  @override
  String toString() {
    return 'GetMatchingTeamReport(distno: $distno, totalLsideIds: $totalLsideIds, totalRsideIds: $totalRsideIds, totalLsideGreenIds: $totalLsideGreenIds, totalRsideGreenIds: $totalRsideGreenIds, lSideTeam: $lSideTeam, rSideTeam: $rSideTeam)';
  }
}

class SideTeam {
  int srNo;
  String memberId;
  String memberName;
  String matchingId;
  String greenDate;
  int selfPv;
  String kycStatus;

  SideTeam({
    required this.srNo,
    required this.memberId,
    required this.memberName,
    required this.matchingId,
    required this.greenDate,
    required this.selfPv,
    required this.kycStatus,
  });

  factory SideTeam.fromJson(Map<String, dynamic> json) {
    return SideTeam(
      srNo: json["sr_no"] ?? 0,
      memberId: json["member_id"] ?? '',
      memberName: json["member_name"] ?? '',
      matchingId: json["matching_id"] ?? '',
      greenDate: json["green_date"] ?? '',
      selfPv: json["self_pv"] is int
          ? json["self_pv"]
          : (json["self_pv"] as num).toInt(),
      kycStatus: json["kyc_status"] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        "sr_no": srNo,
        "member_id": memberId,
        "member_name": memberName,
        "matching_id": matchingId,
        "green_date": greenDate,
        "self_pv": selfPv,
        "kyc_status": kycStatus,
      };

  @override
  String toString() {
    return 'SideTeam(srNo: $srNo, memberId: $memberId, memberName: $memberName, matchingId: $matchingId, greenDate: $greenDate, selfPv: $selfPv, kycStatus: $kycStatus)';
  }
}

class GetSupportTableModel {
  String ticketId;
  String ticketDate;
  String subject;
  String message;
  String messageResponse;
  String relatedTo;
  String status;

  GetSupportTableModel({
    required this.ticketId,
    required this.ticketDate,
    required this.subject,
    required this.message,
    required this.messageResponse,
    required this.relatedTo,
    required this.status,
  });

  factory GetSupportTableModel.fromJson(Map<String, dynamic> json) =>
      GetSupportTableModel(
        ticketId: json["ticket_id"],
        ticketDate: json["ticket_date"],
        subject: json["subject"],
        message: json["message"],
        messageResponse: json["message_response"],
        relatedTo: json["related_to"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "ticket_id": ticketId,
        "ticket_date": ticketDate,
        "subject": subject,
        "message": message,
        "message_response": messageResponse,
        "related_to": relatedTo,
        "status": status,
      };
}

class PlacementStatusModel {
  String message;

  PlacementStatusModel({
    required this.message,
  });

  factory PlacementStatusModel.fromJson(Map<String, dynamic> json) =>
      PlacementStatusModel(
        message: json["Message"],
      );

  Map<String, dynamic> toJson() => {
        "Message": message,
      };
}
class CartStockCheck {
  double depoCode;
  int productid;
  String name;
  double balance;

  CartStockCheck({
    required this.depoCode,
    required this.productid,
    required this.name,
    required this.balance,
  });

  factory CartStockCheck.fromJson(Map<String, dynamic> json) => CartStockCheck(
    depoCode: json["depo_code"],
    productid: json["productid"],
    name: json["name"],
    balance: json["balance"],
  );

  Map<String, dynamic> toJson() => {
    "depo_code": depoCode,
    "productid": productid,
    "name": name,
    "balance": balance,
  };
}

class CartItem {
  final int productId;
  final String name;
  final double price;
  int quantity;

  CartItem({
    required this.productId,
    required this.name,
    required this.price,
    this.quantity = 1, // Default quantity is 1
  });

  // ✅ Convert JSON to CartItem
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      productId: json["productid"],
      name: json["name"],
      price: json["price"].toDouble(),
      quantity: json["quantity"] ?? 1,
    );
  }

  // ✅ Convert CartItem to JSON
  Map<String, dynamic> toJson() {
    return {
      "productid": productId,
      "name": name,
      "price": price,
      "quantity": quantity,
    };
  }
}
class OfferProductModelQuickBuy {
  int srno;
  double productid;
  String productName;
  String hsnCode;
  double mrp;
  double dp;
  double taxRate;
  double pv;
  double totalPv;
  double bv;
  double totalBv;
  double itemQty;
  double itemRate;
  double amount;
  double packageId;
  String isFree;
  int offerCode;
  int claimId;
  String itemSelectionoption;
  String isFixed;

  OfferProductModelQuickBuy({
    required this.srno,
    required this.productid,
    required this.productName,
    required this.hsnCode,
    required this.mrp,
    required this.dp,
    required this.taxRate,
    required this.pv,
    required this.totalPv,
    required this.bv,
    required this.totalBv,
    required this.itemQty,
    required this.itemRate,
    required this.amount,
    required this.packageId,
    required this.isFree,
    required this.offerCode,
    required this.claimId,
    required this.itemSelectionoption,
    required this.isFixed,
  });

  factory OfferProductModelQuickBuy.fromJson(Map<String, dynamic> json) => OfferProductModelQuickBuy(
    srno: json["srno"],
    productid: json["productid"],
    productName: json["product_name"],
    hsnCode: json["hsn_code"],
    mrp: json["MRP"],
    dp: json["DP"],
    taxRate: json["tax_rate"],
    pv: json["PV"],
    totalPv: json["totalPV"],
    bv: json["BV"],
    totalBv: json["totalBV"],
    itemQty: json["item_qty"],
    itemRate: json["item_rate"],
    amount: json["amount"],
    packageId: json["package_id"],
    isFree: json["is_free"],
    offerCode: json["offer_code"],
    claimId: json["claim_id"],
    itemSelectionoption: json["item_selectionoption"],
    isFixed: json["is_fixed"],
  );

  Map<String, dynamic> toJson() => {
    "srno": srno,
    "productid": productid,
    "product_name": productName,
    "hsn_code": hsnCode,
    "MRP": mrp,
    "DP": dp,
    "tax_rate": taxRate,
    "PV": pv,
    "totalPV": totalPv,
    "BV": bv,
    "totalBV": totalBv,
    "item_qty": itemQty,
    "item_rate": itemRate,
    "amount": amount,
    "package_id": packageId,
    "is_free": isFree,
    "offer_code": offerCode,
    "claim_id": claimId,
    "item_selectionoption": itemSelectionoption,
    "is_fixed": isFixed,
  };
}

class NotificationModel {
  final int distno;
  final int unreadMsg;
  final List<MsgItem> msgList;

  NotificationModel({required this.distno, required this.unreadMsg, required this.msgList});

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      distno: json['distno'],
      unreadMsg: json['unread_msg'],
      msgList: List<MsgItem>.from(json['msgList'].map((x) => MsgItem.fromJson(x))),
    );
  }
}

class MsgItem {
  final int msgId;
  final String displayDate;
  final String title;
  final String titleImgUrl;
  final String longDesc;

  MsgItem({
    required this.msgId,
    required this.displayDate,
    required this.title,
    required this.titleImgUrl,
    required this.longDesc,
  });

  factory MsgItem.fromJson(Map<String, dynamic> json) {
    return MsgItem(
      msgId: json['msg_id'],
      displayDate: json['display_date'],
      title: json['title'],
      titleImgUrl: json['title_img_url'],
      longDesc: json['long_desc'],
    );
  }
}


class OrderDetailModel {
  final int orderNo;
  final String orderNoDisplay;
  final String orderDate;
  final double amount;
  final double cgstAmount;
  final double sgstAmount;
  final double igstAmount;
  final double freightCharges;
  final double otherCharges;
  final double roundOff;
  final double orderValue;
  final double totalPV;
  final double totalBV;
  final String saleType;
  final String orderStatus;
  final String shippingAddress;
  final List<OrderItem> itemList;

  OrderDetailModel({
    required this.orderNo,
    required this.orderNoDisplay,
    required this.orderDate,
    required this.amount,
    required this.cgstAmount,
    required this.sgstAmount,
    required this.igstAmount,
    required this.freightCharges,
    required this.otherCharges,
    required this.roundOff,
    required this.orderValue,
    required this.totalPV,
    required this.totalBV,
    required this.saleType,
    required this.orderStatus,
    required this.shippingAddress,
    required this.itemList,
  });

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailModel(
      orderNo: json['order_no'],
      orderNoDisplay: json['order_no_display'],
      orderDate: json['order_date'],
      amount: (json['amount'] ?? 0).toDouble(),
      cgstAmount: (json['cgst_amount'] ?? 0).toDouble(),
      sgstAmount: (json['sgst_amount'] ?? 0).toDouble(),
      igstAmount: (json['igst_amount'] ?? 0).toDouble(),
      freightCharges: (json['freight_charges'] ?? 0).toDouble(),
      otherCharges: (json['other_charges'] ?? 0).toDouble(),
      roundOff: (json['round_off'] ?? 0).toDouble(),
      orderValue: (json['order_value'] ?? 0).toDouble(),
      totalPV: (json['total_PV'] ?? 0).toDouble(),
      totalBV: (json['total_BV'] ?? 0).toDouble(),
      saleType: json['sale_type'],
      orderStatus: json['order_status'],
      shippingAddress: json['shipping_address'],
      itemList: (json['ItemList'] as List)
          .map((item) => OrderItem.fromJson(item))
          .toList(),
    );
  }
}

class OrderItem {
  final int productId;
  final String itemName;
  final double itemQty;
  final double itemRate;
  final double dp;
  final double unitPV;
  final double unitBV;
  final double totalPV;
  final double totalBV;
  final double totalAmount;
  final String brandName;
  final String customerName;
  final String imgUrl;

  OrderItem({
    required this.productId,
    required this.itemName,
    required this.itemQty,
    required this.itemRate,
    required this.dp,
    required this.unitPV,
    required this.unitBV,
    required this.totalPV,
    required this.totalBV,
    required this.totalAmount,
    required this.brandName,
    required this.customerName,
    required this.imgUrl,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['product_id'],
      itemName: json['item_name'],
      itemQty: (json['item_qty'] ?? 0).toDouble(),
      itemRate: (json['item_rate'] ?? 0).toDouble(),
      dp: (json['DP'] ?? 0).toDouble(),
      unitPV: (json['unit_pv'] ?? 0).toDouble(),
      unitBV: (json['unit_bv'] ?? 0).toDouble(),
      totalPV: (json['total_PV'] ?? 0).toDouble(),
      totalBV: (json['total_BV'] ?? 0).toDouble(),
      totalAmount: (json['total_amount'] ?? 0).toDouble(),
      brandName: json['brand_name'],
      customerName: json['customer_name'],
      imgUrl: json['img_url'],
    );
  }
}
// class PlacementTreeModel {
//   final double distno;
//   final String username;
//   final String name;
//   final String joinDate;
//   final String sponsorId;
//   final String placementId;
//   final String activeDate;
//   final String idStatus;
//   final String lSideTotalID;
//   final String rSideTotalID;
//   final String lSideGreen;
//   final String rSideGreen;
//   final String lSideDistno;
//   final String rSideDistno;
//   final String selfPv;
//   final String totalPv;
//   final String lSideTotalPv;
//   final String rSideTotalPv;
//   final String imgUrl;
//   final List<PlacementTreeModel> lSidePlacement;
//   final List<PlacementTreeModel> rSidePlacement;
//
//   PlacementTreeModel({
//     required this.distno,
//     required this.username,
//     required this.name,
//     required this.joinDate,
//     required this.sponsorId,
//     required this.placementId,
//     required this.activeDate,
//     required this.idStatus,
//     required this.lSideTotalID,
//     required this.rSideTotalID,
//     required this.lSideGreen,
//     required this.rSideGreen,
//     required this.lSideDistno,
//     required this.rSideDistno,
//     required this.selfPv,
//     required this.totalPv,
//     required this.lSideTotalPv,
//     required this.rSideTotalPv,
//     required this.imgUrl,
//     required this.lSidePlacement,
//     required this.rSidePlacement,
//   });
//
//   factory PlacementTreeModel.fromJson(Map<String, dynamic> json) {
//     return PlacementTreeModel(
//       distno: (json['distno'] ?? 0).toDouble(),
//       username: json['username'] ?? '',
//       name: json['name'] ?? '',
//       joinDate: json['join_date'] ?? '',
//       sponsorId: json['sponsor_id'] ?? '',
//       placementId: json['placement_id'] ?? '',
//       activeDate: json['active_date'] ?? '',
//       idStatus: json['id_status'] ?? '',
//       lSideTotalID: json['L_side_totalID'] ?? '',
//       rSideTotalID: json['R_side_totalID'] ?? '',
//       lSideGreen: json['L_side_green'] ?? '',
//       rSideGreen: json['R_side_green'] ?? '',
//       lSideDistno: json['L_side_distno'] ?? '',
//       rSideDistno: json['R_side_distno'] ?? '',
//       selfPv: json['self_pv'] ?? '',
//       totalPv: json['total_pv'] ?? '',
//       lSideTotalPv: json['lside_totalPV'] ?? '',
//       rSideTotalPv: json['rside_totalPV'] ?? '',
//       imgUrl: json['img_url'] ?? '',
//       lSidePlacement: (json['LSide_placement'] as List<dynamic>?)
//           ?.map((e) => PlacementTreeModel.fromJson(e))
//           .toList() ??
//           [],
//       rSidePlacement: (json['RSide_placement'] as List<dynamic>?)
//           ?.map((e) => PlacementTreeModel.fromJson(e))
//           .toList() ??
//           [],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'distno': distno,
//       'username': username,
//       'name': name,
//       'join_date': joinDate,
//       'sponsor_id': sponsorId,
//       'placement_id': placementId,
//       'active_date': activeDate,
//       'id_status': idStatus,
//       'L_side_totalID': lSideTotalID,
//       'R_side_totalID': rSideTotalID,
//       'L_side_green': lSideGreen,
//       'R_side_green': rSideGreen,
//       'L_side_distno': lSideDistno,
//       'R_side_distno': rSideDistno,
//       'self_pv': selfPv,
//       'total_pv': totalPv,
//       'lside_totalPV': lSideTotalPv,
//       'rside_totalPV': rSideTotalPv,
//       'img_url': imgUrl,
//       'LSide_placement': lSidePlacement.map((e) => e.toJson()).toList(),
//       'RSide_placement': rSidePlacement.map((e) => e.toJson()).toList(),
//     };
//   }
// }

class PlacementTreeModel {
  final double distno;
  final String username;
  final String name;
  final String joinDate;
  final String sponsorId;
  final String placementId;
  final String? introducerId;
  final String activeDate;
  final String idStatus;
  final String lSideTotalID;
  final String rSideTotalID;
  final String lSideGreen;
  final String rSideGreen;
  final String lSideDistno;
  final String rSideDistno;
  final String selfPv;
  final String totalPv;
  final String lsideTotalPV;
  final String rsideTotalPV;
  final String totalRbv;
  final String curRbv;
  final String imgUrl;
  final List<PlacementTreeModel> lSidePlacement;
  final List<PlacementTreeModel> rSidePlacement;

  PlacementTreeModel({
    required this.distno,
    required this.username,
    required this.name,
    required this.joinDate,
    required this.sponsorId,
    required this.placementId,
    required this.introducerId,
    required this.activeDate,
    required this.idStatus,
    required this.lSideTotalID,
    required this.rSideTotalID,
    required this.lSideGreen,
    required this.rSideGreen,
    required this.lSideDistno,
    required this.rSideDistno,
    required this.selfPv,
    required this.totalPv,
    required this.lsideTotalPV,
    required this.rsideTotalPV,
    required this.totalRbv,
    required this.curRbv,
    required this.imgUrl,
    required this.lSidePlacement,
    required this.rSidePlacement,
  });

  factory PlacementTreeModel.fromJson(Map<String, dynamic> json) {
    return PlacementTreeModel(
      distno: (json['distno'] as num).toDouble(),
      username: json['username'] ?? '',
      name: json['name'] ?? '',
      joinDate: json['join_date'] ?? '',
      sponsorId: json['sponsor_id'] ?? '',
      placementId: json['placement_id'] ?? '',
      introducerId: json['introducer_id'],
      activeDate: json['active_date'] ?? '',
      idStatus: json['id_status'] ?? '',
      lSideTotalID: json['L_side_totalID'] ?? '',
      rSideTotalID: json['R_side_totalID'] ?? '',
      lSideGreen: json['L_side_green'] ?? '',
      rSideGreen: json['R_side_green'] ?? '',
      lSideDistno: json['L_side_distno'] ?? '',
      rSideDistno: json['R_side_distno'] ?? '',
      selfPv: json['self_pv'] ?? '',
      totalPv: json['total_pv'] ?? '',
      lsideTotalPV: json['lside_totalPV'] ?? '',
      rsideTotalPV: json['rside_totalPV'] ?? '',
      totalRbv: json['total_rbv'] ?? '',
      curRbv: json['cur_rbv'] ?? '',
      imgUrl: json['img_url'] ?? '',
      lSidePlacement: (json['LSide_placement'] as List<dynamic>?)
          ?.map((e) => PlacementTreeModel.fromJson(e))
          .toList() ??
          [],
      rSidePlacement: (json['RSide_placement'] as List<dynamic>?)
          ?.map((e) => PlacementTreeModel.fromJson(e))
          .toList() ??
          [],
    );
  }
}
// lib/models/search_distno_model.dart

class SearchDistnoModel {
  final double searchDistno;

  SearchDistnoModel({required this.searchDistno});

  factory SearchDistnoModel.fromJson(Map<String, dynamic> json) {
    return SearchDistnoModel(
      searchDistno: (json['search_distno'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'search_distno': searchDistno,
    };
  }
}

class DirectTreeModel {
  final double distno;
  final String username;
  final String name;
  final String joinDate;
  final String activeDate;
  final String sponsorId;
  final String totalSelfBv;
  final String totalDownBv;
  final String curSelfBv;
  final String curDownBv;
  final String rank;
  final String idStatus;
  final String imgUrl;
  // ✅ REMOVED 'late final' -- now it's a mutable list
  List<DirectTreeDetails> directTreeDetails;

  DirectTreeModel({
    required this.distno,
    required this.username,
    required this.name,
    required this.joinDate,
    required this.activeDate,
    required this.sponsorId,
    required this.totalSelfBv,
    required this.totalDownBv,
    required this.curSelfBv,
    required this.curDownBv,
    required this.rank,
    required this.idStatus,
    required this.imgUrl,
    required this.directTreeDetails,
  });

  factory DirectTreeModel.fromJson(Map<String, dynamic> json) {
    return DirectTreeModel(
      distno: json['distno']?.toDouble() ?? 0.0,
      username: json['username'] ?? '',
      name: json['name'] ?? '',
      joinDate: json['join_date'] ?? '',
      activeDate: json['active_date'] ?? '',
      sponsorId: json['sponsor_id'] ?? '',
      totalSelfBv: json['total_self_bv'] ?? '',
      totalDownBv: json['total_down_bv'] ?? '',
      curSelfBv: json['cur_self_bv'] ?? '',
      curDownBv: json['cur_down_bv'] ?? '',
      rank: json['rank'] ?? '',
      idStatus: json['id_status'] ?? '',
      imgUrl: json['img_url'] ?? '',
      directTreeDetails: (json['direct_tree_details'] as List<dynamic>?)
          ?.map((e) => DirectTreeDetails.fromJson(e as Map<String, dynamic>)) // Added as Map<String, dynamic>
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'distno': distno,
      'username': username,
      'name': name,
      'join_date': joinDate,
      'active_date': activeDate,
      'sponsor_id': sponsorId,
      'total_self_bv': totalSelfBv,
      'total_down_bv': totalDownBv,
      'cur_self_bv': curSelfBv,
      'cur_down_bv': curDownBv,
      'rank': rank,
      'id_status': idStatus,
      'img_url': imgUrl,
      'direct_tree_details':
      directTreeDetails.map((e) => e.toJson()).toList(),
    };
  }
}

class DirectTreeDetails {
  final double distno;
  final String username;
  final String name;
  final String joinDate;
  final String activeDate;
  final String sponsorId;
  final String totalSelfBv;
  final String totalDownBv;
  final String curSelfBv;
  final String curDownBv;
  final String rank;
  final String idStatus;
  final String imgUrl;

  DirectTreeDetails({
    required this.distno,
    required this.username,
    required this.name,
    required this.joinDate,
    required this.activeDate,
    required this.sponsorId,
    required this.totalSelfBv,
    required this.totalDownBv,
    required this.curSelfBv,
    required this.curDownBv,
    required this.rank,
    required this.idStatus,
    required this.imgUrl,
  });

  factory DirectTreeDetails.fromJson(Map<String, dynamic> json) {
    return DirectTreeDetails(
      distno: json['distno']?.toDouble() ?? 0.0,
      username: json['username'] ?? '',
      name: json['name'] ?? '',
      joinDate: json['join_date'] ?? '',
      activeDate: json['active_date'] ?? '',
      sponsorId: json['sponsor_id'] ?? '',
      totalSelfBv: json['total_self_bv'] ?? '',
      totalDownBv: json['total_down_bv'] ?? '',
      curSelfBv: json['cur_self_bv'] ?? '',
      curDownBv: json['cur_down_bv'] ?? '',
      rank: json['rank'] ?? '',
      idStatus: json['id_status'] ?? '',
      imgUrl: json['img_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'distno': distno,
      'username': username,
      'name': name,
      'join_date': joinDate,
      'active_date': activeDate,
      'sponsor_id': sponsorId,
      'total_self_bv': totalSelfBv,
      'total_down_bv': totalDownBv,
      'cur_self_bv': curSelfBv,
      'cur_down_bv': curDownBv,
      'rank': rank,
      'id_status': idStatus,
      'img_url': imgUrl,
    };
  }
}
