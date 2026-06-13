class SelectedOfferModel {
  String status;
  String prodId;
  String productName;
  String batchNo;
  String barcode;
  String hsnCode;
  String uom;
  double weight;
  int qty;
  double actualMrp;
  double actualDp;
  double mrp;
  double dp;
  double rate;
  double bv;
  double rp;
  double discPer;
  double discAmt;
  String taxType;
  double cgstPer;
  double cgstAmt;
  double taxPer;
  double taxAmt;
  double igstPer;
  double igstAmt;
  int cessPer;
  double cessAmt;
  double amount;
  double totalBv;
  int offerUid;
  double partyCommssnLessDp;
  int spclOfferId;
  String isKit;
  String prodType;
  bool enable = true;

  SelectedOfferModel({
    required this.status,
    required this.prodId,
    required this.productName,
    required this.batchNo,
    required this.barcode,
    required this.hsnCode,
    required this.uom,
    required this.weight,
    required this.qty,
    this.enable = true,
    required this.actualMrp,
    required this.actualDp,
    required this.mrp,
    required this.dp,
    required this.rate,
    required this.bv,
    required this.rp,
    required this.discPer,
    required this.discAmt,
    required this.taxType,
    required this.cgstPer,
    required this.cgstAmt,
    required this.taxPer,
    required this.taxAmt,
    required this.igstPer,
    required this.igstAmt,
    required this.cessPer,
    required this.cessAmt,
    required this.amount,
    required this.totalBv,
    required this.offerUid,
    required this.partyCommssnLessDp,
    required this.spclOfferId,
    required this.isKit,
    required this.prodType,
  });

  factory SelectedOfferModel.fromJson(Map<String, dynamic> json) =>
      SelectedOfferModel(
        status: json["Status"],
        prodId: json["ProdId"],
        productName: json["ProductName"],
        batchNo: json["BatchNo"],
        barcode: json["Barcode"],
        hsnCode: json["HSNCode"],
        uom: json["UOM"],
        weight: json["Weight"],
        qty: json["Qty"],
        enable: true,
        actualMrp: json["ActualMRP"],
        actualDp: json["ActualDP"],
        mrp: json["MRP"],
        dp: json["DP"],
        rate: json["Rate"]?.toDouble(),
        bv: json["BV"],
        rp: json["RP"],
        discPer: json["DiscPer"],
        discAmt: json["DiscAmt"],
        taxType: json["TaxType"],
        cgstPer: json["CGSTPer"],
        cgstAmt: json["CGSTAmt"],
        taxPer: json["TaxPer"],
        taxAmt: json["TaxAmt"],
        igstPer: json["IGSTPer"],
        igstAmt: json["IGSTAmt"],
        cessPer: json["CessPer"],
        cessAmt: json["CessAmt"],
        amount: json["Amount"],
        totalBv: json["TotalBV"],
        offerUid: json["OfferUID"],
        partyCommssnLessDp: json["PartyCommssnLessDP"],
        spclOfferId: json["SpclOfferId"],
        isKit: json["IsKit"],
        prodType: json["ProdType"],
      );

  Map<String, dynamic> toJson() => {
        "Status": status,
        "ProdId": prodId,
        "ProductName": productName,
        "BatchNo": batchNo,
        "Barcode": barcode,
        "HSNCode": hsnCode,
        "UOM": uom,
        "Weight": weight,
        "Qty": qty,
        "ActualMRP": actualMrp,
        "ActualDP": actualDp,
        "MRP": mrp,
        "DP": dp,
        "Rate": rate,
        "BV": bv,
        "RP": rp,
        "DiscPer": discPer,
        "DiscAmt": discAmt,
        "TaxType": taxType,
        "CGSTPer": cgstPer,
        "CGSTAmt": cgstAmt,
        "TaxPer": taxPer,
        "TaxAmt": taxAmt,
        "IGSTPer": igstPer,
        "IGSTAmt": igstAmt,
        "CessPer": cessPer,
        "CessAmt": cessAmt,
        "Amount": amount,
        "TotalBV": totalBv,
        "OfferUID": offerUid,
        "PartyCommssnLessDP": partyCommssnLessDp,
        "SpclOfferId": spclOfferId,
        "IsKit": isKit,
        "ProdType": prodType,
        // "ProdType": prodType,
      };
}

class SelectedOfferDetailModel {
  String message;
  String status;
  double spclOfferAmount;
  double freeValue;
  String imported;
  int maxQty;

  SelectedOfferDetailModel({
    required this.message,
    required this.status,
    required this.spclOfferAmount,
    required this.freeValue,
    required this.imported,
    required this.maxQty,
  });

  factory SelectedOfferDetailModel.fromJson(Map<String, dynamic> json) =>
      SelectedOfferDetailModel(
        message: json["Message"],
        status: json["Status"],
        spclOfferAmount: json["SpclOfferAmount"],
        freeValue: json["FreeValue"],
        imported: json["Imported"],
        maxQty: json["MaxQty"],
      );

  Map<String, dynamic> toJson() => {
        "Message": message,
        "Status": status,
        "SpclOfferAmount": spclOfferAmount,
        "FreeValue": freeValue,
        "Imported": imported,
        "MaxQty": maxQty,
      };
}
