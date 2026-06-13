// import 'dart:convert';
// import 'package:crypto/crypto.dart';
// import 'package:dayjoyapp/HashService.dart';
// import 'package:dayjoyapp/screens/PAYMENT/place_order_detail_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:payu_checkoutpro_flutter/PayUConstantKeys.dart';
// import 'package:payu_checkoutpro_flutter/payu_checkoutpro_flutter.dart';
// import 'package:provider/provider.dart';
// import '../../constants/constant_variables.dart';
// import '../../model/address_model.dart';
// import '../../providers/loginProvider.dart';
// import '../../providers/shopping_provider.dart';
// import '../../routing/app_pages.dart';
// import '../../widgets/button.dart';
// import '../../widgets/error_utils.dart';
// import '../MY_ACCOUNT/address_screen.dart';
//
// class PayUParams {
//   static Map<String, dynamic> createPayUPaymentParams(
//       String transactionId,
//       String amount,
//       String firstName,
//       String email,
//       String phone,
//       String surl,
//       String furl) {
//     String hashString =
//         "${PayUTestCredentials.merchantKey}|$transactionId|$amount|Order Payment|$firstName|$email|||||||||||${PayUTestCredentials.saltKey}";
//
//     // 🔹 SHA512 Hash Generate करें
//     String hash = getSHA512Hash(hashString);
//     print("Print generate hash $hash");
//     var siParams = {
//       PayUSIParamsKeys.isFreeTrial: true,
//       PayUSIParamsKeys.billingAmount: '1', //Required
//       PayUSIParamsKeys.billingInterval: 1, //Required
//       PayUSIParamsKeys.paymentStartDate: '2023-04-20', //Required
//       PayUSIParamsKeys.paymentEndDate: '2023-04-30', //Required
//       PayUSIParamsKeys.billingCycle: //Required
//       'daily', //Can be any of 'daily','weekly','yearly','adhoc','once','monthly'
//       PayUSIParamsKeys.remarks: 'Test SI transaction',
//       PayUSIParamsKeys.billingCurrency: 'INR',
//       PayUSIParamsKeys.billingLimit: 'ON', //ON, BEFORE, AFTER
//       PayUSIParamsKeys.billingRule: 'MAX', //MAX, EXACT
//     };
//
//     var additionalParam = {
//       PayUAdditionalParamKeys.udf1: "udf1",
//       PayUAdditionalParamKeys.udf2: "udf2",
//       PayUAdditionalParamKeys.udf3: "udf3",
//       PayUAdditionalParamKeys.udf4: "udf4",
//       PayUAdditionalParamKeys.udf5: "udf5",
//       PayUAdditionalParamKeys.merchantAccessKey:
//       PayUTestCredentials.merchantAccessKey,
//       PayUAdditionalParamKeys.sourceId: PayUTestCredentials.sodexoSourceId,
//     };
//
//     var spitPaymentDetails = {
//       "type": "absolute",
//       "splitInfo": {
//         PayUTestCredentials.merchantKey: {
//           "aggregatorSubTxnId":
//           "1234567540099887766650091", //unique for each transaction
//           "aggregatorSubAmt": "1"
//         }
//       }
//     };
//
//     var payUPaymentParams = {
//       PayUPaymentParamKey.key: PayUTestCredentials.merchantKey,
//       PayUPaymentParamKey.amount: amount,
//       PayUPaymentParamKey.productInfo: "Order Payment",
//       PayUPaymentParamKey.firstName: firstName,
//       PayUPaymentParamKey.email: email,
//       PayUPaymentParamKey.phone: phone,
//       PayUPaymentParamKey.ios_surl: PayUTestCredentials.iosSurl,
//       PayUPaymentParamKey.ios_furl: PayUTestCredentials.iosFurl,
//       PayUPaymentParamKey.android_surl: PayUTestCredentials.androidSurl,
//       PayUPaymentParamKey.android_furl: PayUTestCredentials.androidFurl,
//       PayUPaymentParamKey.environment: "0", // 0 => Production, 1 => Test
//       PayUPaymentParamKey.transactionId: transactionId,
//       PayUPaymentParamKey.additionalParam: additionalParam,
//       PayUPaymentParamKey.userCredential:
//       "${PayUTestCredentials.merchantKey}:$email", // ✅ Fix applied
//       PayUPaymentParamKey.splitPaymentDetails: json.encode(spitPaymentDetails),
//       PayUPaymentParamKey.enableNativeOTP: true,
//       PayUPaymentParamKey.userToken:
//       "", //Pass a unique token to fetch offers. - Optional
//       "hash": hash, // ✅ इसे यहाँ सेट करें
//     };
//     return payUPaymentParams;
//   }
//
//   static Map generateHash(Map response) {
//     var hashName = response[PayUHashConstantsKeys.hashName];
//     var hashStringWithoutSalt = response[PayUHashConstantsKeys.hashString];
//     var hashType = response[PayUHashConstantsKeys.hashType];
//     var postSalt = response[PayUHashConstantsKeys.postSalt];
//
//     var hash = "";
//
//     if (hashType == PayUHashConstantsKeys.hashVersionV2) {
//       hash = getHmacSHA256Hash(hashStringWithoutSalt, HashService.merchantSalt);
//     } else if (hashName == PayUHashConstantsKeys.mcpLookup) {
//       hash =
//           getHmacSHA1Hash(hashStringWithoutSalt, HashService.merchantSecretKey);
//     } else {
//       var hashDataWithSalt = hashStringWithoutSalt + HashService.merchantSalt;
//       if (postSalt != null) {
//         hashDataWithSalt = hashDataWithSalt + postSalt;
//       }
//       hash = getSHA512Hash(hashDataWithSalt);
//     }
//     //Don't use this method, get the hash from your backend.
//     var finalHash = {hashName: hash};
//     return finalHash;
//   }
//
//   static String getSHA512Hash(String hashData) {
//     var bytes = utf8.encode(hashData); // data being hashed
//     var hash = sha512.convert(bytes);
//     return hash.toString();
//   }
//
//   static String getHmacSHA256Hash(String hashData, String salt) {
//     var key = utf8.encode(salt);
//     var bytes = utf8.encode(hashData);
//     final hmacSha256 = Hmac(sha256, key).convert(bytes).bytes;
//     final hmacBase64 = base64Encode(hmacSha256);
//     return hmacBase64;
//   }
//
//   static String getHmacSHA1Hash(String hashData, String salt) {
//     var key = utf8.encode(salt);
//     var bytes = utf8.encode(hashData);
//     var hmacSha1 = Hmac(sha1, key); // HMAC-SHA1
//     var hash = hmacSha1.convert(bytes);
//     return hash.toString();
//   }
//
//   static Map createPayUConfigParams(DateTime deliveryDate) {
//     var formattedDate =
//         "${deliveryDate.day} ${_getMonthName(deliveryDate.month)} ${deliveryDate.year}";
//
//     var paymentModesOrder = [
//       {"Wallets": "PHONEPE"},
//       {"UPI": "TEZ"},
//       {"Wallets": ""},
//       {"EMI": ""},
//       {"NetBanking": ""},
//     ];
//
//     var cartDetails = [
//       {"GST": "5%"},
//       {"Delivery Date": formattedDate},
//       {"Status": "In Progress"}
//     ];
//
//     var enforcePaymentList = [
//       {"payment_type": "CARD", "enforce_ibiboCode": "UTIBENCC"},
//     ];
//
//     var customNotes = [
//       {
//         "custom_note": "Its Common custom note for testing purpose",
//         "custom_note_category": [
//           PayUPaymentTypeKeys.emi,
//           PayUPaymentTypeKeys.card
//         ]
//       },
//       {
//         "custom_note": "Payment options custom note",
//         "custom_note_category": null
//       }
//     ];
//
//     var payUCheckoutProConfig = {
//       PayUCheckoutProConfigKeys.primaryColor: "#4994EC",
//       PayUCheckoutProConfigKeys.secondaryColor: "#FFFFFF",
//       PayUCheckoutProConfigKeys.merchantName: "PayU",
//       PayUCheckoutProConfigKeys.merchantLogo: "logo",
//       PayUCheckoutProConfigKeys.showExitConfirmationOnCheckoutScreen: true,
//       PayUCheckoutProConfigKeys.showExitConfirmationOnPaymentScreen: true,
//       PayUCheckoutProConfigKeys.cartDetails: cartDetails,
//       PayUCheckoutProConfigKeys.paymentModesOrder: paymentModesOrder,
//       PayUCheckoutProConfigKeys.merchantResponseTimeout: 30000,
//       PayUCheckoutProConfigKeys.customNotes: customNotes,
//       PayUCheckoutProConfigKeys.autoSelectOtp: true,
//       PayUCheckoutProConfigKeys.waitingTime: 30000,
//       PayUCheckoutProConfigKeys.autoApprove: true,
//       PayUCheckoutProConfigKeys.merchantSMSPermission: true,
//       PayUCheckoutProConfigKeys.showCbToolbar: true,
//     };
//     return payUCheckoutProConfig;
//   }
//
//   static String _getMonthName(int month) {
//     List<String> monthNames = [
//       "Jan",
//       "Feb",
//       "Mar",
//       "Apr",
//       "May",
//       "Jun",
//       "Jul",
//       "Aug",
//       "Sep",
//       "Oct",
//       "Nov",
//       "Dec"
//     ];
//     return monthNames[month - 1];
//   }
// }
//
// class PayUTestCredentials {
//   static const merchantKey = "h9zbzR";
//   static const saltKey =
//       "MIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQDaQ0nm7TElHO9JAFy/3zQOehnNf+CdFNpnigqXOD6fml2swAtoZxe7dudGpYPicTru7WAi5WVkrZAnN6osqXq9cSvr27Sk5Dx7aQ4j6rz7pzHPfasbf46ANMaxOspKNuB+gV39+WBD81btcfcC/Fyn4CRLpJA5CC/vkGJ5k9c2lJlyETq7x3QrHajbFytIQYL4kmaUW/B1hMLb0DH28tvkX3uHoHnDXFuiig0TqUyXOa7jop5Fr8pN7rlBHeafTkq53ROzLujqN81LG4/bcruB6DSTjziUdbhpukHoYNijToHzk0Jwulji3xDRhQ18oZYASJC374dXht4Y5geXGxfFAgMBAAECggEAKyRFxUl4/1b6zTkvHBXoWjw0QXRXV3U5vmGAumc5qZ5/iZfkKVzHShy0ljg9G1M6TOPKrtsc8YuFBNtx3aYaRrvJ7LLewAEFG3emfd72P9/KbrLuUV8jMaA87ecq+QRj112G0J6sMoI02nY+Vu6++cfKJNGAWGWP5BBsBo/8aCMVutAmE8F68jeVzhVhlOn2yWIvYVnTlOb5bOBM7/JlMNdxQY1jzvhgdrZOf7Hxs9XEkk0aPnoWptM+/Pj13iQbTuj7FNr7wXF10GaywjJ/34eb1FRz+E9OatlhBvrTfJrAmlPS9DwBzXTpMk6snMP8l3b7j4v1+12ApeKPrlqYeQKBgQD0GD26E1bVmLbiEjlBR6INvh/7sGqm8kbGCRcjk9cbWgjkDej0gKFSqdXYz81UMDUcEd0X/i/A6iglL/xNIpgmwdPGX/lmGBBdN6fcCGgfxT7RAoxs3HCA3HEfcPL2Jp5C9nHDZ0YygzXjzY/S+MJfZE8IImaqRFKf7t+Qu/DtgwKBgQDk6IMNfEzBwTAdHNU5rY0p/JJq0g258gSrrq6V/Z9s17bzT4gQdW/UxxXifSk2igwJHWNp/PNOqHijyxhLca9GLU9Csjl9rJ8Ns8ro95OjZ3UIG6g9Qe+A8h3bl5DGjfS31VI+fggrFnKKROYw6/exESI5NWGLyVfQiQ7F4xBrFwKBgFsx91XexdF1hdY+or996NCjmMVq6t3GpKR2Xvu+z137rFivzboTmLIOm8OuF3N9s0nybpz5LZQwp6EFJYkYBKpuPhXeY4o+MVbyZTdyuJwuEEL8ZcSCM1Ihie4KP+uxD+3Kr0QnAHX8yZR7h2F16QDEtDZAzASPFCOGlmY3oVLLAoGACyReLKveOJgktWYP4uzVsDOBFP4AeQqUu56XFOnxdqTRXOqEHvj4Zo0CPbIF7Yeuqkrp6eDMHwoIRUC/f/yaoXnXH9H5Bmr+mvYjbE+QuiVxBuIBwGmTNN2UInowK9oBDWmuxSfxUdeX368W3U6/EblZxxsYEmvMgHQLagpxZCUCgYAxnunKpVlKWgJTg6HzK0w7Pg4BCGVpZbFarFmsk7EoHwI5JtNrKl1VUJe7Mg6lyNCSxi46Vd+5zreOmcljWUoUPqgLaecSNFqGaDwG0l2XgcQATSXYxc8gE+7aVZ7TJLKO7QR1T74BHzGPyF2VbhJdIAK/uuIAOsinQnW1xldfaQ=="; // ✅ Salt Key Added
//
//   // static const saltKey = "DurY2ROc4WwpGv3vDXZ9nmK1ju82Dcjf";
//   static const iosSurl = "https://example.com/success";
//   static const iosFurl = "https://example.com/failure";
//   static const androidSurl = "https://cbjs.payu.in/sdk/success";
//   static const androidFurl = "https://cbjs.payu.in/sdk/failure";
//   static const merchantAccessKey = "your_merchant_access_key";
//   static const sodexoSourceId = "your_sodexo_source_id";
// }
//
// class PayUScreenQuickBUY extends StatefulWidget {
//   const PayUScreenQuickBUY({Key? key}) : super(key: key);
//
//   @override
//   _PayUScreenQuickBUYState createState() => _PayUScreenQuickBUYState();
// }
//
// class _PayUScreenQuickBUYState extends State<PayUScreenQuickBUY>
//     implements PayUCheckoutProProtocol {
//   late PayUCheckoutProFlutter _checkoutPro;
//   int _currentIndex = 0;
//   List<String> title = ['Billing Address', 'Order Details', 'Payment'];
//
//   @override
//   void initState() {
//     super.initState();
//     _checkoutPro = PayUCheckoutProFlutter(this);
//   }
//
//   void startPgTransaction() async {
//     try {
//       debugPrint("🚀 Starting Payment Transaction...");
//
//       String transactionId = context.read<ShoppingProvider>().currentOrderNo;
//       if (transactionId.isEmpty) {
//         transactionId = DateTime.now().millisecondsSinceEpoch.toString();
//       }
//       debugPrint("🆔 Transaction ID: $transactionId");
//
//       // String amount =
//       // context.read<ShoppingProvider>().cartTotalAmount.toString();
//       // debugPrint("💰 Amount: $amount");
//       String amount =
//      '1';
//
//       String firstName =
//           context.read<LoginProvider>().userModel?.name ?? "User";
//       String email =
//           context.read<LoginProvider>().userModel?.email ?? "user@example.com";
//       String phone =
//           context.read<LoginProvider>().userModel?.mobile ?? "9999999999";
//
//       debugPrint("👤 User Details:");
//       debugPrint("   - Name: $firstName");
//       debugPrint("   - Email: $email");
//       debugPrint("   - Phone: $phone");
//
//       String surl = PayUTestCredentials.androidSurl;
//       String furl = PayUTestCredentials.androidFurl;
//
//       debugPrint("🔗 Success URL: $surl");
//       debugPrint("🔗 Failure URL: $furl");
//
//       // 🔹 PayU Parameters
//       var paymentParams = PayUParams.createPayUPaymentParams(
//           transactionId, amount, firstName, email, phone, surl, furl);
//       debugPrint("📜 Payment Params: ${jsonEncode(paymentParams)}");
//       DateTime deliveryDate =
//       DateTime.now().add(Duration(days: 5)); // 5 दिन बाद की डेट
//
//       // 🔹 PayU Config Parameters
//       var configParams = PayUParams.createPayUConfigParams(deliveryDate);
//       debugPrint("⚙️ Config Params: ${jsonEncode(configParams)}");
//
//       // 🔹 Open Checkout Screen
//       var response = await _checkoutPro.openCheckoutScreen(
//         payUPaymentParams: paymentParams,
//         payUCheckoutProConfig: configParams,
//       );
//
//       debugPrint("✅ Payment Response Received: ${jsonEncode(response)}");
//       handlePaymentResponse(response);
//     } catch (error) {
//       debugPrint("❌ Payment Error: $error");
//       handleError(error);
//     }
//   }
//
//   void handlePaymentResponse(dynamic response) {
//     debugPrint("🎉 Payment Successful! Response: ${jsonEncode(response)}");
//     showAlertDialog(context, "Payment Success", response.toString());
//   }
//
//   void handleError(dynamic error) {
//     debugPrint("⚠️ Payment Failed! Error: $error");
//     showAlertDialog(context, "Payment Failed", error.toString());
//   }
//
//   void showAlertDialog(BuildContext context, String title, String content) {
//     showDialog(
//       context: context,
//       builder: (BuildContext dialogContext) {
//         // ✅ सही context पास करें
//         return AlertDialog(
//           title: Text(title),
//           content: SingleChildScrollView(
//             scrollDirection: Axis.vertical,
//             child: Text(content),
//           ),
//           actions: [
//             TextButton(
//               child: const Text("OK"),
//               onPressed: () {
//                 Navigator.of(dialogContext, rootNavigator: true)
//                     .pop(); // ✅ सही से डायलॉग बंद होगा
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   generateHash(Map response) {
//     debugPrint("🔑 Generating Hash...");
//     debugPrint("📜 Hash Request: ${jsonEncode(response)}");
//
//     Map hashResponse = PayUParams.generateHash(response);
//
//     debugPrint("✅ Generated Hash: ${jsonEncode(hashResponse)}");
//
//     _checkoutPro.hashGenerated(hash: hashResponse);
//   }
//
// // 🔹 Payment Callbacks
//   @override
//   onPaymentSuccess(dynamic response) {
//     debugPrint("🎯 Payment Success Callback Triggered!");
//     debugPrint("✅ Success Response: ${jsonEncode(response)}");
//     showAlertDialog(context, "onPaymentSuccess", response.toString());
//   }
//
//   @override
//   onPaymentFailure(dynamic response) {
//     debugPrint("🚨 Payment Failure Callback Triggered!");
//     debugPrint("❌ Failure Response: ${jsonEncode(response)}");
//     showAlertDialog(context, "onPaymentFailure", response.toString());
//   }
//
//   @override
//   onPaymentCancel(Map<dynamic, dynamic>? response) {
//     debugPrint("🚫 Payment Cancelled by User!");
//     debugPrint("❌ Cancel Response: ${jsonEncode(response)}");
//     showAlertDialog(context, "Payment Cancelled", response.toString());
//   }
//
//   @override
//   onError(Map? response) {
//     showAlertDialog(context, "onError", response.toString());
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<ShoppingProvider>(context);
//     var loginProvider = Provider.of<LoginProvider>(context);
//     var address = provider.addressModel;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(title[_currentIndex]),
//         actions: [
//           if (_currentIndex == 0)
//             IconButton(
//               onPressed: () {
//                 context.pushNamed(AppPages.AddNewAddressScreen, pathParameters: {
//                   "edit": "add",
//                   "model": ErrorUtils.convertJsonToBase64(AddressModel().toJson())
//                 });
//               },
//               icon: const Icon(Icons.add_circle_outline_rounded),
//             ),
//         ],
//       ),
//       body: [
//         AddressScreen(isShowAppBar: false),
//         PlaceOrderDetailScreen(),
//       ][_currentIndex],
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//
//       // ✅ Distributor के लिए दोनों बटन, Customer के लिए केवल "Online Payment"
//       floatingActionButton: address.isNotEmpty
//           ? Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: CustomElevatedBtn(
//                 onPressed: () {
//                   if (_currentIndex < 1) {
//                     setState(() => _currentIndex++);
//                   } else {
//                     DateTime deliveryDate =
//                     DateTime.now().add(Duration(days: 5));
//
//                     String transactionId =
//                     DateTime.now().millisecondsSinceEpoch.toString();
//                     // String amount =
//                     // context.read<ShoppingProvider>().cartTotalAmount.toString();
//
//                     String amount = '1';
//
//                     String firstName =
//                         context.read<LoginProvider>().userModel?.name ?? "User";
//                     String email =
//                         context.read<LoginProvider>().userModel?.email ?? "user@example.com";
//                     String phone =
//                         context.read<LoginProvider>().userModel?.mobile ?? "9999999999";
//                     String surl = PayUTestCredentials.androidSurl;
//                     String furl = PayUTestCredentials.androidFurl;
//
//                     _checkoutPro.openCheckoutScreen(
//                       payUPaymentParams: PayUParams.createPayUPaymentParams(
//                           transactionId,
//                           amount,
//                           firstName,
//                           email,
//                           phone,
//                           surl,
//                           furl),
//                       payUCheckoutProConfig:
//                       PayUParams.createPayUConfigParams(deliveryDate),
//                     );
//                   }
//                 },
//                 text: 'Online Payment',
//               ),
//             ),
//
//             const SizedBox(height: 16), // बटनों के बीच स्पेस
//
//
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: CustomElevatedBtn(
//                   onPressed: () { // ✅ सही किया गया
//                     context.push(AppPages.purchaseAccountPaymentMethod); // ✅ Try this
//                   },
//                   text: 'Purchase Account',
//                 ),
//               ),
//
//           ],
//         ),
//       )
//           : SizedBox(),
//     );
//   }
//
// }
///

import 'dart:convert';
import 'package:crypto/crypto.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hoprise/HashService.dart';
import 'package:hoprise/screens/PAYMENT/place_order_detail_screen.dart';
import 'package:payu_checkoutpro_flutter/PayUConstantKeys.dart';
import 'package:payu_checkoutpro_flutter/payu_checkoutpro_flutter.dart';
import 'package:provider/provider.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../constants/constant_variables.dart';
import '../../constants/razorpay_credentials.dart';
import '../../model/address_model.dart';
import '../../providers/loginProvider.dart';
import '../../providers/shopping_provider.dart';
import '../../routing/app_pages.dart';
import '../../widgets/button.dart';
import '../../widgets/error_utils.dart';
import '../Distributor/my_order_screen/successful_screen_quickbuy.dart';
import '../MY_ACCOUNT/address_screen.dart';

class PayUParams {
  static Map<String, dynamic> createPayUPaymentParams(
      String transactionId,
      String amount,
      String firstName,
      String email,
      String phone,
      String surl,
      String furl) {
    // String hashString =
    //     "${PayUTestCredentials.merchantKey}|$transactionId|$amount|Order Payment|$firstName|$email|||||||||||${PayUTestCredentials.saltKey}";
    String hashString =
        "${PayUTestCredentials.merchantKey}|$transactionId|$amount|Order Payment|$firstName|$email|||||||||||${PayUTestCredentials.saltKey}";
    String hash = getSHA512Hash(hashString);
    // 🔹 SHA512 Hash Generate करें
    // String hash = getSHA512Hash(hashString);
    print("Print generate hash $hash");
    var siParams = {
      PayUSIParamsKeys.isFreeTrial: true,
      PayUSIParamsKeys.billingAmount: '1', //Required
      PayUSIParamsKeys.billingInterval: 1, //Required
      PayUSIParamsKeys.paymentStartDate: '2023-04-20', //Required
      PayUSIParamsKeys.paymentEndDate: '2023-04-30', //Required
      PayUSIParamsKeys.billingCycle: //Required
      'daily', //Can be any of 'daily','weekly','yearly','adhoc','once','monthly'
      PayUSIParamsKeys.remarks: 'Test SI transaction',
      PayUSIParamsKeys.billingCurrency: 'INR',
      PayUSIParamsKeys.billingLimit: 'ON', //ON, BEFORE, AFTER
      PayUSIParamsKeys.billingRule: 'MAX', //MAX, EXACT
    };

    var additionalParam = {
      PayUAdditionalParamKeys.udf1: "udf1",
      PayUAdditionalParamKeys.udf2: "udf2",
      PayUAdditionalParamKeys.udf3: "udf3",
      PayUAdditionalParamKeys.udf4: "udf4",
      PayUAdditionalParamKeys.udf5: "udf5",
      PayUAdditionalParamKeys.merchantAccessKey:
      PayUTestCredentials.merchantAccessKey,
      PayUAdditionalParamKeys.sourceId: PayUTestCredentials.sodexoSourceId,
    };

    var spitPaymentDetails = {
      "type": "absolute", // या 'percentage' अगर आप percentage based split चाहते हैं
      "splitInfo": {
        PayUTestCredentials.merchantKey: {
          "aggregatorSubTxnId": transactionId, // ✅ हर transaction के लिए unique होना चाहिए
          "aggregatorSubAmt": amount,          // ✅ पूरा amount या जितना देना है उतना
        }
      }
    };


    var payUPaymentParams = {
      PayUPaymentParamKey.key: PayUTestCredentials.merchantKey,
      PayUPaymentParamKey.amount: amount,
      PayUPaymentParamKey.productInfo: "Order Payment",
      PayUPaymentParamKey.firstName: firstName,
      PayUPaymentParamKey.email: email,
      PayUPaymentParamKey.phone: phone,
      PayUPaymentParamKey.ios_surl: PayUTestCredentials.iosSurl,
      PayUPaymentParamKey.ios_furl: PayUTestCredentials.iosFurl,
      PayUPaymentParamKey.android_surl: PayUTestCredentials.androidSurl,
      PayUPaymentParamKey.android_furl: PayUTestCredentials.androidFurl,
      PayUPaymentParamKey.environment: "0", // 0 => Production, 1 => Test
      PayUPaymentParamKey.transactionId: transactionId,
      PayUPaymentParamKey.additionalParam: additionalParam,
      PayUPaymentParamKey.userCredential: "${PayUTestCredentials.merchantKey}:$email",
      // ❌ Don't send this field if aggregator is not enabled
      // PayUPaymentParamKey.splitPaymentDetails: json.encode(spitPaymentDetails),
      PayUPaymentParamKey.enableNativeOTP: true,
      PayUPaymentParamKey.userToken: "", // Optional
      "hash": hash,
    };

    return payUPaymentParams;
  }

  static Map generateHash(Map response) {
    var hashName = response[PayUHashConstantsKeys.hashName];
    var hashStringWithoutSalt = response[PayUHashConstantsKeys.hashString];
    var hashType = response[PayUHashConstantsKeys.hashType];
    var postSalt = response[PayUHashConstantsKeys.postSalt];

    var hash = "";

    if (hashType == PayUHashConstantsKeys.hashVersionV2) {
      hash = getHmacSHA256Hash(hashStringWithoutSalt, HashService.merchantSalt);
    } else if (hashName == PayUHashConstantsKeys.mcpLookup) {
      hash =
          getHmacSHA1Hash(hashStringWithoutSalt, HashService.merchantSecretKey);
    } else {
      var hashDataWithSalt = hashStringWithoutSalt + HashService.merchantSalt;
      if (postSalt != null) {
        hashDataWithSalt = hashDataWithSalt + postSalt;
      }
      hash = getSHA512Hash(hashDataWithSalt);
    }
    //Don't use this method, get the hash from your backend.
    var finalHash = {hashName: hash};
    return finalHash;
  }

  static String getSHA512Hash(String hashData) {
    var bytes = utf8.encode(hashData); // data being hashed
    var hash = sha512.convert(bytes);
    return hash.toString();
  }

  static String getHmacSHA256Hash(String hashData, String salt) {
    var key = utf8.encode(salt);
    var bytes = utf8.encode(hashData);
    final hmacSha256 = Hmac(sha256, key).convert(bytes).bytes;
    final hmacBase64 = base64Encode(hmacSha256);
    return hmacBase64;
  }

  static String getHmacSHA1Hash(String hashData, String salt) {
    var key = utf8.encode(salt);
    var bytes = utf8.encode(hashData);
    var hmacSha1 = Hmac(sha1, key); // HMAC-SHA1
    var hash = hmacSha1.convert(bytes);
    return hash.toString();
  }

  static Map createPayUConfigParams(DateTime deliveryDate) {
    var formattedDate =
        "${deliveryDate.day} ${_getMonthName(deliveryDate.month)} ${deliveryDate.year}";

    var paymentModesOrder = [
      {"Wallets": "PHONEPE"},
      {"UPI": "TEZ"},
      {"Wallets": ""},
      {"EMI": ""},
      {"NetBanking": ""},
    ];

    var cartDetails = [
      {"GST": "5%"},
      {"Delivery Date": formattedDate},
      {"Status": "In Progress"}
    ];

    var enforcePaymentList = [
      {"payment_type": "CARD", "enforce_ibiboCode": "UTIBENCC"},
    ];

    var customNotes = [
      {
        "custom_note": "Its Common custom note for testing purpose",
        "custom_note_category": [
          PayUPaymentTypeKeys.emi,
          PayUPaymentTypeKeys.card
        ]
      },
      {
        "custom_note": "Payment options custom note",
        "custom_note_category": null
      }
    ];

    var payUCheckoutProConfig = {
      PayUCheckoutProConfigKeys.primaryColor: "#4994EC",
      PayUCheckoutProConfigKeys.secondaryColor: "#FFFFFF",
      PayUCheckoutProConfigKeys.merchantName: "PayU",
      PayUCheckoutProConfigKeys.merchantLogo: "logo",
      PayUCheckoutProConfigKeys.showExitConfirmationOnCheckoutScreen: true,
      PayUCheckoutProConfigKeys.showExitConfirmationOnPaymentScreen: true,
      PayUCheckoutProConfigKeys.cartDetails: cartDetails,
      PayUCheckoutProConfigKeys.paymentModesOrder: paymentModesOrder,
      PayUCheckoutProConfigKeys.merchantResponseTimeout: 30000,
      PayUCheckoutProConfigKeys.customNotes: customNotes,
      PayUCheckoutProConfigKeys.autoSelectOtp: true,
      PayUCheckoutProConfigKeys.waitingTime: 30000,
      PayUCheckoutProConfigKeys.autoApprove: true,
      PayUCheckoutProConfigKeys.merchantSMSPermission: true,
      PayUCheckoutProConfigKeys.showCbToolbar: true,
    };
    return payUCheckoutProConfig;
  }

  static String _getMonthName(int month) {
    List<String> monthNames = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];
    return monthNames[month - 1];
  }
}

class PayUTestCredentials {
  static const merchantKey = "h9zbzR";
  static const saltKey =
      "MIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQDaQ0nm7TElHO9JAFy/3zQOehnNf+CdFNpnigqXOD6fml2swAtoZxe7dudGpYPicTru7WAi5WVkrZAnN6osqXq9cSvr27Sk5Dx7aQ4j6rz7pzHPfasbf46ANMaxOspKNuB+gV39+WBD81btcfcC/Fyn4CRLpJA5CC/vkGJ5k9c2lJlyETq7x3QrHajbFytIQYL4kmaUW/B1hMLb0DH28tvkX3uHoHnDXFuiig0TqUyXOa7jop5Fr8pN7rlBHeafTkq53ROzLujqN81LG4/bcruB6DSTjziUdbhpukHoYNijToHzk0Jwulji3xDRhQ18oZYASJC374dXht4Y5geXGxfFAgMBAAECggEAKyRFxUl4/1b6zTkvHBXoWjw0QXRXV3U5vmGAumc5qZ5/iZfkKVzHShy0ljg9G1M6TOPKrtsc8YuFBNtx3aYaRrvJ7LLewAEFG3emfd72P9/KbrLuUV8jMaA87ecq+QRj112G0J6sMoI02nY+Vu6++cfKJNGAWGWP5BBsBo/8aCMVutAmE8F68jeVzhVhlOn2yWIvYVnTlOb5bOBM7/JlMNdxQY1jzvhgdrZOf7Hxs9XEkk0aPnoWptM+/Pj13iQbTuj7FNr7wXF10GaywjJ/34eb1FRz+E9OatlhBvrTfJrAmlPS9DwBzXTpMk6snMP8l3b7j4v1+12ApeKPrlqYeQKBgQD0GD26E1bVmLbiEjlBR6INvh/7sGqm8kbGCRcjk9cbWgjkDej0gKFSqdXYz81UMDUcEd0X/i/A6iglL/xNIpgmwdPGX/lmGBBdN6fcCGgfxT7RAoxs3HCA3HEfcPL2Jp5C9nHDZ0YygzXjzY/S+MJfZE8IImaqRFKf7t+Qu/DtgwKBgQDk6IMNfEzBwTAdHNU5rY0p/JJq0g258gSrrq6V/Z9s17bzT4gQdW/UxxXifSk2igwJHWNp/PNOqHijyxhLca9GLU9Csjl9rJ8Ns8ro95OjZ3UIG6g9Qe+A8h3bl5DGjfS31VI+fggrFnKKROYw6/exESI5NWGLyVfQiQ7F4xBrFwKBgFsx91XexdF1hdY+or996NCjmMVq6t3GpKR2Xvu+z137rFivzboTmLIOm8OuF3N9s0nybpz5LZQwp6EFJYkYBKpuPhXeY4o+MVbyZTdyuJwuEEL8ZcSCM1Ihie4KP+uxD+3Kr0QnAHX8yZR7h2F16QDEtDZAzASPFCOGlmY3oVLLAoGACyReLKveOJgktWYP4uzVsDOBFP4AeQqUu56XFOnxdqTRXOqEHvj4Zo0CPbIF7Yeuqkrp6eDMHwoIRUC/f/yaoXnXH9H5Bmr+mvYjbE+QuiVxBuIBwGmTNN2UInowK9oBDWmuxSfxUdeX368W3U6/EblZxxsYEmvMgHQLagpxZCUCgYAxnunKpVlKWgJTg6HzK0w7Pg4BCGVpZbFarFmsk7EoHwI5JtNrKl1VUJe7Mg6lyNCSxi46Vd+5zreOmcljWUoUPqgLaecSNFqGaDwG0l2XgcQATSXYxc8gE+7aVZ7TJLKO7QR1T74BHzGPyF2VbhJdIAK/uuIAOsinQnW1xldfaQ=="; // ✅ Salt Key Added
  // static const saltKey = "6hnptp2rI9oKGV1cenHU3wojJPtQvQSJ";
  // static const merchantKey = "oPZyyB";
  // static const saltKey = "DurY2ROc4WwpGv3vDXZ9nmK1ju82Dcjf";
  static const iosSurl = "https://example.com/success";
  static const iosFurl = "https://example.com/failure";
  static const androidSurl = "https://cbjs.payu.in/sdk/success";
  static const androidFurl = "https://cbjs.payu.in/sdk/failure";
  static const merchantAccessKey = "your_merchant_access_key";
  static const sodexoSourceId = "your_sodexo_source_id";
}

class PayUScreenQuickBUY extends StatefulWidget {
  const PayUScreenQuickBUY({Key? key}) : super(key: key);

  @override
  _PayUScreenQuickBUYState createState() => _PayUScreenQuickBUYState();
}

// class _PayUScreenQuickBUYState extends State<PayUScreenQuickBUY>
//     implements PayUCheckoutProProtocol {
//   late PayUCheckoutProFlutter _checkoutPro;
//   int _currentIndex = 0;
//   List<String> title = ['Billing Address', 'Order Details', 'Payment'];
//
//   @override
//   void initState() {
//     super.initState();
//     _checkoutPro = PayUCheckoutProFlutter(this);
//   }
//
//   void startPgTransaction() async {
//     try {
//       debugPrint("🚀 Starting Payment Transaction...");
//
//       String transactionId = context.read<ShoppingProvider>().currentOrderNo;
//       if (transactionId.isEmpty) {
//         transactionId = DateTime.now().millisecondsSinceEpoch.toString();
//       }
//       debugPrint("🆔 Transaction ID: $transactionId");
//
//       String amount = '1';
//       String firstName = context.read<LoginProvider>().userModel?.name ?? "User";
//       String email = context.read<LoginProvider>().userModel?.email ?? "user@example.com";
//       String phone = context.read<LoginProvider>().userModel?.mobile ?? "9999999999";
//       debugPrint("👤 User Details:");
//       debugPrint("   - Name: $firstName");
//       debugPrint("   - Email: $email");
//       debugPrint("   - Phone: $phone");
//
//       String surl = PayUTestCredentials.androidSurl;
//       String furl = PayUTestCredentials.androidFurl;
//       debugPrint("🔗 Success URL: $surl");
//       debugPrint("🔗 Failure URL: $furl");
//       var paymentParams = PayUParams.createPayUPaymentParams(
//           transactionId, amount, firstName, email, phone, surl, furl);
//
//       DateTime deliveryDate = DateTime.now().add(const Duration(days: 5));
//       var configParams = PayUParams.createPayUConfigParams(deliveryDate);
//       debugPrint("⚙ Config Params: ${jsonEncode(configParams)}");
//       var response = await _checkoutPro.openCheckoutScreen(
//         payUPaymentParams: paymentParams,
//         payUCheckoutProConfig: configParams,
//       );
//
//       handlePaymentResponse(response);
//     } catch (error) {
//       handleError(error);
//     }
//   }
//
//   void handlePaymentResponse(dynamic response) {
//     showAlertDialog(context, "Payment Success", response.toString());
//   }
//
//   void handleError(dynamic error) {
//     showAlertDialog(context, "Payment Failed", error.toString());
//   }
//
//   void showAlertDialog(BuildContext context, String title, String content) {
//     showDialog(
//       context: context,
//       builder: (BuildContext dialogContext) {
//         return AlertDialog(
//           title: Text(title),
//           content: SingleChildScrollView(
//             child: Text(content),
//           ),
//           actions: [
//             TextButton(
//               child: const Text("OK"),
//               onPressed: () {
//                 Navigator.of(dialogContext, rootNavigator: true).pop();
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   generateHash(Map response) {
//     Map hashResponse = PayUParams.generateHash(response);
//     _checkoutPro.hashGenerated(hash: hashResponse);
//   }
//
//   @override
//   onPaymentSuccess(dynamic response) {
//     showAlertDialog(context, "Success", "Payment Successful");
//   }
//
//
//   @override
//   onPaymentFailure(dynamic response) {
//     showAlertDialog(context, "onPaymentFailure",  "The payment process was Failure by the user.");
//   }
//
//   @override
//   void onPaymentCancel(Map<dynamic, dynamic>? response) {
//     debugPrint("🚫 Payment was cancelled by the user.");
//     if (response != null) {
//       debugPrint("❌ Cancel Response: ${jsonEncode(response)}");
//     } else {
//       debugPrint("❌ Cancel Response: No additional data received.");
//     }
//
//     showAlertDialog(context, "Payment Cancelled", "The payment process was cancelled by the user.");
//   }
//
//
//   @override
//   onError(Map? response) {
//     showAlertDialog(context, "Payment Failed", "The payment process failed. Please try again.");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<ShoppingProvider>(context);
//     var loginProvider = Provider.of<LoginProvider>(context);
//     var address = provider.addressModel;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(title[_currentIndex]),
//         actions: [
//           if (_currentIndex == 0)
//             IconButton(
//               onPressed: () {
//                 context.pushNamed(AppPages.AddNewAddressScreen, pathParameters: {
//                   "edit": "add",
//                   "model": ErrorUtils.convertJsonToBase64(AddressModel().toJson())
//                 });
//               },
//               icon: const Icon(Icons.add_circle_outline_rounded),
//             ),
//         ],
//       ),
//
//       body: SafeArea(
//         child: IndexedStack(
//           index: _currentIndex,
//           children: [
//             AddressScreen(isShowAppBar: false),
//             PlaceOrderDetailScreen(),
//             const SizedBox.shrink(), // Jab Payment Screen dikhani ho future mein
//           ],
//         ),
//       ),
//
//       bottomNavigationBar: address.isNotEmpty
//           ? Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//
//             // SizedBox(
//             //   width: double.infinity,
//             //   height: 50,
//             //   child: CustomElevatedBtn(
//             //     onPressed: () {
//             //       if (_currentIndex < 1) {
//             //         setState(() => _currentIndex++);
//             //       } else {
//             //         DateTime deliveryDate = DateTime.now().add(Duration(days: 5));
//             //         String transactionId = DateTime.now().millisecondsSinceEpoch.toString();
//             //         // String amount =
//             //         // context.read<ShoppingProvider>().cartTotalAmount.toString();
//             //
//             //         double baseAmount = context.read<ShoppingProvider>().cartTotalAmount;
//             //         double finalAmount = double.parse((baseAmount * 1.0245).toStringAsFixed(2));
//             //         String amount = finalAmount.toString();
//             //
//             //         String firstName = context.read<LoginProvider>().userModel?.name ?? "User";
//             //         String email = context.read<LoginProvider>().userModel?.email ?? "user@example.com";
//             //         String phone = context.read<LoginProvider>().userModel?.mobile ?? "9999999999";
//             //         String surl = PayUTestCredentials.androidSurl;
//             //         String furl = PayUTestCredentials.androidFurl;
//             //
//             //         _checkoutPro.openCheckoutScreen(
//             //           payUPaymentParams: PayUParams.createPayUPaymentParams(
//             //             transactionId,
//             //             amount,
//             //             firstName,
//             //             email,
//             //             phone,
//             //             surl,
//             //             furl,
//             //           ),
//             //           payUCheckoutProConfig: PayUParams.createPayUConfigParams(deliveryDate),
//             //         );
//             //       }
//             //     },
//             //     text: 'Online Payment',
//             //   ),
//             // ),
//
//             ///
//             // SizedBox(
//             //   width: double.infinity,
//             //   height: 50,
//             //   child: CustomElevatedBtn(
//             //     onPressed: () {
//             //       if (_currentIndex < 1) {
//             //         setState(() => _currentIndex++);
//             //       } else {
//             //         DateTime deliveryDate = DateTime.now().add(Duration(days: 5));
//             //         String transactionId = DateTime.now().millisecondsSinceEpoch.toString();
//             //
//             //         double baseAmount = context.read<ShoppingProvider>().cartTotalAmount;
//             //         double extraCharge = double.parse((baseAmount * 0.0245).toStringAsFixed(2));
//             //         double finalAmount = baseAmount + extraCharge;
//             //
//             //         // ✅ Save 2.45% charge into provider
//             //         context.read<ShoppingProvider>().setOnlineCharge(extraCharge);
//             //
//             //         String amount = finalAmount.toString();
//             //         String firstName = context.read<LoginProvider>().userModel?.name ?? "User";
//             //         String email = context.read<LoginProvider>().userModel?.email ?? "user@example.com";
//             //         String phone = context.read<LoginProvider>().userModel?.mobile ?? "9999999999";
//             //         String surl = PayUTestCredentials.androidSurl;
//             //         String furl = PayUTestCredentials.androidFurl;
//             //
//             //         _checkoutPro.openCheckoutScreen(
//             //           payUPaymentParams: PayUParams.createPayUPaymentParams(
//             //             transactionId,
//             //             amount,
//             //             firstName,
//             //             email,
//             //             phone,
//             //             surl,
//             //             furl,
//             //           ),
//             //           payUCheckoutProConfig: PayUParams.createPayUConfigParams(deliveryDate),
//             //         );
//             //       }
//             //     },
//             //     text: 'Online Payment',
//             //   ),
//             // ),
// ///
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: CustomElevatedBtn(
//                 onPressed: () {
//                   if (_currentIndex < 1) {
//                     setState(() => _currentIndex++);
//                   } else {
//                     // ✅ DIRECT RAZORPAY CALL
//                     startRazorpayPayment();
//                   }
//                 },
//                 text: 'Online Payment',
//               ),
//             ),
//
//             const SizedBox(height: 16),
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: CustomElevatedBtn(
//                 onPressed: () {
//                   context.push(AppPages.purchaseAccountPaymentMethod);
//                 },
//                 text: 'Purchase Account',
//               ),
//             ),
//           ],
//         ),
//       )
//           : null,
//     );
//   }
// }
class _PayUScreenQuickBUYState extends State<PayUScreenQuickBUY>
    implements PayUCheckoutProProtocol {

  late PayUCheckoutProFlutter _checkoutPro;
  late Razorpay _razorpay;

  int _currentIndex = 0;
  List<String> title = ['Billing Address', 'Order Details', 'Payment'];

  @override
  void initState() {
    super.initState();

    // PayU (unused but safe)
    _checkoutPro = PayUCheckoutProFlutter(this);

    // Razorpay init
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _onRazorpaySuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _onRazorpayError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _onExternalWallet);
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  // 🔥 RAZORPAY PAYMENT
  void startRazorpayPayment() {
    final login = context.read<LoginProvider>();
    final shop = context.read<ShoppingProvider>();

    double baseAmount = shop.cartTotalAmount;
    double onlineCharge =
    double.parse((baseAmount * 0.0245).toStringAsFixed(2));
    double finalAmount = baseAmount + onlineCharge;

    // ✅ save online charge
    shop.setOnlineCharge(onlineCharge);

    var options = {
      'key': RazorpayCredentials.keyId,
      // 'amount': (finalAmount * 100).toInt(),
      'amount': '1',
      'name': 'HOPRISE WELLNESS PRIVATE LIMITED',
      'description': 'Order Payment',
      'prefill': {
        'contact': login.userModel?.mobile ?? "9999999999",
        'email': login.userModel?.email ?? "user@example.com",
      },
      'theme': {'color': '#4994EC'}
    };

    _razorpay.open(options);
  }

  // 🔹 Razorpay callbacks
  // void _onRazorpaySuccess(PaymentSuccessResponse response) {
  //   showAlertDialog(
  //     context,
  //     "Payment Success",
  //     "Payment ID: ${response.paymentId}",
  //   );
  //
  //   // 👉 yahan final order placement API call
  // }

  String paymentId = "";

  void setPaymentId(String id) {
    paymentId = id;
  }

  void _onRazorpaySuccess(PaymentSuccessResponse response) async {
    if (!mounted) return;

    final shopProvider = context.read<ShoppingProvider>();

    shopProvider.setPaymentId(response.paymentId ?? "");

    final apiResponse =
    await shopProvider.placeOrderQuickBuyOnline(context);

    if (!mounted) return;

    if (apiResponse.statusCode == 200) {
      context.go(
        AppPages.successScreen,
        extra: {
          "totalFBVRBV": shopProvider.cartTotalFBV.toInt(),
          "totalOrderAmount": shopProvider.cartTotalAmount.round(),
        },
      );
    } else {
      showAlertDialog(
        context,
        "Order Failed",
        "Payment success but order failed. Please contact support.",
      );
    }
  }





  void _onRazorpayError(PaymentFailureResponse response) {
    showAlertDialog(
      context,
      "Payment Failed",
      response.message ?? "Payment failed",
    );
  }

  void _onExternalWallet(ExternalWalletResponse response) {}

  // 🔹 PayU required overrides (KEEP AS IS)
  @override
  generateHash(Map response) {
    Map hashResponse = PayUParams.generateHash(response);
    _checkoutPro.hashGenerated(hash: hashResponse);
  }

  @override
  onPaymentSuccess(dynamic response) {}

  @override
  onPaymentFailure(dynamic response) {}

  @override
  void onPaymentCancel(Map<dynamic, dynamic>? response) {}

  @override
  onError(Map? response) {}

  void showAlertDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  // 🔹 UI
  @override
  Widget build(BuildContext context) {
    var provider = context.watch<ShoppingProvider>();
    var address = provider.addressModel;

    return Scaffold(
      appBar: AppBar(title: Text(title[_currentIndex])),

      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            AddressScreen(isShowAppBar: false),
            PlaceOrderDetailScreen(),
            const SizedBox.shrink(),
          ],
        ),
      ),

      bottomNavigationBar: address.isNotEmpty
          ? Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              height: 50,
              child: CustomElevatedBtn(
                text: 'Online Payment',
                onPressed: () {
                  if (_currentIndex < 1) {
                    setState(() => _currentIndex++);
                  } else {
                    // ✅ RAZORPAY CALL
                    startRazorpayPayment();
                  }
                },
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: CustomElevatedBtn(
                text: 'Purchase Account',
                onPressed: () {
                  context.push(AppPages.purchaseAccountPaymentMethod);
                },
              ),
            ),
          ],
        ),
      )
          : null,
    );
  }
}

