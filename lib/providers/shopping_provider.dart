import 'dart:convert';

import 'package:hoprise/model/home_data_model.dart';
import 'package:hoprise/model/order_list_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:intl/intl.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/api_urls.dart';
import '../constants/app_cache.dart';
import '../model/achievers_detail_list_model.dart';
import '../model/address_model.dart';
import '../model/api_response.dart';
import '../model/cart_model.dart';
import '../model/category_model.dart';
import '../model/offer_model.dart';
import '../model/rating_rewiew_model.dart';
import '../screens/Distributor/my_order_screen/product_offer_section_quickbuy.dart';
import '../services/app_services.dart';
import 'distributor_provider.dart';
import 'loginProvider.dart';

class ShoppingProvider extends ChangeNotifier {
  bool loading = false;
  String searchContent = '';
  final _apiClient = APIService.ApiClient();
  final AppCache cache = AppCache();
  List<CategoryModel> categoryModel = List.empty(growable: true);
  String paymentId = "";

  void setPaymentId(String id) {
    paymentId = id;
  }

  HomeDataModel? homeDataModel;
  AchieversDetailList? currentBannerUser;
  List<ProductListModel>? wishlistModel;
  List<AchieversDetailList> achieversDetailList = List.empty(growable: true);
  List<OrderListModel> orderListModel = List.empty(growable: true);
  List<ProductListModel> currentCatProducts = List.empty(growable: true);
  ProductDetailModel? productDetail;
  List<CartModel> cartModel = List.empty(growable: true);
  List<OfferProductModelQuickBuy> offerProductModelQuickBuy = List.empty(growable: true);
  OrderListModel? currentOrderProductList;
  RatingReviewModel? ratingReviewModel;
  String currentOrderNo = '';
  List<SelectedOfferModel> currentOfferProductList = List.empty(growable: true);
  List<SelectedOfferDetailModel> currentOfferDetailProductList =
  List.empty(growable: true);


  List<AddressModel> addressModel = List.empty(growable: true);
  var cartTotalQty = 0.0;
  var cartTotalProductAmount = 0.0;
  var cartTotalAmount = 0.0;

  var cartTotalShipCharge = 0.0;

  List<SelectedOfferModel> currentOfferOrderDetail = List.empty(growable: true);
  List<SelectedOfferModel> currentOfferProductDetail =
  List.empty(growable: true);
  addOfferOrderDetail(model) {
    var maxQty = 0;
    currentOfferProductDetail.add(model);
    currentOfferProductDetail.map((e) => maxQty += e.qty).toList();

    print(currentOfferProductDetail);
    if (maxQty <= currentOfferDetailProductList.first.maxQty) {
      currentOfferOrderDetail.clear();
      currentOfferOrderDetail.addAll(currentOfferProductDetail);
    }
    print(currentOfferOrderDetail);
  }

  double cartTotalPBV = 0.0;
  double cartTotalFBV = 0.0;
  double cartTotalRBV = 0.0;
  double cartTotalDPAmount = 0.0;

  Future<List<int>> getSelectedOfferCodesFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> offerCodesStringList =
        prefs.getStringList('selectedOfferCodes') ?? [];
    return offerCodesStringList
        .map((e) => int.tryParse(e) ?? 0)
        .where((e) => e > 0)
        .toList();
  }

  // Future<void> calculateCartTotalAmount() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //
  //   // 🟡 Get saleType from SharedPreferences
  //   String? selectedSaleTypeStr = prefs.getString('saleTypeIdQuickBuy');
  //   int saleType = int.tryParse(selectedSaleTypeStr ?? '0') ?? 0;
  //   print("🟡 Sale Type (from prefs): $selectedSaleTypeStr ➜ $saleType");
  //
  //   int selectedPackageType =
  //       int.tryParse(prefs.getString('selectedPackageType') ?? '0') ?? 0;
  //
  //   String? depoCodeStr = prefs.getString('purchaseFrom');
  //   int? depoCode = (depoCodeStr != null && depoCodeStr.isNotEmpty)
  //       ? int.tryParse(depoCodeStr)
  //       : null;
  //
  //   // ✅ Get offerCode map (productid → offerCode)
  //   String? offerProductMapString = prefs.getString('selectedOfferProductMap');
  //   Map<int, int> offerProductMap = {};
  //   if (offerProductMapString != null) {
  //     try {
  //       Map<String, dynamic> rawMap = jsonDecode(offerProductMapString);
  //       offerProductMap =
  //           rawMap.map((key, value) => MapEntry(int.parse(key), value as int));
  //       print("🛒 Loaded offer product map: $offerProductMap");
  //     } catch (e) {
  //       print("❌ Error parsing offerProductMap: $e");
  //     }
  //   }
  //
  //   var qty = 0.0, mrpAmount = 0.0, dpAmount = 0.0;
  //   double totalPV = 0.0, totalBV = 0.0;
  //   double fbvTotal = 0.0, rbvTotal = 0.0;
  //
  //   for (var item in cartModel) {
  //     double quantity = item.qty.toDouble();
  //     double countMRP = item.mrp.toDouble();
  //     double countDP = item.dp.toDouble();
  //     double pv1 = item.pv.toDouble();
  //     double bv1 = item.bv.toDouble();
  //
  //     qty += quantity;
  //     mrpAmount += (countMRP * quantity);
  //     dpAmount += (countDP * quantity);
  //
  //     double finalPV = saleType == 1 ? pv1 : 0;
  //     double finalBV = saleType == 2 ? bv1 : 0;
  //
  //     totalPV += (finalPV * quantity);
  //     totalBV += (finalBV * quantity);
  //     fbvTotal += (pv1 * quantity); // Always accumulate full PV
  //     rbvTotal += (bv1 * quantity); // Always accumulate full BV
  //
  //     item.depoCode = depoCode;
  //     item.offerCode = offerProductMap[item.productid] ?? 0;
  //     item.amount = countDP * quantity;
  //     item.totalPv = finalPV * quantity;
  //     item.totalBv = finalBV * quantity;
  //     item.pv = pv1; // ✅ Always store full PV
  //     item.bv = bv1; // ✅ Always store full BV
  //     item.itemRate = countDP;
  //     item.packageId = selectedPackageType;
  //     item.saleType = saleType;
  //   }
  //
  //   cartTotalQty = qty;
  //   cartTotalProductAmount = mrpAmount;
  //   cartTotalDPAmount = dpAmount;
  //   cartTotalFBV = fbvTotal;
  //   cartTotalRBV = rbvTotal;
  //
  //   await getShippingCharge(cartTotalProductAmount);
  //
  //   double totalOfferAmount = prefs.getDouble('totalOfferAmount') ?? 0.0;
  //
  //   if (totalOfferAmount > 0) {
  //     cartTotalAmount =
  //         cartTotalDPAmount + cartTotalShipCharge + totalOfferAmount;
  //     print("✅ Offer applied: ₹$totalOfferAmount");
  //   } else {
  //     cartTotalAmount = cartTotalDPAmount + cartTotalShipCharge;
  //     print("🧾 No offer applied.");
  //   }
  //
  //   print(
  //       "🧮 Final Amount = DP ₹$cartTotalDPAmount + Shipping ₹$cartTotalShipCharge + Offer ₹$totalOfferAmount = ₹$cartTotalAmount");
  //   notifyListeners();
  // }

  Future<void> calculateCartTotalAmount({String? userId}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // It's crucial to pass userId if it's needed for prefs keys here.
    // If this function is called immediately after getCartItems(), userId might already be available.
    userId ??= await cache.getUserId(); // Ensure userId is available

    // 🟡 Get saleType from SharedPreferences (using user-specific key for consistency)
    String? selectedSaleTypeStr = prefs.getString('saleTypeIdQuickBuy_$userId'); // ✅ FIX: Use user-specific key
    int saleType = int.tryParse(selectedSaleTypeStr ?? '0') ?? 0;
    print("🟡 Sale Type (from prefs): $selectedSaleTypeStr ➜ $saleType");

    // 🟡 Get selectedPackageType (using user-specific key for consistency)
    int selectedPackageType =
        int.tryParse(prefs.getString('selectedPackageType_$userId') ?? '0') ?? 0; // ✅ FIX: Use user-specific key

    // 🟡 Get depoCode (using user-specific key for consistency)
    String? depoCodeStr = prefs.getString('purchaseFrom_$userId'); // ✅ FIX: Use user-specific key
    int? depoCode = (depoCodeStr != null && depoCodeStr.isNotEmpty)
        ? int.tryParse(depoCodeStr)
        : null;
    print("🟡 Depo Code (from prefs): $depoCodeStr ➜ $depoCode");

    // ✅ Get offerCode map (productid → offerCode)
    String? offerProductMapString = prefs.getString('selectedOfferProductMap');
    Map<int, int> offerProductMap = {};
    if (offerProductMapString != null) {
      try {
        Map<String, dynamic> rawMap = jsonDecode(offerProductMapString);
        offerProductMap =
            rawMap.map((key, value) => MapEntry(int.parse(key), value as int));
        print("🛒 Loaded offer product map: $offerProductMap");
      } catch (e) {
        print("❌ Error parsing offerProductMap: $e");
      }
    }

    // Reset totals before recalculating
    cartTotalQty = 0;
    cartTotalProductAmount = 0.0; // Assuming this means total MRP
    cartTotalDPAmount = 0.0;
    cartTotalPVAmount = 0.0; // This will now be SUMMED from item.totalPv
    cartTotalBVAmount = 0.0; // This will now be SUMMED from item.totalBv
    cartTotalFBV = 0.0;
    cartTotalRBV = 0.0;

    for (var item in cartModel) {
      double quantity = (item.qty as num?)?.toDouble() ?? 0.0; // Safe cast
      double countMRP = (item.mrp as num?)?.toDouble() ?? 0.0; // Safe cast
      double countDP = (item.dp as num?)?.toDouble() ?? 0.0; // Safe cast
      double pvPerUnit = (item.pv as num?)?.toDouble() ?? 0.0; // Unit PV
      double bvPerUnit = (item.bv as num?)?.toDouble() ?? 0.0; // Unit BV

      cartTotalQty += quantity.toInt(); // Sum as int for quantity total
      cartTotalProductAmount += (countMRP * quantity); // Total MRP
      cartTotalDPAmount += (countDP * quantity); // Total DP

      // ✅ SUMMING from item.totalPv and item.totalBv (provided by getCartItems)
      cartTotalPVAmount += item.totalPv ?? 0.0;
      cartTotalBVAmount += item.totalBv ?? 0.0;

      // These are for full PV/BV regardless of sale type for FBV/RBV specific totals
      cartTotalFBV += (pvPerUnit * quantity);
      cartTotalRBV += (bvPerUnit * quantity);

      // ✅ Update item properties that are not part of initial backend response (if needed)
      item.depoCode = depoCode;
      item.offerCode = offerProductMap[item.productid] ?? 0;
      item.amount = countDP * quantity;
      item.itemRate = countDP;
      item.packageId = selectedPackageType;
      item.saleType = saleType;
      // item.totalPv and item.totalBv should already be set by getCartItems() based on backend response.
      // If you need to re-calculate them here based on `saleType`, this means your backend
      // is NOT providing the correct `totalPV`/`totalBV` in `getCartItems()`.
      // Example: if backend only gives unit PV/BV, you'd calculate:
      // item.totalPv = (saleType == 1 ? pvPerUnit : 0) * quantity;
      // item.totalBv = (saleType == 2 ? bvPerUnit : 0) * quantity;
    }

    // ✅ Call getShippingCharge with the total amount for shipping calculation
    await getShippingCharge(cartTotalDPAmount); // Usually shipping based on DP total

    double totalOfferAmount = prefs.getDouble('totalOfferAmount') ?? 0.0;

    if (totalOfferAmount > 0) {
      cartTotalAmount = cartTotalDPAmount + cartTotalShipCharge + totalOfferAmount;
      print("✅ Offer applied: ₹$totalOfferAmount");
    } else {
      cartTotalAmount = cartTotalDPAmount + cartTotalShipCharge;
      print("🧾 No offer applied.");
    }

    print(
        "🧮 Calculated Totals: Qty=${cartTotalQty}, MRP ₹${cartTotalProductAmount.toStringAsFixed(2)}, DP ₹${cartTotalDPAmount.toStringAsFixed(2)}, PV ₹${cartTotalPVAmount.toStringAsFixed(2)}, BV ₹${cartTotalBVAmount.toStringAsFixed(2)}");
    print(
        "🧮 Final Cart Amount = DP ₹${cartTotalDPAmount.toStringAsFixed(2)} + Shipping ₹${cartTotalShipCharge.toStringAsFixed(2)} + Offer ₹${totalOfferAmount.toStringAsFixed(2)} = ₹${cartTotalAmount.toStringAsFixed(2)}");

    notifyListeners();
  }

  Set<double> _selectedProductIds = {};

  Set<double> get selectedProductIds => _selectedProductIds;

  void setSelectedProductIds(Set<double> ids) {
    _selectedProductIds = ids;
    notifyListeners();
  }
  List<OfferProductModelQuickBuy> _selectedOffers = [];

  List<OfferProductModelQuickBuy> get selectedOffers => _selectedOffers;

  void setSelectedOfferProducts(List<OfferProductModelQuickBuy> offers) {
    _selectedOffers = offers;
    notifyListeners();
  }

  void selectOffer(OfferProductModelQuickBuy offer) {
    selectedOffers.add(offer);
    notifyListeners();
  }

  // Remove Offer from selectedOffers
  void unselectOffer(OfferProductModelQuickBuy offer) {
    selectedOffers.removeWhere((item) => item.productid == offer.productid);
    notifyListeners();
  }

  // Future<ApiResponse> placeOrderQuickBuy(BuildContext context) async {
  //   loading = true;
  //   notifyListeners();
  //
  //   var userId = await cache.getUserId();
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   // ✅ Default to 10001 if purchaseFrom is null or empty, but once it's set, it should pass the stored value
  //   String? depoCodeStr = prefs.getString('purchaseFrom');
  //   int depoCode = (depoCodeStr != null && depoCodeStr.isNotEmpty)
  //       ? int.tryParse(depoCodeStr) ?? 10001  // If value is stored, use it, else default to 10001
  //       : 10001;  // Default to 10001 if not set or if the value is invalid
  //
  //   // Make sure depo_code will never be null
  //   depoCode = depoCode ?? 10001;
  //
  //   String? selectedSaleType = prefs.getString('saleTypeId');
  //   int selectedPackageType =
  //       int.tryParse(prefs.getString('selectedPackageType') ?? '0') ?? 0;
  //   int saleType = (selectedSaleType == 'JOINING') ? 1 : 2;
  //
  //   double baseAmount = cartTotalDPAmount;
  //   double freightCharges = cartTotalShipCharge;
  //   double totalOfferAmount = prefs.getDouble('totalOfferAmount') ?? 0.0;
  //
  //   double totalAmount = baseAmount + totalOfferAmount;
  //   double orderValue = totalAmount + freightCharges;
  //
  //   double roundedOrderValue = orderValue.roundToDouble();
  //   double roundOffValue =
  //   double.parse((roundedOrderValue - orderValue).toStringAsFixed(2));
  //
  //   double finalTotalBV = 0.0;
  //   double finalTotalPV = 0.0;
  //   for (var item in cartModel) {
  //     finalTotalBV += (item.totalBv ?? 0.0);
  //     finalTotalPV += (item.totalPv ?? 0.0);
  //   }
  //
  //   Map<String, dynamic> requestBody = {
  //     "depo_code": depoCode,  // This will always have a valid value (10001 if null or empty)
  //     "user_type": "IBO",
  //     "distno": userId,
  //     "sale_type": selectedSaleType,
  //     "purchase_method": 2,
  //     "total_amount": totalAmount,
  //     "freight_charges": freightCharges,
  //     "other_charges": 0,
  //     "round_off": roundOffValue,
  //     "order_value": roundedOrderValue,
  //     "total_PV": finalTotalPV,
  //     "total_BV": finalTotalBV,
  //     "package_id": selectedPackageType,
  //     "username": context.read<LoginProvider>().userModel?.name ?? "User",
  //     "ref_no": "",
  //     "shipdetails": {
  //       "order_name": currentSelectedAddress?.name ?? "",
  //       "mobile_no": currentSelectedAddress?.mobile ?? "",
  //       "email_id": currentSelectedAddress?.email ?? "",
  //       "order_address": currentSelectedAddress?.address ?? "",
  //       "city": currentSelectedAddress?.city ?? "",
  //       "pincode": currentSelectedAddress?.pincode ?? "",
  //       "state_code": currentSelectedAddress?.stateCode ?? "",
  //       "dist_code": currentSelectedAddress?.distCode ?? "",
  //     },
  //     "ItemList": cartModel,
  //     "ItemList_offer": selectedOffers.map((offer) => {
  //       "productid": (offer.productid is double)
  //           ? offer.productid.toInt()
  //           : offer.productid,
  //       "product_name": offer.productName,
  //       "hsn_code": offer.hsnCode,
  //       "mrp": offer.mrp,
  //       "DP": offer.dp,
  //       "taxrate": offer.taxRate,
  //       "PV": offer.pv,
  //       "totalPV": offer.totalPv,
  //       "BV": offer.bv,
  //       "totalBV": offer.totalBv,
  //       "qty": offer.itemQty,
  //       "item_rate": offer.itemRate,
  //       "amount": offer.amount,
  //       "package_id": (offer.packageId is double)
  //           ? offer.packageId.toInt()
  //           : offer.packageId,
  //       "is_free": offer.isFree,
  //       "offer_code": offer.offerCode,
  //       "distno": double.tryParse(userId ?? "0") ?? 0.0,
  //     }).toList(),
  //   };
  //
  //   print("🔹 Placing Order Request: ${jsonEncode(requestBody)}");
  //   try {
  //     final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
  //     print("🟠 Final Add to Cart Request:\n$pretty");
  //   } catch (e) {
  //     print("🔴 Error printing request body: $e");
  //   }
  //
  //   final response = await _apiClient.postRequestAPI(
  //     path: ApiUrls.placeOrder,
  //     data: requestBody,
  //   );
  //
  //   print("🔹 Order API Response");
  //   print("➡️ Status Code: ${response.statusCode}");
  //   print("➡️ Response Body: ${response.data}");
  //
  //   await clearOfferAmountFromPrefs();
  //   await clearQuickBuySelectionsFromPrefs();
  //
  //   loading = false;
  //   notifyListeners();
  //   return response;
  // }
