import 'dart:convert';

UserProfile userProfileFromJson(String str) =>
    UserProfile.fromJson(json.decode(str));

String userProfileToJson(UserProfile data) => json.encode(data.toJson());

class UserProfile {
  String distno;
  String name;
  String mobile;
  String email;
  String dob;
  String gender;
  String profileImg;
  String appStatus;
  String appMsg;

  UserProfile({
    required this.distno,
    required this.name,
    required this.mobile,
    required this.email,
    required this.dob,
    required this.gender,
    required this.profileImg,
    required this.appStatus,
    required this.appMsg,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        distno: json["distno"],
        name: json["Name"],
        mobile: json["Mobile"],
        email: json["Email"],
        dob: json["DOB"],
        gender: json["gender"],
        profileImg: json["profile_img"] ?? "",
        appStatus: json["app_status"],
        appMsg: json["app_msg"],
      );

  Map<String, dynamic> toJson() => {
        "distno": distno,
        "Name": name,
        "Mobile": mobile,
        "Email": email,
        "DOB": dob,
        "gender": gender,
        "profile_img": profileImg,
        "app_status": appStatus,
        "app_msg": appMsg,
      };
}

class StateModel {
  int stateCode;
  String stateName;

  StateModel({
    required this.stateCode,
    required this.stateName,
  });

  factory StateModel.fromJson(Map<String, dynamic> json) => StateModel(
        stateCode: json["state_code"],
        stateName: json["state_name"],
      );

  Map<String, dynamic> toJson() => {
        "state_code": stateCode,
        "state_name": stateName,
      };
}

class DistrictModel {
  double distCode;
  String distName;

  DistrictModel({
    required this.distCode,
    required this.distName,
  });

  factory DistrictModel.fromJson(Map<String, dynamic> json) => DistrictModel(
        distCode: json["dist_code"],
        distName: json["dist_name"],
      );

  Map<String, dynamic> toJson() => {
        "dist_code": distCode,
        "dist_name": distName,
      };
}

DistributorUserProfile distributorUserProfileFromJson(String str) =>
    DistributorUserProfile.fromJson(json.decode(str));

String distributorUserProfileToJson(DistributorUserProfile data) =>
    json.encode(data.toJson());

class DistributorUserProfile {
  String userType;
  double distno;
  String username;
  String distname;
  String fname;
  String dob;
  String gender;
  String countryCode;
  String countryName;
  String stateCode;
  String stateName;
  String distCode;
  String distName;
  String city;
  String pincode;
  String mobile;
  String email;
  String address;
  String bankName;
  String branchName;
  String ifscCode;
  String acctHolderName;
  String acctNo;
  String panNo;
  String nomineeName;
  String nomineeRelation;
  String nomineeCity;
  String nomineeStateCode;
  String nomineeStateName;
  String nomineeAddress;
  String nomineeDob;
  String nomineeCountryCode;
  String nomineeCountryName;
  String profilePhoto;
  String kycStatus;
  String idStatus;
  String rankName;

  DistributorUserProfile({
    required this.userType,
    required this.distno,
    required this.username,
    required this.distname,
    required this.fname,
    required this.dob,
    required this.gender,
    required this.countryCode,
    required this.countryName,
    required this.stateCode,
    required this.stateName,
    required this.distCode,
    required this.distName,
    required this.city,
    required this.pincode,
    required this.mobile,
    required this.email,
    required this.address,
    required this.bankName,
    required this.branchName,
    required this.ifscCode,
    required this.acctHolderName,
    required this.acctNo,
    required this.panNo,
    required this.nomineeName,
    required this.nomineeRelation,
    required this.nomineeCity,
    required this.nomineeStateCode,
    required this.nomineeStateName,
    required this.nomineeAddress,
    required this.nomineeDob,
    required this.nomineeCountryCode,
    required this.nomineeCountryName,
    required this.profilePhoto,
    required this.kycStatus,
    required this.idStatus,
    required this.rankName,
  });

  factory DistributorUserProfile.fromJson(Map<String, dynamic> json) =>
      DistributorUserProfile(
        userType: json["user_type"],
        distno: json["distno"],
        username: json["username"],
        distname: json["distname"],
        fname: json["fname"],
        dob: json["dob"],
        gender: json["gender"],
        countryCode: json["country_code"],
        countryName: json["country_name"],
        stateCode: json["state_code"],
        stateName: json["state_name"],
        distCode: json["dist_code"],
        distName: json["dist_name"],
        city: json["city"],
        pincode: json["pincode"],
        mobile: json["mobile"],
        email: json["email"],
        address: json["address"],
        bankName: json["bank_name"],
        branchName: json["branch_name"],
        ifscCode: json["ifsc_code"],
        acctHolderName: json["acct_holder_name"],
        acctNo: json["acct_no"],
        panNo: json["pan_no"],
        nomineeName: json["nominee_name"],
        nomineeRelation: json["nominee_relation"],
        nomineeCity: json["nominee_city"],
        nomineeStateCode: json["nominee_state_code"],
        nomineeStateName: json["nominee_state_name"],
        nomineeAddress: json["nominee_address"],
        nomineeDob: json["nominee_dob"],
        nomineeCountryCode: json["nominee_country_code"],
        nomineeCountryName: json["nominee_country_name"],
        profilePhoto: json["profile_photo"],
        kycStatus: json["kyc_status"],
        idStatus: json["id_status"],
        rankName: json["rank_name"],
      );