///
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
// import 'package:provider/provider.dart';
//
// import '../../constants/constant_variables.dart';
// import '../../providers/loginProvider.dart';
// import '../../providers/shopping_provider.dart';
// import '../../constants/razorpay_credentials.dart';
// import '../../routing/app_pages.dart';
// import '../../widgets/button.dart';
//
//
//
// class RazorpayQuickBuyScreen extends StatefulWidget {
//   const RazorpayQuickBuyScreen({Key? key}) : super(key: key);
//
//   @override
//   State<RazorpayQuickBuyScreen> createState() =>
//       _RazorpayQuickBuyScreenState();
// }
//
// class _RazorpayQuickBuyScreenState extends State<RazorpayQuickBuyScreen> {
//   late Razorpay _razorpay;
//
//   @override
//   void initState() {
//     super.initState();
//     _razorpay = Razorpay();
//
//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _onSuccess);
//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _onError);
//     _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _onExternalWallet);
//   }
//
//   @override
//   void dispose() {
//     _razorpay.clear();
//     super.dispose();
//   }
//
//   void startRazorpayPayment() {
//     final login = context.read<LoginProvider>();
//     final shop = context.read<ShoppingProvider>();
//
//     double baseAmount = shop.cartTotalAmount;
//     double onlineCharge =
//     double.parse((baseAmount * 0.0245).toStringAsFixed(2));
//     double finalAmount = baseAmount + onlineCharge;
//
//     shop.setOnlineCharge(onlineCharge);
//
//     var options = {
//       'key': RazorpayCredentials.keyId,
//       'amount': (finalAmount * 100).toInt(), // paise
//       'name': 'DayJoy',
//       'description': 'Order Payment',
//       'prefill': {
//         'contact': login.userModel?.mobile ?? "9999999999",
//         'email': login.userModel?.email ?? "user@example.com",
//       },
//       'theme': {'color': '#4994EC'}
//     };
//
//     _razorpay.open(options);
//   }
//
//   void _onSuccess(PaymentSuccessResponse response) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Payment Success"),
//         content: Text("Payment ID: ${response.paymentId}"),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               // 👉 order placement API call here
//             },
//             child: const Text("OK"),
//           )
//         ],
//       ),
//     );
//   }
//
//   void _onError(PaymentFailureResponse response) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Payment Failed"),
//         content: Text(response.message ?? "Payment failed"),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("OK"),
//           )
//         ],
//       ),
//     );
//   }
//
//   void _onExternalWallet(ExternalWalletResponse response) {}
//
//   @override
//   Widget build(BuildContext context) {
//     final login = context.watch<LoginProvider>();
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Quick Buy Payment")),
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: CustomElevatedBtn(
//                 text: "Online Payment",
//                 onPressed: startRazorpayPayment,
//               ),
//             ),
//             const SizedBox(height: 16),
//             if (login.userType == UserType.distributor)
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: CustomElevatedBtn(
//                   text: "Purchase Account",
//                   onPressed: () {
//                     context.push(AppPages.purchaseAccountPaymentMethod);
//                   },
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