///
  double _onlineOtherCharge = 0.0;

  void setOnlineCharge(double value) {
    _onlineOtherCharge = value;
    notifyListeners();
  }

  double get onlineOtherCharge => _onlineOtherCharge;

  double cartTotalPVAmount = 0.0;
  double cartTotalBVAmount = 0.0;

  Future<ApiResponse> placeOrderQuickBuyOnline(BuildContext context, {bool isOnlinePayment = false}) async {
    loading = true;
    notifyListeners();

    try {
      var userId = await cache.getUserId();
      final prefs = await SharedPreferences.getInstance();

      String? depoCodeStr = prefs.getString('purchaseFrom_$userId');
      int depoCode = (depoCodeStr != null && depoCodeStr.isNotEmpty)
          ? int.tryParse(depoCodeStr) ?? 10001
          : 10001;

      int selectedSaleType = int.tryParse(prefs.getString('saleTypeIdQuickBuy_$userId') ?? '2') ?? 2;
      int selectedPackageType = int.tryParse(prefs.getString('selectedPackageType_$userId') ?? '0') ?? 0;

      double finalTotalBV = cartTotalBVAmount;
      double finalTotalPV = cartTotalPVAmount;
      double baseAmount = cartTotalDPAmount;
      double freightCharges = cartTotalShipCharge;
      double totalOfferAmount = prefs.getDouble('totalOfferAmount') ?? 0.0;

      double otherCharges = 0.0;
      if (isOnlinePayment) {
        otherCharges = double.parse((baseAmount * 0.0245).toStringAsFixed(2));
      }

      double totalAmount = baseAmount + otherCharges + totalOfferAmount;
      double orderValue = totalAmount + freightCharges;

      double roundedOrderValue = orderValue.roundToDouble();
      double roundOffValue = double.parse((roundedOrderValue - orderValue).toStringAsFixed(2));

      Map<String, dynamic> requestBody = {
        "depo_code": depoCode,
        "user_type": "IBO",
        "distno": userId,
        "sale_type": selectedSaleType,
        "purchase_method": 3,
        "total_amount": totalAmount,
        "freight_charges": freightCharges,
        "other_charges": otherCharges,
        "round_off": roundOffValue,
        "order_value": roundedOrderValue,
        "total_PV": finalTotalPV,
        "total_BV": finalTotalBV,
        "package_id": selectedPackageType,
        "username": context.read<LoginProvider>().userModel?.name ?? "User",
        "ref_no": "",
        "shipdetails": {
          "order_name": currentSelectedAddress?.name ?? "",
          "mobile_no": currentSelectedAddress?.mobile ?? "",
          "email_id": currentSelectedAddress?.email ?? "",
          "order_address": currentSelectedAddress?.address ?? "",
          "city": currentSelectedAddress?.city ?? "",
          "pincode": currentSelectedAddress?.pincode ?? "",
          "state_code": currentSelectedAddress?.stateCode ?? "",
          "dist_code": currentSelectedAddress?.distCode ?? "",
        },
        "ItemList": cartModel.map((item) => item.toJson()).toList(),
        "ItemList_offer": selectedOffers.map((offer) => {
          "productid": (offer.productid is double) ? offer.productid.toInt() : offer.productid,
          "product_name": offer.productName,
          "hsn_code": offer.hsnCode,
          "mrp": offer.mrp,
          "DP": offer.dp,
          "taxrate": offer.taxRate,
          "PV": offer.pv,
          "totalPV": offer.totalPv,
          "BV": offer.bv,
          "totalBV": offer.totalBv,
          "qty": offer.itemQty,
          "item_rate": offer.itemRate,
          "amount": offer.amount,
          "package_id": (offer.packageId is double) ? offer.packageId.toInt() : offer.packageId,
          "is_free": offer.isFree,
          "offer_code": offer.offerCode,
          "distno": int.tryParse(userId?.split('.').first ?? "0") ?? 0,
        }).toList(),
      };

      // ✅ Request Body pretty print
      final prettyRequest = const JsonEncoder.withIndent('  ').convert(requestBody);
      print("🟠 Final Order Request Body:\n$prettyRequest");

      // ✅ Sirf ItemList_offer ka alag print
      if (requestBody["ItemList_offer"] != null && requestBody["ItemList_offer"] is List) {
        final prettyOffers = const JsonEncoder.withIndent('  ').convert(requestBody["ItemList_offer"]);
        print("🎁 Selected Offer Products (ItemList_offer):\n$prettyOffers");
      } else {
        print("🎁 No offer products selected.");
      }

      // 🔹 API Call
      final response = await _apiClient.postRequestAPI(
        path: ApiUrls.placeOrder,
        data: requestBody,
      );

      // ✅ Response pretty print
      print("🔹 Order API Response");
      print("➡ Status Code: ${response.statusCode}");
      try {
        final prettyResponse = const JsonEncoder.withIndent('  ').convert(response.data);
        print("🟢 API Response JSON:\n$prettyResponse");
      } catch (err) {
        print("⚠ JSON pretty print failed, raw response:");
        print(response.data);
      }

      if (response.statusCode == 200) {
        await clearOfferAmountFromPrefs();
        await clearQuickBuySelectionsFromPrefs();
        selectedOffers.clear();
        cartModel.clear();
        print("✅ Order placed successfully. Cart and selections cleared.");
      } else {
        print("🔴 Order API call failed. Not clearing data.");
      }

      return response;
    } catch (e, stacktrace) {
      print("🔴 Exception in placeOrderQuickBuy: $e");
      print(stacktrace);
      rethrow;
    } finally {
      loading = false;
      notifyListeners();
    }
  }



  ///
  Future<ApiResponse> placeOrderQuickBuy(BuildContext context, {bool isOnlinePayment = false}) async {
    loading = true;
    notifyListeners();

    try {
      var userId = await cache.getUserId();
      final prefs = await SharedPreferences.getInstance();

      String? depoCodeStr = prefs.getString('purchaseFrom_$userId');
      int depoCode = (depoCodeStr != null && depoCodeStr.isNotEmpty)
          ? int.tryParse(depoCodeStr) ?? 10001
          : 10001;

      int selectedSaleType = int.tryParse(prefs.getString('saleTypeIdQuickBuy_$userId') ?? '2') ?? 2;
      int selectedPackageType = int.tryParse(prefs.getString('selectedPackageType_$userId') ?? '0') ?? 0;

      double finalTotalBV = cartTotalBVAmount;
      double finalTotalPV = cartTotalPVAmount;
      double baseAmount = cartTotalDPAmount;
      double freightCharges = cartTotalShipCharge;
      double totalOfferAmount = prefs.getDouble('totalOfferAmount') ?? 0.0;

      double otherCharges = 0.0;
      if (isOnlinePayment) {
        otherCharges = double.parse((baseAmount * 0.0245).toStringAsFixed(2));
      }

      double totalAmount = baseAmount + otherCharges + totalOfferAmount;
      double orderValue = totalAmount + freightCharges;

      double roundedOrderValue = orderValue.roundToDouble();
      double roundOffValue = double.parse((roundedOrderValue - orderValue).toStringAsFixed(2));

      Map<String, dynamic> requestBody = {
        "depo_code": depoCode,
        "user_type": "IBO",
        "distno": userId,
        "sale_type": selectedSaleType,
        "purchase_method": 2,
        "total_amount": totalAmount,
        "freight_charges": freightCharges,
        "other_charges": otherCharges,
        "round_off": roundOffValue,
        "order_value": roundedOrderValue,
        "total_PV": finalTotalPV,
        "total_BV": finalTotalBV,
        "package_id": selectedPackageType,
        "username": context.read<LoginProvider>().userModel?.name ?? "User",
        "ref_no": "",
        "shipdetails": {
          "order_name": currentSelectedAddress?.name ?? "",
          "mobile_no": currentSelectedAddress?.mobile ?? "",
          "email_id": currentSelectedAddress?.email ?? "",
          "order_address": currentSelectedAddress?.address ?? "",
          "city": currentSelectedAddress?.city ?? "",
          "pincode": currentSelectedAddress?.pincode ?? "",
          "state_code": currentSelectedAddress?.stateCode ?? "",
          "dist_code": currentSelectedAddress?.distCode ?? "",
        },
        "ItemList": cartModel.map((item) => item.toJson()).toList(),
        "ItemList_offer": selectedOffers.map((offer) => {
          "productid": (offer.productid is double) ? offer.productid.toInt() : offer.productid,
          "product_name": offer.productName,
          "hsn_code": offer.hsnCode,
          "mrp": offer.mrp,
          "DP": offer.dp,
          "taxrate": offer.taxRate,
          "PV": offer.pv,
          "totalPV": offer.totalPv,
          "BV": offer.bv,
          "totalBV": offer.totalBv,
          "qty": offer.itemQty,
          "item_rate": offer.itemRate,
          "amount": offer.amount,
          "package_id": (offer.packageId is double) ? offer.packageId.toInt() : offer.packageId,
          "is_free": offer.isFree,
          "offer_code": offer.offerCode,
          "distno": int.tryParse(userId?.split('.').first ?? "0") ?? 0,
        }).toList(),
      };

      // ✅ Request Body pretty print
      final prettyRequest = const JsonEncoder.withIndent('  ').convert(requestBody);
      print("🟠 Final Order Request Body:\n$prettyRequest");

      // ✅ Sirf ItemList_offer ka alag print
      if (requestBody["ItemList_offer"] != null && requestBody["ItemList_offer"] is List) {
        final prettyOffers = const JsonEncoder.withIndent('  ').convert(requestBody["ItemList_offer"]);
        print("🎁 Selected Offer Products (ItemList_offer):\n$prettyOffers");
      } else {
        print("🎁 No offer products selected.");
      }

      // 🔹 API Call
      final response = await _apiClient.postRequestAPI(
        path: ApiUrls.placeOrder,
        data: requestBody,
      );

      // ✅ Response pretty print
      print("🔹 Order API Response");
      print("➡ Status Code: ${response.statusCode}");
      try {
        final prettyResponse = const JsonEncoder.withIndent('  ').convert(response.data);
        print("🟢 API Response JSON:\n$prettyResponse");
      } catch (err) {
        print("⚠ JSON pretty print failed, raw response:");
        print(response.data);
      }

      if (response.statusCode == 200) {
        await clearOfferAmountFromPrefs();
        await clearQuickBuySelectionsFromPrefs();
        selectedOffers.clear();
        cartModel.clear();
        print("✅ Order placed successfully. Cart and selections cleared.");
      } else {
        print("🔴 Order API call failed. Not clearing data.");
      }

      return response;
    } catch (e, stacktrace) {
      print("🔴 Exception in placeOrderQuickBuy: $e");
      print(stacktrace);
      rethrow;
    } finally {
      loading = false;
      notifyListeners();
    }
  }


  Future<ApiResponse> updateCartItemPackageQuickBuyQty(
      BuildContext context, {
        // These parameters are correctly passed when the function is called.
        // We should use these instead of re-reading from SharedPreferences
        // for the immediate update action.
        required String selectedPackageType,
        required int selectedPackageQty,
      }) async {
    // Assuming 'loading' and 'notifyListeners' are part of a ChangeNotifier/Provider
    // that this method belongs to.
    // Set loading state
    // loading = true;
    // notifyListeners();

    var userId = await cache.getUserId(); // Get user ID for consistent key usage
    final prefs = await SharedPreferences.getInstance();

    // FIX 1: Retrieve saleType using the consistent user-specific key
    // This value will be used in the API call, ensuring it's the one previously saved.
    int saleType = int.tryParse(prefs.getString('saleTypeIdQuickBuy_$userId') ?? '2') ?? 2;
    print('🔄 Using saleType from prefs for API call: $saleType (key: saleTypeIdQuickBuy_$userId)');


    String? depoCodeStr = prefs.getString('purchaseFrom');
    int? depoCode = (depoCodeStr != null && depoCodeStr.isNotEmpty)
        ? int.tryParse(depoCodeStr)
        : null;

    // FIX 2: Use the parameters passed into the function directly.
    // DO NOT re-read these from SharedPreferences here, as the intent is to
    // update the cart with the *currently selected* package type and quantity.
    int parsedPackageType = int.tryParse(selectedPackageType) ?? 0;
    // selectedPackageQty is already an int.

    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.addCartItems,
      data: {
        "depo_code": depoCode,
        "distno": userId,
        "package_id": parsedPackageType, // Use the parsed parameter
        "package_qty": selectedPackageQty, // Use the parameter
        "sale_type": saleType,
        "tag": "add", // Or "update" if API supports distinction for package quantity changes
        "order_type": "single",
        "item": null, // As per your original code, 'item' is null for package updates
      },
    );

    print("📦 RESPONSE => ${response.data}");

    // Safely extract message similar to the first function
    String message;
    final data = response.data;
    if (data is Map<String, dynamic>) {
      message = data['Message']?.toString() ?? 'Something went wrong';
    } else if (data is List && data.isNotEmpty && data[0] is Map<String, dynamic>) {
      message = (data[0]['Message']?.toString() ?? 'Something went wrong');
    } else {
      message = data.toString();
    }

    Color bgColor = Colors.red;
    if (response.statusCode == 200) {
      bgColor = Colors.green;
      // Assuming calculateCartTotalAmount is a method of the same class (ChangeNotifier)
      // await calculateCartTotalAmount(); // Re-enable if this method exists and is needed here
    } else if (response.statusCode == 401) {
      // Optional: override message if needed
      message = data is Map<String, dynamic>
          ? (data['Message']?.toString() ?? message)
          : message;
    }

    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: bgColor,
      textColor: Colors.white,
      fontSize: 16.0,
    );

    // Set loading state back to false
    // loading = false;
    // notifyListeners(); // Make sure this is called from a ChangeNotifier
    return response;
  }
  Future<ApiResponse> updateCartItemPackageGroupOrderQty(
      BuildContext context, {
        required String selectedPackageType,
        required int selectedPackageQty,
      }) async {
    loading = true;
    notifyListeners();

    // 🔐 Get saleTypeId and teamDistno from prefs
    final prefs = await SharedPreferences.getInstance();
    String selectedSaleType = prefs.getString('saleTypeId') ?? '2';

    String? currentDistnoStr = prefs.getString('currentTeamDistno');
    int teamDistno = int.tryParse(currentDistnoStr ?? '') ?? 0;
    if (teamDistno == 0) {
      Fluttertoast.showToast(
        msg: "Team ID is missing",
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      loading = false;
      notifyListeners();
      return ApiResponse(statusCode: 400, message: "Team ID is missing", data: null);
    }

    // ► Convert selectedPackageType (String) to int
    int packageTypeInt = int.tryParse(selectedPackageType) ?? 0;

    // 🧾 Prepare request data
    final requestData = {
      "depo_code": 10001,
      "distno": teamDistno,
      "package_id": packageTypeInt,
      "package_qty": selectedPackageQty,
      "sale_type": selectedSaleType,
      "tag": "add",
      "order_type": "GRP",
      "item": null,
    };

    print("📤 Sending Cart Update Request: ${jsonEncode(requestData)}");

    // 🚀 Send API request
    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.addCartItems,
      data: requestData,
    );

    print("📦 Cart Update Response: ${jsonEncode(response.data)}");

    // 🧾 Extract message safely
    String message;
    final data = response.data;
    if (data is Map<String, dynamic>) {
      message = data['Message']?.toString() ?? 'Something went wrong';
    } else if (data is List && data.isNotEmpty && data[0] is Map<String, dynamic>) {
      message = (data[0]['Message']?.toString() ?? 'Something went wrong');
    } else {
      message = data.toString();
    }

    Color bgColor = Colors.red;
    if (response.statusCode == 200) {
      bgColor = Colors.green;
      await calculateCartTotalAmountGroupOrder();
    } else if (response.statusCode == 401) {
      if (data is Map<String, dynamic>) {
        message = data['Message']?.toString() ?? message;
      }
    }

    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: bgColor,
      textColor: Colors.white,
      fontSize: 16.0,
    );

    loading = false;
    notifyListeners();
    return response;
  }

  Future<List<Map<String, dynamic>>> getCartItemListWithDistno() async {
    final prefs = await SharedPreferences.getInstance();

    // Get distno from SharedPreferences
    String? teamDistno = prefs.getString('savedDistno');
    print("🛒 Retrieved distno: $teamDistno");

    return cartModel.asMap().entries.map((entry) {
      final index = entry.key + 1;
      final item = entry.value;

      final itemMap = item.toJson(); // Convert CartModel to JSON

      // Add srno and distno to the itemMap
      itemMap['srno'] = index;
      itemMap['distno'] = teamDistno;

      return itemMap;
    }).toList();
  }
  Future<void> calculateCartTotalAmountGroupOrder() async   {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? selectedSaleTypeStr = prefs.getString('saleTypeId');
    int saleType = int.tryParse(selectedSaleTypeStr ?? '0') ?? 0;
    print("🟡 Sale Type (from prefs): $selectedSaleTypeStr ➜ $saleType");
    int selectedPackageType = int.tryParse(prefs.getString('selectedPackageType') ?? '0') ?? 0;

    // 🔁 Get offerCode map (productid → offerCode)
    String? offerProductMapString = prefs.getString('selectedOfferProductMap');
    Map<int, int> offerProductMap = {};
    if (offerProductMapString != null) {
      try {
        Map<String, dynamic> rawMap = jsonDecode(offerProductMapString);
        offerProductMap =
            rawMap.map((key, value) => MapEntry(int.parse(key), value as int));
        print("🛒 Loaded offer product map: $offerProductMap");
      } catch (e) {
        print("❌ Error parsing offerProductMap: $e");
      }
    }

    // 🔁 Get saved team IDs and corresponding distnos
    List<String> savedTeamIds = prefs.getStringList('savedTeamIds') ?? [];
    List<String> savedDistnos = prefs.getStringList('savedTeamDistnos') ?? [];

    print("👥 Saved team IDs: $savedTeamIds");
    print("📦 Saved distnos: $savedDistnos");

    if (savedTeamIds.isEmpty || savedDistnos.isEmpty) {
      print("⚠️ No team IDs or distnos found.");
    }

    // 🔁 Create a map from teamid → distno
    Map<String, String> teamToDistnoMap = {};
    for (int i = 0; i < savedTeamIds.length; i++) {
      if (i < savedDistnos.length) {
        teamToDistnoMap[savedTeamIds[i]] = savedDistnos[i];
      }
    }

    // 🔁 Assign distno to cart items based on teamid
    for (var item in cartModel) {
      String teamIdStr = item.teamid.toString();
      item.distno = teamToDistnoMap[teamIdStr] ?? item.teamid.toString(); // fallback to teamid
      print("📌 TeamID ${item.teamid} assigned Distno: ${item.distno}");
    }

    // 🔁 Continue with cart amount calculation
    var qty = 0.0, mrpAmount = 0.0, dpAmount = 0.0;
    double totalPV = 0.0, totalBV = 0.0;
    double fbvTotal = 0.0, rbvTotal = 0.0;

    for (var item in cartModel) {
      double quantity = item.qty.toDouble();
      double countMRP = item.mrp.toDouble();
      double countDP = item.dp.toDouble();
      double pv1 = item.pv.toDouble();
      double bv1 = item.bv.toDouble();

      qty += quantity;
      mrpAmount += (countMRP * quantity);
      dpAmount += (countDP * quantity);

      double finalPV = saleType == 1 ? pv1 : 0;
      double finalBV = saleType == 2 ? bv1 : 0;

      totalPV += (finalPV * quantity);
      totalBV += (finalBV * quantity);
      fbvTotal += (pv1 * quantity); // Always accumulate full PV
      rbvTotal += (bv1 * quantity); // Always accumulate full BV

      item.depoCode = 10001;
      item.offerCode = offerProductMap[item.productid] ?? 0;
      item.amount = countDP * quantity;
      item.totalPv = finalPV * quantity;
      item.totalBv = finalBV * quantity;
      item.pv = pv1; // ✅ Always store full PV
      item.bv = bv1; // ✅ Always store full BV
      item.itemRate = countDP;
      item.packageId = selectedPackageType;
      item.saleType = saleType;
    }

    cartTotalQty = qty;
    cartTotalProductAmount = mrpAmount;
    cartTotalDPAmount = dpAmount;
    cartTotalFBV = fbvTotal;
    cartTotalRBV = rbvTotal;

    await getShippingCharge(cartTotalProductAmount);

    double totalOfferAmount = prefs.getDouble('totalOfferAmount') ?? 0.0;
    if (totalOfferAmount > 0) {
      cartTotalAmount = cartTotalDPAmount + cartTotalShipCharge + totalOfferAmount;
      print("✅ Offer applied: ₹$totalOfferAmount");
    } else {
      cartTotalAmount = cartTotalDPAmount + cartTotalShipCharge;
      print("🧾 No offer applied.");
    }

    print(
        "🧮 Final Amount = DP ₹$cartTotalDPAmount + Shipping ₹$cartTotalShipCharge + Offer ₹$totalOfferAmount = ₹$cartTotalAmount");

    notifyListeners();
  }

  List<OfferProductModelQuickBuy> _selectedOfferProductsGroupOrder = [];

  void setSelectedOfferProductsGroupOrder(List<OfferProductModelQuickBuy> products) {
    _selectedOfferProductsGroupOrder = products;
  }

  List<OfferProductModelQuickBuy> get selectedOfferProductsGroupOrder =>
      _selectedOfferProductsGroupOrder;




  // Future<ApiResponse> placeOrderGroupOrder(BuildContext context) async {
  //   loading = true;
  //   notifyListeners();
  //
  //   var userId = await cache.getUserId();
  //   final prefs = await SharedPreferences.getInstance();
  //   // int selectedPackageType = int.tryParse(prefs.getString('selectedPackageType') ?? '0') ?? 0;
  //   String? selectedSaleType = prefs.getString('saleTypeId');
  //   int selectedPackageType =
  //       int.tryParse(prefs.getString('selectedPackageType') ?? '0') ?? 0;
  //   int saleType = (selectedSaleType == 'JOINING') ? 1 : 2;
  //
  //   double baseAmount = cartTotalDPAmount;
  //   double freightCharges = cartTotalShipCharge;
  //   double totalOfferAmount = prefs.getDouble('totalOfferAmount') ?? 0.0;
  //
  //   double totalAmount = baseAmount + totalOfferAmount;
  //   double orderValue = totalAmount + freightCharges;
  //
  //   double roundedOrderValue = orderValue.roundToDouble();
  //   double roundOffValue =
  //   double.parse((roundedOrderValue - orderValue).toStringAsFixed(2));
  //
  //   double finalTotalBV = 0.0;
  //   double finalTotalPV = 0.0;
  //   for (var item in cartModel) {
  //     finalTotalBV += (item.totalBv ?? 0.0);
  //     finalTotalPV += (item.totalPv ?? 0.0);
  //   }
  //   Map<String, dynamic> requestBody = {
  //     "depo_code": 10001,
  //     "user_type": "IBO",
  //     "distno": userId,
  //     "sale_type":  selectedSaleType, // This will always be 2 if invalid
  //     "purchase_method": 2,
  //     "total_amount": totalAmount,
  //     "freight_charges": freightCharges,
  //     "other_charges": 0,
  //     "round_off": roundOffValue,
  //     "order_value": roundedOrderValue,
  //     "total_PV": finalTotalPV,
  //     "total_BV": finalTotalBV,
  //     "package_id": selectedPackageType,
  //     "username": context.read<LoginProvider>().userModel?.name ?? "User",
  //     "ref_no": "",
  //     "shipdetails": {
  //       "order_name": currentSelectedAddress?.name ?? "",
  //       "mobile_no": currentSelectedAddress?.mobile ?? "",
  //       "email_id": currentSelectedAddress?.email ?? "",
  //       "order_address": currentSelectedAddress?.address ?? "",
  //       "city": currentSelectedAddress?.city ?? "",
  //       "pincode": currentSelectedAddress?.pincode ?? "",
  //       "state_code": currentSelectedAddress?.stateCode ?? "",
  //       "dist_code": currentSelectedAddress?.distCode ?? "",
  //     },
  //     "ItemList": cartModel.map((item) => item.toJson()).toList(),
  //     "ItemList_offer": selectedOfferProductsGroupOrder.map((offer) => {
  //       "productid": (offer.productid is double) ? offer.productid.toInt() : offer.productid,
  //       "product_name": offer.productName,
  //       "hsn_code": offer.hsnCode,
  //       "mrp": offer.mrp,
  //       "DP": offer.dp,
  //       "taxrate": offer.taxRate,
  //       "PV": offer.pv,
  //       "totalPV": offer.totalPv,
  //       "BV": offer.bv,
  //       "totalBV": offer.totalBv,
  //       "qty": offer.itemQty,
  //       "item_rate": offer.itemRate,
  //       "amount": offer.amount,
  //       "package_id": (offer.packageId is double) ? offer.packageId.toInt() : offer.packageId,
  //       "is_free": offer.isFree,
  //       "offer_code": offer.offerCode,
  //       "distno": double.tryParse(userId ?? "0") ?? 0.0,
  //     }).toList(),
  //   };
  //
  //   try {
  //     final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
  //     print("🟠 Final Group Order Request:\n$pretty");
  //   } catch (e) {
  //     print("🔴 Error printing request body: $e");
  //   }
  //
  //   final response = await _apiClient.postRequestAPI(
  //     path: ApiUrls.placeOrder, // ✅ or ApiUrls.placeGroupOrder based on your route
  //     data: requestBody,
  //   );
  //
  //   print("🔹 Order API Response");
  //   print("➡ Status Code: ${response.statusCode}");
  //   print("➡ Response Body: ${response.data}");
  //   if (response.statusCode == 200) {
  //     await clearOfferAmountFromPrefs();
  //     await clearSavedDistnosFromPrefs();
  //     selectedOfferProductsGroupOrder.clear();  // ✅ VERY IMPORTANT: Clear offers after successful order
  //
  //     await prefs.remove('savedTeamIds');
  //     await prefs.remove('savedTeamNames');
  //     await prefs.remove('savedTeamDistnos');
  //     print("✅ Order success. Cleared saved team data.");
  //   } else {
  //     print("🔴 Order API call failed. Not clearing offers.");
  //   }
  //
  //
  //
  //   loading = false;
  //   notifyListeners();
  //   return response;
  // }
  Future<ApiResponse> placeOrderGroupOrder(BuildContext context, {bool isOnlinePayment = false}) async {
    loading = true;
    notifyListeners();

    try {
      final userId = await cache.getUserId();
      final prefs = await SharedPreferences.getInstance();

      String? selectedSaleTypeStr = prefs.getString('saleTypeId');
      int selectedPackageType = int.tryParse(prefs.getString('selectedPackageType') ?? '0') ?? 0;
      int saleType = (selectedSaleTypeStr == 'JOINING') ? 1 : 2;

      double finalTotalBV = 0.0;
      double finalTotalPV = 0.0;
      for (var item in cartModel) {
        finalTotalBV += item.totalBv ?? 0.0;
        finalTotalPV += item.totalPv ?? 0.0;
      }

      double baseAmount = cartTotalDPAmount;
      double freightCharges = cartTotalShipCharge;
      double totalOfferAmount = prefs.getDouble('totalOfferAmount') ?? 0.0;

      // ✅ Calculate 2.45% charge if online payment is selected
      double otherCharges = 0.0;
      if (isOnlinePayment) {
        otherCharges = double.parse((baseAmount * 0.0245).toStringAsFixed(2));
      }

      // ✅ Calculate total and order value
      double totalAmount = baseAmount + totalOfferAmount + otherCharges;
      double orderValue = totalAmount + freightCharges;

      double roundedOrderValue = orderValue.roundToDouble();
      double roundOffValue = double.parse((roundedOrderValue - orderValue).toStringAsFixed(2));

      // ✅ Final request payload
      Map<String, dynamic> requestBody = {
        "depo_code": 10001,
        "user_type": "IBO",
        "distno": userId,
        "sale_type": saleType,
        "purchase_method": 2,
        "total_amount": totalAmount,
        "freight_charges": freightCharges,
        "other_charges": otherCharges,
        "round_off": roundOffValue,
        "order_value": roundedOrderValue,
        "total_PV": finalTotalPV,
        "total_BV": finalTotalBV,
        "package_id": selectedPackageType,
        "username": context.read<LoginProvider>().userModel?.name ?? "User",
        "ref_no": "",
        "shipdetails": {
          "order_name": currentSelectedAddress?.name ?? "",
          "mobile_no": currentSelectedAddress?.mobile ?? "",
          "email_id": currentSelectedAddress?.email ?? "",
          "order_address": currentSelectedAddress?.address ?? "",
          "city": currentSelectedAddress?.city ?? "",
          "pincode": currentSelectedAddress?.pincode ?? "",
          "state_code": currentSelectedAddress?.stateCode ?? "",
          "dist_code": currentSelectedAddress?.distCode ?? "",
        },
        "ItemList": cartModel.map((item) => item.toJson()).toList(),
        "ItemList_offer": selectedOfferProductsGroupOrder.map((offer) => {
          "productid": (offer.productid is double) ? offer.productid.toInt() : offer.productid,
          "product_name": offer.productName,
          "hsn_code": offer.hsnCode,
          "mrp": offer.mrp,
          "DP": offer.dp,
          "taxrate": offer.taxRate,
          "PV": offer.pv,
          "totalPV": offer.totalPv,
          "BV": offer.bv,
          "totalBV": offer.totalBv,
          "qty": offer.itemQty,
          "item_rate": offer.itemRate,
          "amount": offer.amount,
          "package_id": (offer.packageId is double) ? offer.packageId.toInt() : offer.packageId,
          "is_free": offer.isFree,
          "offer_code": offer.offerCode,
          "distno": int.tryParse(userId?.split('.')?.first ?? "0") ?? 0,
        }).toList(),
      };

      final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
      print("🟠 Final Group Order Request:\n$pretty");

      final response = await _apiClient.postRequestAPI(
        path: ApiUrls.placeOrder, // or use placeGroupOrder based on API
        data: requestBody,
      );

      print("🔹 Order API Response");
      print("➡ Status Code: ${response.statusCode}");
      print("➡ Response Body: ${response.data}");

      if (response.statusCode == 200) {
        await clearOfferAmountFromPrefs();
        await clearSavedDistnosFromPrefs();
        selectedOfferProductsGroupOrder.clear();

        await prefs.remove('savedTeamIds');
        await prefs.remove('savedTeamNames');
        await prefs.remove('savedTeamDistnos');
        print("✅ Order success. Cleared saved team data.");
      } else {
        print("🔴 Order API failed. Offers not cleared.");
      }

      return response;
    } catch (e, stacktrace) {
      print("🔴 Exception in placeOrderGroupOrder: $e");
      print(stacktrace);
      rethrow;
    } finally {
      loading = false;
      notifyListeners();
    }
  }



  Future<void> clearSavedDistnosFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('savedTeamDistnos'); // 🧹 Clears all saved distnos
  }

  Future<void> restoreCartFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    int qty = prefs.getInt('cartTotalQty') ?? 0;
    updateCartQty(qty); // notifyListeners included
  }

  Future<void> clearQuickBuySelectionsFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    var userId = await cache.getUserId();
    await prefs.remove('saleTypeIdQuickBuy_$userId');
    await prefs.remove('selectedPackageType_$userId');
    await prefs.remove('selectedPackageQty_$userId');
    await prefs.remove('purchaseFrom_$userId');
    await prefs.remove('purchaseFrom');
    await prefs.remove('saleTypeIdQuickBuy');
    await prefs.remove('saleTypeName');
    await prefs.remove('packageId');
    await prefs.remove('selectedPackageType');
    await prefs.remove('selectedPackageName');
    await prefs.remove('selectedFranchise');
    await prefs.remove('totalOfferAmount');
    await prefs.remove('selectedOfferProductMap');
    await prefs.remove('savedTeamIds');
    await prefs.remove('savedTeamDistnos');
  }
  Future<void> clearGroupOrderFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();



    await prefs.remove('packageId');
    await prefs.remove('selectedPackageType');
    await prefs.remove('selectedPackageName');
    await prefs.remove('selectedFranchise');
    await prefs.remove('totalOfferAmount');
    await prefs.remove('selectedOfferProductMap');
    await prefs.remove('savedTeamIds');
    await prefs.remove('savedTeamDistnos');
  }


  Future<void> clearOfferAmountFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('totalOfferAmount');
    print("🧹 Cleared totalOfferAmount from prefs after placing order.");
  }
  // Future<void> clearSavedDistno() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.remove('savedDistno');
  //   print("🧹 cleared savedDistno from SharedPreferences");
  // }

  int _saleType = 1; // Default Sale Type
  int get saleType => _saleType;

  void setSaleType(int newSaleType) {
    _saleType = newSaleType;
    notifyListeners();
  }

  Future<ApiResponse> getCategoryList() async {
    loading = true;
    notifyListeners();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getCategory,
    );
    if (response.statusCode == 200) {
      categoryModel = List.castFrom(response.data.map((e) {
        return CategoryModel.fromJson(e);
      }).toList());
      print(categoryModel);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> getOrderOfferSectionQuickBuy() async {
    loading = true;
    var userId = await cache.getUserId();
    final prefs = await SharedPreferences.getInstance();
    // String selectedSaleType = prefs.getString('saleTypeIdQuickBuy') ?? '2';
    int selectedSaleType = int.tryParse(prefs.getString('saleTypeIdQuickBuy_$userId') ?? '2') ?? 2;

    int saleType = (selectedSaleType == 'JOINING') ? 1 : 2;

    await calculateCartTotalAmount();
    notifyListeners();
    final response = await _apiClient
        .getRequestAPI(path: ApiUrls.orderOfferSectionQuickBuy, params: {
      "distno": "$userId",
      "saletype": saleType,
      "order_type": "SINGLE",
      "team_id": "0",
    });
    if (response.statusCode == 200) {
      offerProductModelQuickBuy = List.castFrom(response.data.map((e) {
        return OfferProductModelQuickBuy.fromJson(e);
      }).toList());
      print(offerProductModelQuickBuy);
    }
    loading = false;
    notifyListeners();
    return response;
  }
  Map<String, List<OfferProductModelQuickBuy>> allOfferProductModels = {};

  List<int> teamIds = [];
  Map<int, List<OfferProductModelQuickBuy>> offerProductsByTeamId = {};

  Future<void> getCartItemsGroupOrderOffer() async {
    loading = true;
    notifyListeners();

    var userId = await cache.getUserId();

    final prefs = await SharedPreferences.getInstance();
    String selectedSaleType = prefs.getString('saleTypeId') ?? '2';
    String saleType = (selectedSaleType == 'JOINING') ? '1' : '2';

    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getCartItems,
      params: {"distno": userId},
    );

    if (response.statusCode == 200 && response.data != null) {
      cartModel = List<CartModel>.from(
        response.data.map((e) => CartModel.fromJson(e)),
      );

      // 🔹 Get Unique Team IDs
      Set<double> uniqueTeamIds = cartModel
          .map((item) => item.teamid)
          .whereType<double>()
          .toSet();

      offerProductsByTeamId.clear();

      for (double teamid in uniqueTeamIds) {
        // 🔹 Pick any item with that team ID to get distno
        CartModel item = cartModel.firstWhere((i) => i.teamid == teamid);
        int distno = item.distno?.toInt() ?? 0;

        final offerResponse = await getOrderOfferSectionGroupOrder(
          distno: distno,
          teamid: teamid.toInt(),
          saleType: saleType,
          orderType: "GRP",
        );

        if (offerResponse.statusCode == 200 &&
            offerProductModelQuickBuy.isNotEmpty) {
          offerProductsByTeamId[teamid.toInt()] =
          List<OfferProductModelQuickBuy>.from(offerProductModelQuickBuy);
        }
      }
    } else {
      cartModel.clear();
      offerProductsByTeamId.clear();
    }

    loading = false;
    notifyListeners();
  }


  Future<ApiResponse> getOrderOfferSectionGroupOrder({
    required int distno,
    required int teamid,
    required String saleType,
    required String orderType,
  }) async {
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.orderOfferSectionQuickBuy,
      params: {
        "distno": distno,
        "saletype": saleType,
        "order_type": orderType,
        "team_id": teamid,
      },
    );

    if (response.statusCode == 200) {
      offerProductModelQuickBuy = List<OfferProductModelQuickBuy>.from(
        response.data.map((x) => OfferProductModelQuickBuy.fromJson(x)),
      );
    } else {
      offerProductModelQuickBuy.clear();
    }

    return response;
  }




  List<OfferProductModelQuickBuy> selectedGroupOffers = [];

  void setGroupOfferSelection(List<OfferProductModelQuickBuy> selected) {
    selectedGroupOffers = selected;
    notifyListeners();
  }

  List<OfferProductModelQuickBuy> get groupOfferSelection => selectedGroupOffers;

  // Future<ApiResponse> getOrderOfferSectionGroupOrder(
  //     {required String distno}) async {
  //   loading = true;
  //   var userId = await cache.getUserId();
  //   final prefs = await SharedPreferences.getInstance();
  //   String selectedSaleType = prefs.getString('saleTypeId') ?? '2';
  //   int saleType = (selectedSaleType == 'JOINING') ? 1 : 2;
  //
  //   await calculateCartTotalAmount();
  //   notifyListeners();
  //
  //   final response = await _apiClient.getRequestAPI(
  //     path: ApiUrls.orderOfferSectionQuickBuy,
  //     params: {
  //       "distno": userId, // ✅ using the passed distno
  //       "saletype": saleType,
  //       "order_type": "GRP",
  //     },
  //   );
  //
  //   if (response.statusCode == 200) {
  //     offerProductModelQuickBuy = List<OfferProductModelQuickBuy>.from(
  //       response.data.map((e) => OfferProductModelQuickBuy.fromJson(e)),
  //     );
  //     print("✅ Offer products for distno $distno: $offerProductModelQuickBuy");
  //   }
  //
  //   loading = false;
  //   notifyListeners();
  //   return response;
  // }

  List<ProductListAll> searchResults = [];

  // List<ProductListAll> searchResults = [];
  void filterSearchResults(String query) {
    searchResults = homeDataModel?.productListAll
        ?.where((item) =>
        item.name.toLowerCase().startsWith(query.toLowerCase()))
        .toList() ??
        [];
    notifyListeners();
  }

  void resetSearch() {
    searchResults = List.from(homeDataModel?.productListAll ?? []);
    notifyListeners();
  }

  Future<ApiResponse> getBrandProductList({int brandId = 0}) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId() ?? 0;
    final response = await _apiClient
        .getRequestAPI(path: ApiUrls.getBrandProductList, params: {
      "brand_id": "$brandId",
      "distno": "$userId",
    });
    if (response.statusCode == 200) {
      currentCatProducts = List.castFrom(response.data.map((e) {
        return ProductListModel.fromJson(e);
      }).toList());
      print(currentCatProducts);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> getProductDetail({String prodId = "0"}) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId() ?? 0;
    final response =
    await _apiClient.getRequestAPI(path: ApiUrls.getProductDetail, params: {
      "productid": prodId,
      "distno": "$userId",
    });
    if (response.statusCode == 200) {
      productDetail = ProductDetailModel.fromJson(response.data);
      print(currentCatProducts);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> getCategoryProductList({
    int catId = 0,
  }) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId() ?? 0;
    final response = await _apiClient
        .getRequestAPI(path: ApiUrls.getCategoryProducts, params: {
      "categoryid": catId,
      "distno": "$userId",
    });
    if (response.statusCode == 200) {
      currentCatProducts = List.castFrom(response.data.map((e) {
        return ProductListModel.fromJson(e);
      }).toList());
      print(currentCatProducts);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> getHomeDataList() async {
    loading = true;
    notifyListeners();

    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getHomeData,
    );
    if (response.statusCode == 200) {
      homeDataModel = HomeDataModel.fromJson(response.data);
      print(homeDataModel);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  int currentAppVersion = 0;
  versionCheck() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    String appName = packageInfo.appName;
    String packageName = packageInfo.packageName;
    String version = packageInfo.version;
    String buildNumber = packageInfo.buildNumber;
    try {
      // await getLocationFromMap();

      final map = {
        'version': buildNumber,
      };
      var formData = FormData.fromMap(map);
      final response = await _apiClient.postRequestAPI(
        path: ApiUrls.getHomeData,
        data: formData,
        isShowMessage: true,
      );
      if (response.status) {
        print(response.data);
        currentAppVersion = int.parse(response.data);
        print('version send successfully');
        // notifyListeners();
      }
    } catch (e) {
      print(e);
    }
  }

  Future<ApiResponse> getAchieversList(id) async {
    loading = true;
    notifyListeners();

    final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getAchieverList, params: {"offer_id": "$id"});
    if (response.statusCode == 200) {
      achieversDetailList = List.castFrom(
          response.data.map((e) => AchieversDetailList.fromJson(e)).toList());
      print(achieversDetailList);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  ///.............................................................................///

  ///wishList
  Future<ApiResponse> getWishList() async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response =
    await _apiClient.getRequestAPI(path: ApiUrls.getWishlist, params: {
      "cust_id": userId,
    });
    if (response.statusCode == 200) {
      wishlistModel = List.castFrom(response.data.map((e) {
        return ProductListModel.fromJson(e);
      }).toList());
      print(wishlistModel);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> addToWishList(
      {String productId = "", isAdded = "0"}) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response =
    await _apiClient.postRequestAPI(path: ApiUrls.addWishlist, params: {
      "cust_id": userId,
      "productid": productId,
      "is_checked": isAdded,
    }, data: {});
    if (response.statusCode == 200) {
      wishlistModel?.clear();
      getWishList();
    }
    loading = false;
    notifyListeners();
    return response;
  }

  ///.............................................................................///

  ///Cart Apis
  Future<ApiResponse> getShippingCharge(amount) async {
    final response =
    await _apiClient.getRequestAPI(path: ApiUrls.shippingCharge, params: {
      "user_type": "customer",
      "joining_type": "BV",
      "order_amount": amount.toInt(),
    });
    if (response.statusCode == 200) {
      cartTotalShipCharge = response.data['freight_charge'];
      print(cartTotalShipCharge);
    }
    notifyListeners();
    return response;
  }

  Future<ApiResponse> getOrderId() async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.orderId,
    );
    if (response.statusCode == 200) {
      print(response.data);
      currentOrderNo = response.data;
    }
    loading = false;
    notifyListeners();
    return response;
  }

  // Future<ApiResponse> placeOrder() async {
  //   loading = true;
  //   notifyListeners();
  //   var userId = await cache.getUserId();
  //   final response =
  //   await _apiClient.postRequestAPI(path: ApiUrls.placeOrder, data: {
  //     "depo_code": 10001,
  //     "user_type": "JOY", // IBO,
  //     "distno": userId,
  //     "sale_type": 2, // REPURCHASE 2 // JOINING 1
  //     "purchase_method": 3,
  //     "total_amount": cartTotalProductAmount,
  //     "freight_charges": cartTotalShipCharge,
  //     "other_charges": 2.18, //percentage,
  //     "round_off": 0, //balance,
  //     "order_value": cartTotalAmount,
  //     "total_PV": 0,
  //     "total_BV": 0,
  //     "package_id": 0, // package id
  //     "username": '',
  //     "ref_no": "",
  //     "shipdetails": {
  //       "order_name": currentSelectedAddress?.name ?? "",
  //       "mobile_no": currentSelectedAddress?.mobile ?? "",
  //       "email_id": currentSelectedAddress?.email ?? "",
  //       "order_address": currentSelectedAddress?.address ?? "",
  //       "city": currentSelectedAddress?.city ?? "",
  //       "pincode": currentSelectedAddress?.pincode ?? "",
  //       "state_code": currentSelectedAddress?.stateCode ?? "",
  //       "dist_code": currentSelectedAddress?.distCode ?? "",
  //     },
  //     "ItemList": cartModel
  //   });
  //   if (response.statusCode == 200) {
  //     // print(response.data);
  //     // currentOrderNo= response.data;
  //   }
  //   loading = false;
  //   notifyListeners();
  //   return response;
  // }
  Future<ApiResponse> placeOrder() async {
    loading = true;
    notifyListeners();

    try {
      var userId = await cache.getUserId();

      // ✅ Base values
      double baseAmount = cartTotalProductAmount;
      double freightCharges = cartTotalShipCharge;

      // ✅ Calculate 2.45% other charges
      double otherCharges = double.parse((baseAmount * 0.0245).toStringAsFixed(2));

      // ✅ Total = base + charges
      double totalAmount = baseAmount + otherCharges;
      double orderValue = totalAmount + freightCharges;

      // ✅ Round off logic
      double roundedOrderValue = orderValue.roundToDouble();
      double roundOffValue = double.parse((roundedOrderValue - orderValue).toStringAsFixed(2));

      // ✅ Construct request
      final requestBody = {
        "depo_code": 10001,
        "user_type": "JOY", // IBO
        "distno": userId,
        "sale_type": 2, // REPURCHASE
        "purchase_method": 3,
        "total_amount": totalAmount,
        "freight_charges": freightCharges,
        "other_charges": otherCharges,
        "round_off": roundOffValue,
        "order_value": roundedOrderValue,
        "total_PV": 0,
        "total_BV": 0,
        "package_id": 0,
        "username": '',
        "ref_no": "",
        "shipdetails": {
          "order_name": currentSelectedAddress?.name ?? "",
          "mobile_no": currentSelectedAddress?.mobile ?? "",
          "email_id": currentSelectedAddress?.email ?? "",
          "order_address": currentSelectedAddress?.address ?? "",
          "city": currentSelectedAddress?.city ?? "",
          "pincode": currentSelectedAddress?.pincode ?? "",
          "state_code": currentSelectedAddress?.stateCode ?? "",
          "dist_code": currentSelectedAddress?.distCode ?? "",
        },
        "ItemList": cartModel.map((item) => item.toJson()).toList(),
      };

      print("🟠 Final Order Request:\n${const JsonEncoder.withIndent('  ').convert(requestBody)}");

      // ✅ API call
      final response = await _apiClient.postRequestAPI(
        path: ApiUrls.placeOrder,
        data: requestBody,
      );

      // ✅ Handle response
      if (response.statusCode == 200) {
        print("✅ Order placed successfully.");
      } else {
        print("❌ Failed to place order. Status: ${response.statusCode}");
      }

      return response;
    } catch (e, st) {
      print("🔴 Error in placeOrder(): $e");
      print(st);
      rethrow;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  List<OfferProductModelQuickBuy> products = [];
  List<int> selectedOfferCodes = [];

  double totalOfferAmount = 0.0; // ✅ Total Offer Amount

  void updateTotalOfferAmount() {
    totalOfferAmount = 0.0;
    for (var item in cartModel) {
      if (item.offerCode != null) {
        totalOfferAmount += (item.dp * item.qty);
      }
    }
    notifyListeners();
    print("🟢 Updated Total Offer Amount: $totalOfferAmount");
  }

  double getTotalOfferAmount() {
    return totalOfferAmount;
  }
  String? _currentOrderType; // To store the order_type from the cart items

  String? get currentOrderType => _currentOrderType; // Getter for order_type

  Future<ApiResponse> getCartItems() async {
    loading = true;
    notifyListeners();

    var userId = await cache.getUserId();

    final prefs = await SharedPreferences.getInstance();
    String selectedSaleType = prefs.getString('saleTypeIdQuickBuy') ?? '2';
    int saleType = (selectedSaleType == 'JOINING') ? 1 : 2;

    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getCartItems, // Ensure ApiUrls.getCartItems is correct
      params: {"distno": userId},
    );

    if (response.statusCode == 200 &&
        response.data != null &&
        response.data.isNotEmpty) {
      cartModel =
      List<CartModel>.from(response.data.map((e) => CartModel.fromJson(e)));

      cartTotalQty = cartModel.fold(0, (sum, item) => sum + (item.qty ?? 0).toInt()); // Ensure qty is int

      // ✅ Crucially, extract order_type from the first item if the cart is not empty.
      // This assumes all items in a cart will have the same order_type (Single/Group).
      if (cartModel.isNotEmpty) {
        _currentOrderType = cartModel.first.ordertype; // Use 'ordertype' from your CartModel
      } else {
        _currentOrderType = null; // Reset if cart is empty
      }

      calculateCartTotalAmount(); // Call this if it calculates total based on cartModel
    } else {
      // ❌ No data found → reset everything
      cartModel.clear();
      cartTotalQty = 0;
      _currentOrderType = null; // Reset order_type if cart is empty
    }

    print("Updated cart total quantity: $cartTotalQty");
    print("Current Order Type: $_currentOrderType"); // For debugging

    loading = false;
    notifyListeners();

    return response;
  }

  // Future<ApiResponse> getCartItems() async {
  //   loading = true;
  //   notifyListeners();
  //
  //   var userId = await cache.getUserId();
  //
  //   // ✅ Get saleType from SharedPreferences
  //   final prefs = await SharedPreferences.getInstance();
  //   String selectedSaleType = prefs.getString('saleTypeIdQuickBuy') ?? '2';
  //   int saleType = (selectedSaleType == 'JOINING') ? 1 : 2;
  //
  //   final response = await _apiClient.getRequestAPI(
  //     path: ApiUrls.getCartItems,
  //     params: {"distno": userId},
  //   );
  //
  //   if (response.statusCode == 200 &&
  //       response.data != null &&
  //       response.data.isNotEmpty) {
  //     cartModel =
  //     List<CartModel>.from(response.data.map((e) => CartModel.fromJson(e)));
  //
  //     // ✅ Calculate total quantity from API response
  //     cartTotalQty = cartModel.fold(0, (sum, item) => sum + (item.qty ?? 0));
  //
  //     // ✅ Optional: Calculate total amount if needed
  //     calculateCartTotalAmount();
  //   } else {
  //     // ❌ No data found → reset everything
  //     cartModel.clear();
  //     cartTotalQty = 0;
  //   }
  //
  //   print("Updated cart total quantity: $cartTotalQty");
  //
  //   loading = false;
  //   notifyListeners();
  //
  //   return response;
  // }

  Future<ApiResponse> getCartItemsGroupOrder() async {
    loading = true;
    notifyListeners();

    var userId = await cache.getUserId();

    // ✅ Get saleType from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    String selectedSaleType = prefs.getString('saleTypeId') ?? '2';
    int saleType = (selectedSaleType == 'JOINING') ? 1 : 2;

    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getCartItems,
      params: {"distno": userId},
    );

    if (response.statusCode == 200 &&
        response.data != null &&
        response.data.isNotEmpty) {
      cartModel =
      List<CartModel>.from(response.data.map((e) => CartModel.fromJson(e)));

      // ✅ Calculate total quantity from API response
      cartTotalQty = cartModel.fold(0, (sum, item) => sum + (item.qty ?? 0));

      // ✅ Optional: Calculate total amount if needed
      calculateCartTotalAmount();
    } else {
      // ❌ No data found → reset everything
      cartModel.clear();
      cartTotalQty = 0;
    }

    print("Updated cart total quantity: $cartTotalQty");

    loading = false;
    notifyListeners();

    return response;
  }
  List<GetOrderViewSaleTypeModel> getOrderViewSaleTypeModel = List.empty(growable: true);

  // Future<void> fetchOrderViewSaleTypeGroupOrder(BuildContext context) async {
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     String? distno = prefs.getString('currentTeamDistno');
  //
  //     if (distno == null || distno.isEmpty) {
  //       distno = await cache.getUserId();
  //     }
  //
  //     final response = await _apiClient.getRequestAPI(
  //       path: ApiUrls.getOrderViewSaleType,
  //       params: {"distno": distno},
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final data = response.data;
  //       getOrderViewSaleTypeModel = List<GetOrderViewSaleTypeModel>.from(
  //         data.map((e) => GetOrderViewSaleTypeModel.fromJson(e)),
  //       );
  //
  //       bool hasJoining = getOrderViewSaleTypeModel.any(
  //             (e) => e.name.toLowerCase().contains('joining'),
  //       );
  //
  //       final selectedSale = prefs.getString('saleTypeName') ?? '';
  //
  //       if (selectedSale.trim().toLowerCase() == 'joining' && !hasJoining) {
  //         showDialog(
  //           context: context,
  //           builder: (ctx) => AlertDialog(
  //             title: Text('Invalid Sale Type'),
  //             content: Text(
  //               'Selected sale type is "Joining", but this Team ID does not support it. Please select another Team ID or change the sale type.',
  //             ),
  //             actions: [
  //               TextButton(
  //                 onPressed: () => Navigator.pop(ctx),
  //                 child: Text('OK'),
  //               ),
  //             ],
  //           ),
  //         );
  //
  //         // Optional UI state cleanup if used
  //         // selectedSaleType = null;
  //
  //         await prefs.remove('saleTypeId');
  //         await prefs.remove('saleTypeName');
  //       }
  //
  //       notifyListeners();
  //     }
  //   } catch (e) {
  //     print('Failed to load sale Type data: $e');
  //   }
  // }
// Assuming this is in your ShoppingProvider (e.g., shopping_provider.dart)
  Future<void> fetchOrderViewSaleTypeGroupOrder(BuildContext context, {String? currentlySelectedSaleTypeName}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? distno = prefs.getString('currentTeamDistno');

      if (distno == null || distno.isEmpty) {
        distno = await cache.getUserId();
      }

      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getOrderViewSaleType,
        params: {"distno": distno},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        getOrderViewSaleTypeModel = List<GetOrderViewSaleTypeModel>.from(
          data.map((e) => GetOrderViewSaleTypeModel.fromJson(e)),
        );

        // We no longer show the dialog here. The UI will handle it based on this updated list.
        // The logic for selectedSale and hasJoining check will be moved to the UI (onChanged/onPressed).

        notifyListeners();
      }
    } catch (e) {
      print('Failed to load sale Type data: $e');
      // Consider setting getOrderViewSaleTypeModel to empty list or handling error state in UI
      getOrderViewSaleTypeModel = [];
      notifyListeners();
    }
  }

  Future<ApiResponse> removeCartItems({int productId = 0}) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response =
    await _apiClient.postRequestAPI(path: ApiUrls.removeCartItems, params: {
      "distno": userId,
      "productid": "$productId",
      "order_type": "Single",
      "team_id": 0,
    }, data: {});
    if (response.statusCode == 200) {
      getCartItems();
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> removeCartItemsQuickBuyPackageItem() async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response =
    await _apiClient.postRequestAPI(path: ApiUrls.removeCartItems, params: {
      "distno": userId,
      "productid": 0,
      "order_type": "Single",
      "team_id": 0,
    }, data: {});
    if (response.statusCode == 200) {
      getCartItems();
    }
    loading = false;
    notifyListeners();
    return response;
  }
  Future<ApiResponse> removeCartItemsGroupOrderPackageItem() async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response =
    await _apiClient.postRequestAPI(path: ApiUrls.removeCartItems, params: {
      "distno": userId,
      "productid": 0,
      "order_type": "GRP",
      "team_id": 0,
    }, data: {});
    if (response.statusCode == 200) {
      getCartItems();
    }
    loading = false;
    notifyListeners();
    return response;
  }


  Future<ApiResponse> removeCartItemsGroupOrder({
    required int productId,
    required int teamid,
  }) async {
    loading = true;
    notifyListeners();

    var userId = await cache.getUserId();

    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.removeCartItems,
      params: {
        "distno": userId,
        "productid": "$productId",
        "order_type": "GRP",
        "team_id": teamid, // ✅ Use the passed teamid
      },
      data: {},
    );

    if (response.statusCode == 200) {
      // ✅ After removing item, fetch updated cart
      await getCartItems();

      // ✅ Reassign distnos serially after item is removed
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> savedDistnos = prefs.getStringList('savedTeamDistnos') ?? [];

      if (savedDistnos.isNotEmpty) {
        for (int i = 0; i < cartModel.length; i++) {
          int index = i % savedDistnos.length;
          cartModel[i].distno = savedDistnos[index];
          print(
            "🔁 Reassigned distno for item ${cartModel[i].productid}: ${cartModel[i].distno}",
          );
        }
      } else {
        print("⚠️ No saved distnos found in SharedPreferences.");
      }

      notifyListeners(); // ✅ Notify UI update after reassignment
    } else {
      print("❌ Failed to remove item from cart. Status: ${response.statusCode}");
    }

    loading = false;
    notifyListeners();

    return response;
  }

  Future<ApiResponse> addCartItems({
    // required ProductListModel currentProduct,
    required ProductListModel currentProduct,
  }) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.addCartItems,
      data: {
        "depo_code": 10001,
        "distno": userId,
        "package_id": 0,
        "package_qty": 0,
        "sale_type": 1,
        "tag": "add",
        "order_type": "single",
        "item": {
          "productid": currentProduct.productid,
          "MRP": currentProduct.mrp,
          "DP": currentProduct.dp,
          "PV": currentProduct.pv,
          "BV": currentProduct.bv,
          "qty": 1,
          "item_rate": currentProduct.dp,
          "totalAmount": currentProduct.dp * 1,
          "totalPV": currentProduct.pv,
          "totalBV": currentProduct.bv,
          "team_id": 0,
        }
      },
      isShowMessage: false,
    );
    print("Add to cart response status: ${response.statusCode}");
    print("Add to cart response data: ${response.data}");
    if (response.statusCode == 200) {
      // calculateCartTotalAmount();
    }
    loading = false;
    notifyListeners();
    return response;
  }

  // Future<ApiResponse> addCartItemsQuickBuy({
  //   required ProductListModel currentProduct,
  // }) async {
  //   loading = true;
  //   notifyListeners();
  //
  //   var userId = await cache.getUserId();
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   /// ✅ Ensure distno is int not string like "1.0"
  //   int distno = int.tryParse(userId.toString().split('.').first) ?? 0;
  //
  //   // ✅ Safely parse package & purchase details
  //   int selectedPackageQty = 0;
  //   int? depoCode;
  //
  //   try {
  //     final pkgQtyRaw = prefs.get('selectedPackageQty');
  //     final depoRaw = prefs.get('purchaseFrom');
  //
  //     selectedPackageQty = int.tryParse(pkgQtyRaw.toString()) ?? 0;
  //     depoCode = int.tryParse(depoRaw.toString());
  //   } catch (e) {
  //     print("⚠️ Error parsing SharedPreferences values: $e");
  //   }
  //
  //   // 🟢 Sale Type Parsing
  //   String? selectedSaleType = prefs.getString('saleTypeIdQuickBuy');
  //   int selectedPackageType =
  //       int.tryParse(prefs.getString('selectedPackageType') ?? '0') ?? 0;
  //
  //   print("⚠️ Sale type from SharedPreferences: $selectedSaleType");
  //
  //   double quantity = 1.0;
  //   double dp = currentProduct.dp.toDouble();
  //   double mrp = currentProduct.mrp.toDouble();
  //
  //   // ✅ Final logic for PV/BV handling based on saleTypeId
  //   double pv = 0.0;
  //   double bv = 0.0;
  //   double totalPV = 0.0;
  //   double totalBV = 0.0;
  //
  //   if (selectedSaleType == 'JOINING' || selectedSaleType == '1') {
  //     pv = currentProduct.pv.toDouble();
  //     totalPV = pv * quantity;
  //   } else if (selectedSaleType == 'RETAIL' || selectedSaleType == '2') {
  //     bv = currentProduct.bv.toDouble();
  //     totalBV = bv * quantity;
  //   }
  //
  //   double totalAmount = dp * quantity;
  //
  //   /// ✅ Proper request body with correct types
  //   Map<String, dynamic> requestBody = {
  //     "depo_code": depoCode,
  //     "distno": distno,
  //     "package_id": selectedPackageType,
  //     "package_qty": selectedPackageQty,
  //     "sale_type": selectedSaleType,
  //     "tag": "add",
  //     "order_type": "single",
  //     "item": {
  //       "productid": currentProduct.productid,
  //       "MRP": mrp,
  //       "DP": dp,
  //       "PV": pv,
  //       "BV": bv,
  //       "qty": quantity,
  //       "item_rate": dp,
  //       "totalAmount": totalAmount,
  //       "totalPV": totalPV,
  //       "totalBV": totalBV,
  //       "team_id": 0,
  //     }
  //   };
  //
  //   try {
  //     final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
  //     print("🟠 Final Add to Cart Request:\n$pretty");
  //   } catch (e) {
  //     print("🔴 Error printing request body: $e");
  //   }
  //
  //   final response = await _apiClient.postRequestAPI(
  //     path: ApiUrls.addCartItems,
  //     data: requestBody,
  //     isShowMessage: false,
  //   );
  //
  //   print("🟢 Response Status: ${response.statusCode}");
  //   print("🟢 Response Data: ${jsonEncode(response.data)}");
  //
  //   loading = false;
  //   notifyListeners();
  //   return response;
  // }
  ///
  // Future<ApiResponse> addCartItemsQuickBuy({
  //   required ProductListModel currentProduct,
  // }) async {
  //   // Assuming 'loading' and 'notifyListeners' are part of a ChangeNotifier
  //   // For this example, I'll keep them as is, but ensure the context is correct.
  //   // If this is a method in a Provider (e.g., ShoppingProvider), these are fine.
  //   // loading = true;
  //   // notifyListeners(); // Make sure this is called from a ChangeNotifier
  //
  //   var userId = await cache.getUserId();
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   /// ✅ Ensure distno is int not string like "1.0"
  //   int distno = int.tryParse(userId.toString().split('.').first) ?? 0;
  //
  //   // ✅ Safely parse package & purchase details
  //   int selectedPackageQty = 0;
  //   int? depoCode;
  //
  //   try {
  //     final pkgQtyRaw = prefs.get('selectedPackageQty');
  //     final depoRaw = prefs.get('purchaseFrom');
  //
  //     selectedPackageQty = int.tryParse(pkgQtyRaw.toString()) ?? 0;
  //     depoCode = int.tryParse(depoRaw.toString());
  //   } catch (e) {
  //     print("⚠️ Error parsing SharedPreferences values: $e");
  //   }
  //
  //   // 🟢 Sale Type Parsing
  //   // FIX: Retrieve using the consistent key 'saleTypeIdQuickBuy_$userId'
  //   String? selectedSaleType = prefs.getString('saleTypeIdQuickBuy_$userId');
  //   int selectedPackageType =
  //       int.tryParse(prefs.getString('selectedPackageType') ?? '0') ?? 0;
  //
  //   print("⚠️ Sale type from SharedPreferences: $selectedSaleType (using key 'saleTypeIdQuickBuy_$userId')");
  //
  //
  //   double quantity = 1.0;
  //   double dp = currentProduct.dp.toDouble();
  //   double mrp = currentProduct.mrp.toDouble();
  //
  //   // ✅ Final logic for PV/BV handling based on saleTypeId
  //   double pv = 0.0;
  //   double bv = 0.0;
  //   double totalPV = 0.0;
  //   double totalBV = 0.0;
  //
  //   // Ensure selectedSaleType is not null before comparison
  //   if (selectedSaleType != null) {
  //     if (selectedSaleType == 'JOINING' || selectedSaleType == '1') {
  //       pv = currentProduct.pv.toDouble();
  //       totalPV = pv * quantity;
  //     } else if (selectedSaleType == 'RETAIL' || selectedSaleType == '2') {
  //       bv = currentProduct.bv.toDouble();
  //       totalBV = bv * quantity;
  //     }
  //   } else {
  //     print("🔴 selectedSaleType is null, PV/BV will be 0.");
  //     // Optionally handle the case where selectedSaleType is null,
  //     // e.g., set default values or throw an error.
  //   }
  //
  //   double totalAmount = dp * quantity;
  //
  //   /// ✅ Proper request body with correct types
  //   Map<String, dynamic> requestBody = {
  //     "depo_code": depoCode,
  //     "distno": distno,
  //     "package_id": selectedPackageType,
  //     "package_qty": selectedPackageQty,
  //     "sale_type": selectedSaleType, // This will now correctly pass the saved value or null
  //     "tag": "add",
  //     "order_type": "single",
  //     "item": {
  //       "productid": currentProduct.productid,
  //       "MRP": mrp,
  //       "DP": dp,
  //       "PV": pv,
  //       "BV": bv,
  //       "qty": quantity,
  //       "item_rate": dp,
  //       "totalAmount": totalAmount,
  //       "totalPV": totalPV,
  //       "totalBV": totalBV,
  //       "team_id": 0,
  //     }
  //   };
  //
  //   try {
  //     final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
  //     print("🟠 Final Add to Cart Request:\n$pretty");
  //   } catch (e) {
  //     print("🔴 Error printing request body: $e");
  //   }
  //
  //   final response = await _apiClient.postRequestAPI(
  //     path: ApiUrls.addCartItems,
  //     data: requestBody,
  //     isShowMessage: false,
  //   );
  //
  //   print("🟢 Response Status: ${response.statusCode}");
  //   print("🟢 Response Data: ${jsonEncode(response.data)}");
  //
  //   loading = false;
  //   notifyListeners(); // Make sure this is called from a ChangeNotifier
  //   return response;
  // }