  Map<String, dynamic> toJson() => {
        "user_type": userType,
        "distno": distno,
        "username": username,
        "distname": distname,
        "fname": fname,
        "dob": dob,
        "gender": gender,
        "country_code": countryCode,
        "country_name": countryName,
        "state_code": stateCode,
        "state_name": stateName,
        "dist_code": distCode,
        "dist_name": distName,
        "city": city,
        "pincode": pincode,
        "mobile": mobile,
        "email": email,
        "address": address,
        "bank_name": bankName,
        "branch_name": branchName,
        "ifsc_code": ifscCode,
        "acct_holder_name": acctHolderName,
        "acct_no": acctNo,
        "pan_no": panNo,
        "nominee_name": nomineeName,
        "nominee_relation": nomineeRelation,
        "nominee_city": nomineeCity,
        "nominee_state_code": nomineeStateCode,
        "nominee_state_name": nomineeStateName,
        "nominee_address": nomineeAddress,
        "nominee_dob": nomineeDob,
        "nominee_country_code": nomineeCountryCode,
        "nominee_country_name": nomineeCountryName,
        "profile_photo": profilePhoto,
        "kyc_status": kycStatus,
        "id_status": idStatus,
        "rank_name": rankName,
      };
}

class BankDepositDetail {
  String paymentMode;
  String depositeBankCode;
  String depositeBranchName;
  String depositeBranchIfscCode;
  String depositeDate;
  // int depositeAmount;
  double depositeAmount;
  String paidToCompanyBankCode;
  String utrNo;
  String decription;
  String slipImgData;

  BankDepositDetail({
    required this.paymentMode,
    required this.depositeBankCode,
    required this.depositeBranchName,
    required this.depositeBranchIfscCode,
    required this.depositeDate,
    required this.depositeAmount,
    required this.paidToCompanyBankCode,
    required this.utrNo,
    required this.decription,
    required this.slipImgData,
  });

  factory BankDepositDetail.fromJson(Map<String, dynamic> json) =>
      BankDepositDetail(
        paymentMode: json["payment_mode"],
        depositeBankCode: json["deposite_bank_code"],
        depositeBranchName: json["deposite_branch_name"],
        depositeBranchIfscCode: json["deposite_branch_ifsc_code"],
        depositeDate: json["deposite_date"],
        depositeAmount: json["deposite_amount"],
        paidToCompanyBankCode: json["paid_to_company_bank_code"],
        utrNo: json["utr_no"],
        decription: json["decription"],
        slipImgData: json["slip_img_data"],
      );

  Map<String, dynamic> toJson() => {
        "payment_mode": paymentMode,
        "deposite_bank_code": depositeBankCode,
        "deposite_branch_name": depositeBranchName,
        "deposite_branch_ifsc_code": depositeBranchIfscCode,
        "deposite_date": depositeDate,
        "deposite_amount": depositeAmount,
        "paid_to_company_bank_code": paidToCompanyBankCode,
        "utr_no": utrNo,
        "decription": decription,
        "slip_img_data": slipImgData,
      };
}

class UpdateBankDetailScreen {
  int bankCode;
  String bankName;
  String branchName;
  String acctHolderName;
  String acctNo;
  String ifscCode;
  String panNo;
  String fssaiNo;

  UpdateBankDetailScreen({
    required this.bankCode,
    required this.bankName,
    required this.branchName,
    required this.acctHolderName,
    required this.acctNo,
    required this.ifscCode,
    required this.panNo,
    required this.fssaiNo,
  });

  factory UpdateBankDetailScreen.fromJson(Map<String, dynamic> json) =>
      UpdateBankDetailScreen(
        bankCode: json["bank_code"],
        bankName: json["bank_name"],
        branchName: json["branch_name"],
        acctHolderName: json["acct_holder_name"],
        acctNo: json["acct_no"],
        ifscCode: json["ifsc_code"],
        panNo: json["pan_no"],
        fssaiNo: json["fssai_no"],
      );