///
//   Future<ApiResponse> addCartItemsQuickBuy({
//     required ProductListModel currentProduct,
//   }) async {
//     // loading = true; // Re-enable if part of ChangeNotifier
//     // notifyListeners(); // Re-enable if part of ChangeNotifier
//
//     var userId = await cache.getUserId();
//     final prefs = await SharedPreferences.getInstance();
//
//     /// ✅ Ensure distno is int not string like "1.0"
//     int distno = int.tryParse(userId.toString().split('.').first) ?? 0;
//
//     // ✅ Safely parse depo_code from purchaseFrom (which is also user-specific in your other logic)
//     int? depoCode;
//     try {
//       final depoRaw = prefs.getString('purchaseFrom'); // Assuming this is already user-specific or general
//       depoCode = int.tryParse(depoRaw.toString()); // Still needs to handle "FRANCHISE" string if not actual code
//     } catch (e) {
//       print("⚠️ Error parsing purchaseFrom value for depo_code: $e");
//     }
//
//
//     // 🟢 Sale Type Parsing - This was already correct and user-specific.
//     String? selectedSaleType = prefs.getString('saleTypeIdQuickBuy_$userId');
//     print("⚠️ Sale type from SharedPreferences: $selectedSaleType (using key 'saleTypeIdQuickBuy_$userId')");
//
//     // ✅ FIX: Retrieve package_id and package_qty using the CONSISTENT userId-specific keys
//     int selectedPackageId = int.tryParse(prefs.getString('selectedPackageType_$userId') ?? '0') ?? 0;
//     int selectedPackageQty = prefs.getInt('selectedPackageQty_$userId') ?? 0; // Use getInt for quantity and userId key
//
//     // --- Add a check here for whether a package was actually selected ---
//     // If selectedPackageId is 0 (or some other default indicating no selection),
//     // you might want to adjust the behavior or print a warning.
//     if (selectedPackageId == 0) {
//       print("⚠️ No specific package selected. Sending package_id: 0 and package_qty: 0 to API.");
//     }
//
//
//     double quantity = 1.0; // This seems to be for the 'item' level, not the package level
//     double dp = currentProduct.dp.toDouble();
//     double mrp = currentProduct.mrp.toDouble();
//
//     // ✅ Final logic for PV/BV handling based on saleTypeId
//     double pv = 0.0;
//     double bv = 0.0;
//     double totalPV = 0.0;
//     double totalBV = 0.0;
//
//     // Ensure selectedSaleType is not null before comparison
//     if (selectedSaleType != null) {
//       if (selectedSaleType == 'JOINING' || selectedSaleType == '1') {
//         pv = currentProduct.pv.toDouble();
//         totalPV = pv * quantity;
//       } else if (selectedSaleType == 'RETAIL' || selectedSaleType == '2') {
//         bv = currentProduct.bv.toDouble();
//         totalBV = bv * quantity;
//       }
//     } else {
//       print("🔴 selectedSaleType is null, PV/BV will be 0.");
//     }
//
//     double totalAmount = dp * quantity;
//
//     /// ✅ Proper request body with correct types
//     Map<String, dynamic> requestBody = {
//       "depo_code": depoCode,
//       "distno": distno,
//       // ✅ Use the correctly retrieved user-specific package details
//       "package_id": selectedPackageId,
//       "package_qty": selectedPackageQty,
//       "sale_type": selectedSaleType,
//       "tag": "add",
//       "order_type": "single",
//       "item": {
//         "productid": currentProduct.productid,
//         "MRP": mrp,
//         "DP": dp,
//         "PV": pv,
//         "BV": bv,
//         "qty": quantity,
//         "item_rate": dp,
//         "totalAmount": totalAmount,
//         "totalPV": totalPV,
//         "totalBV": totalBV,
//         "team_id": 0,
//       }
//     };
//
//     try {
//       final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
//       print("🟠 Final Add to Cart Request:\n$pretty");
//     } catch (e) {
//       print("🔴 Error printing request body: $e");
//     }
//
//     final response = await _apiClient.postRequestAPI(
//       path: ApiUrls.addCartItems,
//       data: requestBody,
//       isShowMessage: false,
//     );
//
//     print("🟢 Response Status: ${response.statusCode}");
//     print("🟢 Response Data: ${jsonEncode(response.data)}");
//
//     // loading = false; // Re-enable if part of ChangeNotifier
//     // notifyListeners(); // Re-enable if part of ChangeNotifier
//     return response;
//   }
  ///
  Future<ApiResponse> addCartItemsQuickBuy({
    required ProductListModel currentProduct,
  }) async {
    loading = true;
    notifyListeners();

    try {
      var userId = await cache.getUserId();
      final prefs = await SharedPreferences.getInstance();

      int distno = int.tryParse(userId.toString().split('.').first) ?? 0;

      int selectedPackageQty = prefs.getInt('selectedPackageQty_$userId') ?? 0;
      String? depoCodeStr = prefs.getString('purchaseFrom_$userId');
      int depoCode = int.tryParse(depoCodeStr ?? '') ?? 10001;

      int selectedSaleTypeInt = int.tryParse(prefs.getString('saleTypeIdQuickBuy_$userId') ?? '2') ?? 2;
      int selectedPackageType = int.tryParse(prefs.getString('selectedPackageType_$userId') ?? '0') ?? 0;

      print("⚠️ Sale Type ID from SharedPreferences: $selectedSaleTypeInt (using key 'saleTypeIdQuickBuy_$userId')");

      double quantity = 1.0;
      double dp = currentProduct.dp.toDouble();
      double mrp = currentProduct.mrp.toDouble();

      double itemPV = 0.0;
      double itemBV = 0.0;
      double itemTotalPV = 0.0;
      double itemTotalBV = 0.0;

      if (selectedSaleTypeInt == 1) { // 1 for JOINING
        itemPV = currentProduct.pv.toDouble();
        itemTotalPV = itemPV * quantity;
      } else if (selectedSaleTypeInt == 2) { // 2 for RETAIL
        itemBV = currentProduct.bv.toDouble();
        itemTotalBV = itemBV * quantity;
      } else {
        print("🔴 Unknown Sale Type ID ($selectedSaleTypeInt), item PV/BV will be 0.");
      }

      double totalAmount = dp * quantity;

      Map<String, dynamic> requestBody = {
        "depo_code": depoCode,
        "distno": distno,
        "package_id": '0',
        "package_qty": '0',
        "sale_type": selectedSaleTypeInt,
        "tag": "add",
        "order_type": "single",
        "item": {
          "productid": currentProduct.productid,
          "MRP": mrp,
          "DP": dp,
          "PV": itemPV,
          "BV": itemBV,
          "qty": quantity,
          "item_rate": dp,
          "totalAmount": totalAmount,
          "totalPV": itemTotalPV, // Sent to backend
          "totalBV": itemTotalBV, // Sent to backend
          "team_id": 0,

        }
      };

      try {
        final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
        print("🟠 Final Add to Cart Request:\n$pretty");
      } catch (e) {
        print("🔴 Error printing request body: $e");
      }

      final response = await _apiClient.postRequestAPI(
        path: ApiUrls.addCartItems,
        data: requestBody,
        isShowMessage: false,
      );

      print("🟢 AddCartItems Response Status: ${response.statusCode}");
      print("🟢 AddCartItems Response Data: ${jsonEncode(response.data)}");

      if (response.statusCode == 200) {
        // ✅ CRITICAL: Fetch the updated cart from the backend after adding an item
        await getCartItems(); // This will ensure cartModel has correct totalPV/totalBV
        print("✅ Cart updated successfully after adding item.");
      } else {
        print("🔴 Failed to add item to cart: ${response.data}");
      }

      return response;
    } catch (e, stacktrace) {
      print("🔴 Exception in addCartItemsQuickBuy: $e");
      print(stacktrace);
      rethrow;
    } finally {
      loading = false;
      notifyListeners();
    }
  }


  String? _currentTeamDistno;

  String get currentTeamDistno => _currentTeamDistno ?? '';

  set currentTeamDistno(String value) {
    _currentTeamDistno = value;
    notifyListeners();
  }

  Future<ApiResponse> addCartItemsGroupOrder({
    required ProductListModel currentProduct,
  }) async {
    loading = true;
    notifyListeners();

    var userId = await cache.getUserId();
    final prefs = await SharedPreferences.getInstance();

    // Prevent sending request if distno was cleared due to validation failure
    String? currentDistnoStr = prefs.getString('currentTeamDistno');
    int teamId = int.tryParse(currentDistnoStr ?? '') ?? 0;

    if (teamId == 0) {
      print("⛔ Skipping addCartItemsGroupOrder - team ID is missing or invalid");
      loading = false;
      notifyListeners();
      return ApiResponse(statusCode: 400, message: "Team ID missing or invalid", data: null);
    }

    int distno = int.tryParse(userId.toString().split('.').first) ?? 0;

    // Retrieve package details, defaulting to 0 if not found.
    int selectedPackageId = prefs.getInt('selectedPackageType_$userId') ?? 0;
    int selectedPackageQty = prefs.getInt('selectedPackageQty_$userId') ?? 0;

    // ✅ Keeping selectedSaleType retrieval exactly as you requested
    String? selectedSaleType = prefs.getString('saleTypeId');

    // Depo code parsing.
    int? depoCode;
    try {
      final depoRaw = prefs.get('purchaseFrom');
      depoCode = int.tryParse(depoRaw.toString());
    } catch (e) {
      print("⚠ Error parsing SharedPreferences 'purchaseFrom' value: $e");
      depoCode = null;
    }

    double quantity = 1.0;
    double dp = currentProduct.dp.toDouble();
    double mrp = currentProduct.mrp.toDouble();

    double pv = 0.0;
    double bv = 0.0;
    double totalPV = 0.0;
    double totalBV = 0.0;

    if (selectedSaleType?.toLowerCase() == 'joining' || selectedSaleType == '1') {
      pv = currentProduct.pv.toDouble();
      totalPV = pv * quantity;
    } else if (selectedSaleType?.toLowerCase() == 'retail' || selectedSaleType == '2') {
      bv = currentProduct.bv.toDouble();
      totalBV = bv * quantity;
    }

    double totalAmount = dp * quantity;

    // Package ID and Quantity are now always included in the requestBody,
    // defaulting to 0 if no package was selected or if their values were explicitly cleared.
    Map<String, dynamic> requestBody = {
      "depo_code": depoCode ?? 10001,
      "distno": distno,
      "package_id": selectedPackageId,
      "package_qty": selectedPackageQty,
      "sale_type": selectedSaleType,
      "tag": "add",
      "order_type": "GRP",
      "item": {
        "productid": currentProduct.productid,
        "MRP": mrp,
        "DP": dp,
        "PV": pv,
        "BV": bv,
        "qty": quantity,
        "item_rate": dp,
        "totalAmount": totalAmount,
        "totalPV": totalPV,
        "totalBV": totalBV,
        "team_id": teamId,
      }
    };

    try {
      final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
      print("🟠 Final Add to Cart Request:\n$pretty");
    } catch (e) {
      print("🔴 Error printing request body: $e");
    }

    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.addCartItems,
      data: requestBody,
      isShowMessage: false,
    );

    print("🟢 Response Status: ${response.statusCode}");
    print("🟢 Response Data: ${jsonEncode(response.data)}");

    loading = false;
    notifyListeners();
    return response;
  }



  // Future<ApiResponse> addCartItemsGroupOrder({
  //   required ProductListModel currentProduct,
  // }) async {
  //   loading = true;
  //   notifyListeners();
  //
  //   var userId = await cache.getUserId();
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   int distno = int.tryParse(userId.toString().split('.').first) ?? 0;
  //
  //   int selectedPackageType = int.tryParse(prefs.get('selectedPackageType')?.toString() ?? '0') ?? 0;
  //   int selectedPackageQty = int.tryParse(prefs.get('selectedPackageQty')?.toString() ?? '0') ?? 0;
  //   int? depoCode = int.tryParse(prefs.get('purchaseFrom')?.toString() ?? '0');
  //
  //   String? selectedSaleType = prefs.getString('saleTypeId');
  //   int saleType = (selectedSaleType == 'JOINING') ? 1 : 2;
  //
  //   double quantity = 1.0;
  //   double dp = currentProduct.dp.toDouble();
  //   double mrp = currentProduct.mrp.toDouble();
  //   double pv = (saleType == 1) ? currentProduct.pv.toDouble() : 0.0;
  //   double bv = (saleType == 2) ? currentProduct.bv.toDouble() : 0.0;
  //
  //   double totalAmount = dp * quantity;
  //   double totalPV = pv * quantity;
  //   double totalBV = bv * quantity;
  //
  //   // ✅ Get current team distno from prefs
  //   String? currentDistnoStr = prefs.getString('currentTeamDistno');
  //   int teamId = int.tryParse(currentDistnoStr ?? '') ?? 0;
  //
  //   if (teamId == 0) {
  //     return ApiResponse(statusCode: 400, message: "Team ID missing", data: null);
  //   }
  //
  //   Map<String, dynamic> requestBody = {
  //     "depo_code": 10001,
  //     "distno": distno,
  //     "package_id": selectedPackageType,
  //     "package_qty": selectedPackageQty,
  //     "sale_type": saleType,
  //     "tag": "add",
  //     "order_type": "GRP",
  //     "item": {
  //       "productid": currentProduct.productid,
  //       "MRP": mrp,
  //       "DP": dp,
  //       "PV": pv,
  //       "BV": bv,
  //       "qty": quantity,
  //       "item_rate": dp,
  //       "totalAmount": totalAmount,
  //       "totalPV": totalPV,
  //       "totalBV": totalBV,
  //       "team_id": teamId,
  //     }
  //   };
  //
  //   print("🟠 Final Add to Cart Request:\n${const JsonEncoder.withIndent('  ').convert(requestBody)}");
  //
  //   final response = await _apiClient.postRequestAPI(
  //     path: ApiUrls.addCartItems,
  //     data: requestBody,
  //     isShowMessage: false,
  //   );
  //
  //   print("🟢 Response Status: ${response.statusCode}");
  //   print("🟢 Response Data: ${jsonEncode(response.data)}");
  //
  //   loading = false;
  //   notifyListeners();
  //
  //   return response;
  // }



  TextEditingController teamIdController = TextEditingController();
  TextEditingController nameController = TextEditingController();


  Future<ApiResponse> updateCartItemQty({
    required CartModel currentProduct,
    required double qty,
  }) async {
    loading = true;
    notifyListeners();

    var userId = await cache.getUserId();

    // ✅ Sale Type प्राप्त करें
    final prefs = await SharedPreferences.getInstance();
    String selectedSaleType = prefs.getString('saleTypeIdQuickBuy') ?? '2';
    int saleType = (selectedSaleType == 'JOINING') ? 1 : 2;

    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.addCartItems,
      data: {
        "depo_code": 10001,
        "distno": userId,
        "package_id": 0,
        "package_qty": 0,
        "sale_type": saleType, // ✅ Dynamic Sale Type
        "tag": "add",
        "order_type": "single",
        "item": {
          "productid": currentProduct.productid,
          "MRP": currentProduct.mrp,
          "DP": currentProduct.dp,
          "PV": (saleType == 1) ? 0 : currentProduct.pv, // ✅ JOINING में PV = 0
          "BV": (saleType == 2)
              ? 0
              : currentProduct.bv, // ✅ RE-PURCHASE में BV = 0
          "qty": qty,
          "item_rate": currentProduct.mrp,
          "totalAmount": currentProduct.mrp * qty,
          "totalPV":
          (saleType == 1) ? 0 : (currentProduct.pv * qty), // ✅ FBV लॉजिक
          "totalBV":
          (saleType == 2) ? 0 : (currentProduct.bv * qty), // ✅ RBV लॉजिक
          "team_id": 0,
        }
      },
    );

    if (response.statusCode == 200) {
      calculateCartTotalAmount(); // ✅ सही saleType पास करें
    }

    loading = false;
    notifyListeners();
    return response;
  }


  //
  //   Future<ApiResponse> updateCartItemQtyGroupOrder({
  //   required CartModel currentProduct,
  //   required double qty,
  // }) async {
  //   loading = true;
  //   notifyListeners();
  //
  //   var userId = await cache.getUserId();
  //
  //   // ✅ Sale Type प्राप्त करें
  //   final prefs = await SharedPreferences.getInstance();
  //   String? selectedSaleTypeStr = prefs.getString('saleTypeId');
  //   int saleType = int.tryParse(selectedSaleTypeStr ?? '0') ?? 0;
  //   print("🟡 Sale Type (from prefs): $selectedSaleTypeStr ➜ $saleType");
  //
  //   String? currentDistnoStr = prefs.getString('currentTeamDistno');
  //   int teamId = int.tryParse(currentDistnoStr ?? '') ?? 0;
  //
  //   if (teamId == 0) {
  //     return ApiResponse(statusCode: 400, message: "Team ID missing", data: null);
  //   }
  //
  //   final response = await _apiClient.postRequestAPI(
  //     path: ApiUrls.addCartItems,
  //     data: {
  //       "depo_code": 10001,
  //       "distno": userId,
  //       "package_id": 0,
  //       "package_qty": 0,
  //       "sale_type": saleType, // ✅ Dynamic Sale Type
  //       "tag": "add",
  //       "order_type": "GRP",
  //       "item": {
  //         "productid": currentProduct.productid,
  //         "MRP": currentProduct.mrp,
  //         "DP": currentProduct.dp,
  //         "PV": (saleType == 1) ? 0 : currentProduct.pv, // ✅ JOINING में PV = 0
  //         "BV": (saleType == 2)
  //             ? 0
  //             : currentProduct.bv, // ✅ RE-PURCHASE में BV = 0
  //         "qty": qty,
  //         "item_rate": currentProduct.mrp,
  //         "totalAmount": currentProduct.mrp * qty,
  //         "totalPV":
  //         (saleType == 1) ? 0 : (currentProduct.pv * qty), // ✅ FBV लॉजिक
  //         "totalBV":
  //         (saleType == 2) ? 0 : (currentProduct.bv * qty), // ✅ RBV लॉजिक
  //         "team_id": teamId,
  //       }
  //     },
  //   );
  //
  //   if (response.statusCode == 200) {
  //     calculateCartTotalAmount(); // ✅ सही saleType पास करें
  //   }
  //
  //   loading = false;
  //   notifyListeners();
  //   return response;
  // }
  Future<ApiResponse> updateCartItemQtyGroupOrder({
    required CartModel currentProduct,
    required double qty,
  }) async {
    loading = true;
    notifyListeners();

    var userId = await cache.getUserId();

    // ✅ Get sale type
    final prefs = await SharedPreferences.getInstance();
    String? selectedSaleTypeStr = prefs.getString('saleTypeId');
    int saleType = int.tryParse(selectedSaleTypeStr ?? '0') ?? 0;
    print("🟡 Sale Type (from prefs): $selectedSaleTypeStr ➜ $saleType");

    // ✅ Use teamId from product instead of prefs
    int teamId = currentProduct.teamid.toInt();

    if (teamId == 0) {
      return ApiResponse(statusCode: 400, message: "Team ID missing in product", data: null);
    }

    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.addCartItems,
      data: {
        "depo_code": 10001,
        "distno": userId,
        "package_id": 0,
        "package_qty": 0,
        "sale_type": saleType,
        "tag": "add",
        "order_type": "GRP",
        "item": {
          "productid": currentProduct.productid,
          "MRP": currentProduct.mrp,
          "DP": currentProduct.dp,
          "PV": (saleType == 1) ? 0 : currentProduct.pv,
          "BV": (saleType == 2) ? 0 : currentProduct.bv,
          "qty": qty,
          "item_rate": currentProduct.mrp,
          "totalAmount": currentProduct.mrp * qty,
          "totalPV": (saleType == 1) ? 0 : (currentProduct.pv * qty),
          "totalBV": (saleType == 2) ? 0 : (currentProduct.bv * qty),
          "team_id": teamId,
        }
      },
    );

    if (response.statusCode == 200) {
      calculateCartTotalAmount();
    }

    loading = false;
    notifyListeners();
    return response;
  }
  ///.............................................................................///
  AddressModel? currentSelectedAddress;

  var userType;

  ///Address
  Future<ApiResponse> getAllAddress() async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response =
    await _apiClient.getRequestAPI(path: ApiUrls.getAddress, params: {
      "distno": userId,
      "address_id": 0,
    });
    if (response.statusCode == 200) {
      addressModel = List.castFrom(response.data.map((e) {
        return AddressModel.fromJson(e);
      }).toList());
      currentSelectedAddress = addressModel.first;
      print(addressModel);
    } else {
      addressModel.clear();
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> removeAddress(addressId) async {
    loading = true;
    notifyListeners();

    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.removeAddress,
      params: {
        "address_id": addressId,
      },
      data: {},
    );
    if (response.statusCode == 200) {
      getAllAddress();
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> addAddress({
    String name = '',
    String address = '',
    String city = '',
    String pincode = '',
    String mobile = '',
    String email = '',
    int stateCode = 0,
    int distCode = 0,
  }) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response =
    await _apiClient.postRequestAPI(path: ApiUrls.addAddress, data: {
      "distno": userId,
      "name": name,
      "address": address,
      "city": city,
      "pincode": pincode,
      "mobile": mobile,
      "email": email,
      "state_code": stateCode,
      "dist_code": distCode,
    });
    if (response.statusCode == 200) {
      getAllAddress();
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> updateAddress({
    double id = 0,
    String name = '',
    String address = '',
    String city = '',
    String pincode = '',
    String mobile = '',
    String email = '',
    int stateCode = 0,
    int distCode = 0,
  }) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response =
    await _apiClient.postRequestAPI(path: ApiUrls.updateAddress, params: {
      "address_id": "${id.toInt()}"
    }, data: {
      "distno": userId,
      "name": name,
      "address": address,
      "city": city,
      "pincode": pincode,
      "mobile": mobile,
      "email": email,
      "state_code": stateCode,
      "dist_code": distCode,
    });
    if (response.statusCode == 200) {
      getAllAddress();
    }
    loading = false;
    notifyListeners();
    return response;
  }

  ///.............................................................................///

  ///order
  Future<ApiResponse> getAllOrders() async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    String formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    final response =
    await _apiClient.getRequestAPI(path: ApiUrls.getOrderList, params: {
      "distno": userId,
      "str_date": "01/01/2018",
      "end_date": formattedDate,
    });
    if (response.statusCode == 200) {
      orderListModel = List.castFrom(response.data.map((e) {
        return OrderListModel.fromJson(e);
      }).toList());
      print(orderListModel);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  updateProductReview({
    String comment = "",
    String name = "demo",
    int orderNo = 0,
    productId = 0,
    rating = 0,
  }) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    double numberDouble = double.parse(userId);

    // Convert the double to an integer
    int id = numberDouble.toInt();
    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.addProductReview,
      data: {
        "cust_id": id,
        "cust_name": "name",
        "order_no": orderNo,
        "product_id": productId,
        "rating_star": rating.toInt(),
        "product_comment": comment,
      },
    );
    if (response.statusCode == 200) {}
    loading = false;
    notifyListeners();
  }

  getProductReview({
    productId = 0,
  }) async {
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getProductReview,
      params: {
        "product_id": productId,
      },
    );
    if (response.statusCode == 200) {
      ratingReviewModel = RatingReviewModel.fromJson(response.data);
      if (kDebugMode) {
        print(response.data);
      }
    }
  }

  List<CartStockCheck> cartStockCheck = List.empty(growable: true);

  List<CartItem> _cartProducts = [];
  Map<int, double> _productStock = {}; // ✅ Stores (ProductID -> Stock Balance)

  List<CartItem> get cartProducts => _cartProducts;
  Map<int, double> get productStock => _productStock;

  // ✅ Update stock balance from API response
  void updateProductStock(int productId, double balance) {
    _productStock[productId] = balance;
    notifyListeners();
  }

  // ✅ Check if cart quantity is within stock availability
  bool isStockAvailable(int productId, int cartQuantity) {
    if (_productStock.containsKey(productId)) {
      return cartQuantity <= _productStock[productId]!;
    }
    return true; // Default: No limit if stock data not available
  }

  int _cartTotalQty = 0;

  void updateCartQty(int qty) {
    _cartTotalQty = qty;
    notifyListeners(); // This is important!
  }

  void removeItem(String productId) {
    cartProducts.removeWhere((item) => item.productId == productId);

    int newTotalQty = cartProducts.fold(0, (sum, item) => sum + item.quantity);

    updateCartQty(newTotalQty); // ✅ Calls notifyListeners even for 0
  }

  Future<void> fetchCartStockCheck(BuildContext context) async {
    loading = true;
    notifyListeners();

    var prefs = await SharedPreferences.getInstance();
    String? purchaseFrom = prefs.getString('purchaseFrom');
    if (purchaseFrom == null || purchaseFrom.isEmpty) {
      print("⚠️ Depo Code Missing! Defaulting to 10001");
      purchaseFrom = "10001";
    }

    List<int> productIds = cartProducts.map((e) => e.productId).toList();
    Map<int, double> fetchedStock = {};

    try {
      for (int productId in productIds) {
        print(
            "🔍 Checking Stock - Depo Code: $purchaseFrom, Product ID: $productId");

        final response = await _apiClient.getRequestAPI(
          path: ApiUrls.cartstockCheck,
          params: {
            "depo_code": purchaseFrom,
            "productid": productId.toString(),
            "package_id": "0"
          },
        );

        if (response.statusCode == 200) {
          CartStockCheck stockCheck = CartStockCheck.fromJson(response.data);
          fetchedStock[stockCheck.productid] = stockCheck.balance;
          print('✅ Stock updated for Product ID: ${stockCheck.productid}');
        } else {
          print(
              "⚠️ Unexpected Status Code: ${response.statusCode} for Product ID: $productId");
        }
      }

      // ✅ Update stock in provider state
      _productStock.addAll(fetchedStock);
    } catch (e) {
      print('❌ [ERROR] Failed to fetch stock: $e');
    }

    loading = false;
    notifyListeners();
  }
}