  Map<String, dynamic> toJson() => {
        "bank_code": bankCode,
        "bank_name": bankName,
        "branch_name": branchName,
        "acct_holder_name": acctHolderName,
        "acct_no": acctNo,
        "ifsc_code": ifscCode,
        "pan_no": panNo,
        "fssai_no": fssaiNo,
      };
}

class GetPurchaseListTableModel {
  int mId;
  String billNo;
  String billDate;
  double amount;
  double cgstAmount;
  double sgstAmount;
  double igstAmount;
  double freightCharges;
  double otherCharges;
  double roundOff;
  double billValue;
  double totalPv;
  double totalBv;
  String saleType;
  String dispatchRemark;
  List<ItemList> itemList;

  GetPurchaseListTableModel({
    required this.mId,
    required this.billNo,
    required this.billDate,
    required this.amount,
    required this.cgstAmount,
    required this.sgstAmount,
    required this.igstAmount,
    required this.freightCharges,
    required this.otherCharges,
    required this.roundOff,
    required this.billValue,
    required this.totalPv,
    required this.totalBv,
    required this.saleType,
    required this.dispatchRemark,
    required this.itemList,
  });

  factory GetPurchaseListTableModel.fromJson(Map<String, dynamic> json) =>
      GetPurchaseListTableModel(
        mId: json["M_ID"],
        billNo: json["bill_no"],
        billDate: json["bill_date"],
        amount: json["amount"]?.toDouble() ?? 0.0,
        cgstAmount: json["cgst_amount"]?.toDouble() ?? 0.0,
        sgstAmount: json["sgst_amount"]?.toDouble() ?? 0.0,
        igstAmount: json["igst_amount"]?.toDouble() ?? 0.0,
        freightCharges: json["freight_charges"]?.toDouble() ?? 0.0,
        otherCharges: json["other_charges"]?.toDouble() ?? 0.0,
        roundOff: json["round_off"]?.toDouble() ?? 0.0,
        billValue: json["bill_value"]?.toDouble() ?? 0.0,
        totalPv: json["total_PV"]?.toDouble() ?? 0.0,
        totalBv: json["total_BV"]?.toDouble() ?? 0.0,
        saleType: json["sale_type"],
        dispatchRemark: json["dispatch_remark"],
        itemList: List<ItemList>.from(
            json["ItemList"].map((x) => ItemList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "M_ID": mId,
        "bill_no": billNo,
        "bill_date": billDate,
        "amount": amount,
        "cgst_amount": cgstAmount,
        "sgst_amount": sgstAmount,
        "igst_amount": igstAmount,
        "freight_charges": freightCharges,
        "other_charges": otherCharges,
        "round_off": roundOff,
        "bill_value": billValue,
        "total_PV": totalPv,
        "total_BV": totalBv,
        "sale_type": saleType,
        "dispatch_remark": dispatchRemark,
        "ItemList": List<dynamic>.from(itemList.map((x) => x.toJson())),
      };
}

class ItemList {
  int mId;
  int srNo;
  int productId;
  String itemName;
  String hsnCode;
  double dp;
  double itemQty;
  double itemRate;
  double taxableAmount;
  double cgstRate;
  double cgstAmount;
  double sgstRate;
  double sgstAmount;
  double igstRate;
  double igstAmount;
  double totalAmount;
  double unitPv;
  double unitBv;
  double totalPv;
  double totalBv;

  ItemList({
    required this.mId,
    required this.srNo,
    required this.productId,
    required this.itemName,
    required this.hsnCode,
    required this.dp,
    required this.itemQty,
    required this.itemRate,
    required this.taxableAmount,
    required this.cgstRate,
    required this.cgstAmount,
    required this.sgstRate,
    required this.sgstAmount,
    required this.igstRate,
    required this.igstAmount,
    required this.totalAmount,
    required this.unitPv,
    required this.unitBv,
    required this.totalPv,
    required this.totalBv,
  });

  factory ItemList.fromJson(Map<String, dynamic> json) => ItemList(
        mId: json["m_id"],
        srNo: json["sr_no"],
        productId: json["product_id"],
        itemName: json["item_name"],
        hsnCode: json["hsn_code"],
        dp: json["DP"]?.toDouble() ?? 0.0,
        itemQty: json["item_qty"]?.toDouble() ?? 0.0,
        itemRate: json["item_rate"]?.toDouble() ?? 0.0,
        taxableAmount: json["taxable_amount"]?.toDouble() ?? 0.0,
        cgstRate: json["cgst_rate"]?.toDouble() ?? 0.0,
        cgstAmount: json["cgst_amount"]?.toDouble() ?? 0.0,
        sgstRate: json["sgst_rate"]?.toDouble() ?? 0.0,
        sgstAmount: json["sgst_amount"]?.toDouble() ?? 0.0,
        igstRate: json["igst_rate"]?.toDouble() ?? 0.0,
        igstAmount: json["igst_amount"]?.toDouble() ?? 0.0,
        totalAmount: json["total_amount"]?.toDouble() ?? 0.0,
        unitPv: json["unit_pv"]?.toDouble() ?? 0.0,
        unitBv: json["unit_bv"]?.toDouble() ?? 0.0,
        totalPv: json["total_PV"]?.toDouble() ?? 0.0,
        totalBv: json["total_BV"]?.toDouble() ?? 0.0,
      );

  Map<String, dynamic> toJson() => {
        "m_id": mId,
        "sr_no": srNo,
        "product_id": productId,
        "item_name": itemName,
        "hsn_code": hsnCode,
        "DP": dp,
        "item_qty": itemQty,
        "item_rate": itemRate,
        "taxable_amount": taxableAmount,
        "cgst_rate": cgstRate,
        "cgst_amount": cgstAmount,
        "sgst_rate": sgstRate,
        "sgst_amount": sgstAmount,
        "igst_rate": igstRate,
        "igst_amount": igstAmount,
        "total_amount": totalAmount,
        "unit_pv": unitPv,
        "unit_bv": unitBv,
        "total_PV": totalPv,
        "total_BV": totalBv,
      };
}

class WebUrlModel {
  int pageId;
  String pageName;
  String pageUrl;

  WebUrlModel({
    required this.pageId,
    required this.pageName,
    required this.pageUrl,
  });

  factory WebUrlModel.fromJson(Map<String, dynamic> json) => WebUrlModel(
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

class PriceListModel {
  String url;

  PriceListModel({
    required this.url,
  });

  factory PriceListModel.fromJson(Map<String, dynamic> json) => PriceListModel(
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
      };
}

class DistnoTypeModel {
  String userType;
  String distno;
  String username;
  String distname;
  String mobile;
  String joinddate;
  String paiddate;
  String idStatus;
  String loginStatus;
  String binarySponsorId;
  String repSponsorId;

  DistnoTypeModel({
    required this.userType,
    required this.distno,
    required this.username,
    required this.distname,
    required this.mobile,
    required this.joinddate,
    required this.paiddate,
    required this.idStatus,
    required this.loginStatus,
    required this.binarySponsorId,
    required this.repSponsorId,
  });

  factory DistnoTypeModel.fromJson(Map<String, dynamic> json) =>
      DistnoTypeModel(
        userType: json["user_type"],
        distno: json["distno"],
        username: json["username"],
        distname: json["distname"],
        mobile: json["mobile"],
        joinddate: json["joinddate"],
        paiddate: json["paiddate"],
        idStatus: json["id_status"],
        loginStatus: json["login_status"],
        binarySponsorId: json["binary_sponsor_id"],
        repSponsorId: json["rep_sponsor_id"],
      );

  Map<String, dynamic> toJson() => {
        "user_type": userType,
        "distno": distno,
        "username": username,
        "distname": distname,
        "mobile": mobile,
        "joinddate": joinddate,
        "paiddate": paiddate,
        "id_status": idStatus,
        "login_status": loginStatus,
        "binary_sponsor_id": binarySponsorId,
        "rep_sponsor_id": repSponsorId,
      };
}

class RegisterSuccessfulModel {
  String name;
  String username;
  String password;

  RegisterSuccessfulModel({
    required this.name,
    required this.username,
    required this.password,
  });

  factory RegisterSuccessfulModel.fromJson(Map<String, dynamic> json) =>
      RegisterSuccessfulModel(
        name: json["name"],
        username: json["username"],
        password: json["password"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "username": username,
        "password": password,
      };
}

class LoginDetaileModel {
  double distno;
  String username;
  String name;
  String mobileNo;
  String emailId;
  String acceptPolicy;
  String fyear;
  String userType;

  LoginDetaileModel({
    required this.distno,
    required this.username,
    required this.name,
    required this.mobileNo,
    required this.emailId,
    required this.acceptPolicy,
    required this.fyear,
    required this.userType,
  });

  factory LoginDetaileModel.fromJson(Map<String, dynamic> json) =>
      LoginDetaileModel(
        distno: json["distno"],
        username: json["username"],
        name: json["name"],
        mobileNo: json["mobile_no"],
        emailId: json["email_id"],
        acceptPolicy: json["accept_policy"],
        fyear: json["fyear"],
        userType: json["user_type"],
      );

  Map<String, dynamic> toJson() => {
        "distno": distno,
        "username": username,
        "name": name,
        "mobile_no": mobileNo,
        "email_id": emailId,
        "accept_policy": acceptPolicy,
        "fyear": fyear,
        "user_type": userType,
      };
}
