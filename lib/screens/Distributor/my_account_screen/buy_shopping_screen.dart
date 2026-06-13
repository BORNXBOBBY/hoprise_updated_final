// import 'dart:convert';
// import 'package:crypto/crypto.dart';
// import 'package:dayjoyapp/theme/app_theme.dart';
// import 'package:dayjoyapp/widgets/button.dart';
// import 'package:flutter/material.dart';
// import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
//
// import '../../../widgets/textfield.dart';
//
// class BuyShoppingScreen extends StatefulWidget {
//   const BuyShoppingScreen({super.key});
//
//   @override
//   State<BuyShoppingScreen> createState() => _BuyShoppingScreenState();
// }
//
// class _BuyShoppingScreenState extends State<BuyShoppingScreen> {
//   final formKey = GlobalKey<FormState>();
//   String voucherAmount = '';
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'BUY SHOPPING VOUCHER',
//         ),
//       ),
//       body: Container(
//         margin: AppTheme.boxPadding,
//         child: SingleChildScrollView(
//           child: Form(
//             key: formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 AppTheme.verticalSpacing(),
//                 CustomDropDownButton(
//                   items: ['Shopping Voucher'],
//                   label: 'Select Voucher',
//                   onSelect: (val) {},
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   hintText: 'Enter Voucher Amount',
//                   onChanged: (val) {
//                     voucherAmount = val;
//                   },
//                   validator: (val) {
//                     if (val!.isEmpty) {
//                       return 'enter value';
//                     }
//                     return null;
//                   },
//                   value: '',
//                 ),
//                 AppTheme.verticalSpacing(mul: 3),
//                 CustomElevatedBtn(
//                   onPressed: () {
//                     if (!formKey.currentState!.validate()) return;
//
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => PhonepePaymentScreen(
//                           redirectUrl:
//                               'https://webhook.site/28503f95-8116-47f0-886e-22f0ac549512',
//                           amount: voucherAmount,
//                         ),
//                       ),
//                     );
//                   },
//                   text: 'BUY VOUCHER',
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class PhonepePaymentScreen extends StatefulWidget {
//   final String redirectUrl;
//   final String amount;
//
//   const PhonepePaymentScreen({
//     super.key,
//     required this.redirectUrl,
//     required this.amount,
//   });
//
//   @override
//   State<PhonepePaymentScreen> createState() => _PhonepePaymentScreenState();
// }
//
// class _PhonepePaymentScreenState extends State<PhonepePaymentScreen> {
//   String result = '';
//   String environment = "PRODUCTION";
//   String merchantId = "DIRECTSELLINGONLINE";
//   String appSignature = "6SipVtv1BRJMPlmPYOeCrRnNpoQ=";
//   late String orderid1;
//   late String AmountToCheck;
//   late String callbackUrl;
//   String saltKey = "aef3b6a8-26fb-4de9-a5b2-e6e22c890adb";
//   String apiEndPoint = "/pg/v1/pay";
//   String checksum = "";
//   bool enableLogging = true;
//
//   @override
//   void initState() {
//     super.initState();
//     orderid1 = generateTransactionId();
//     AmountToCheck = widget.amount;
//     callbackUrl = widget.redirectUrl;
//     phonePeInit();
//   }
//
//   String generateTransactionId() {
//     return 'ORD-${DateTime.now().millisecondsSinceEpoch}';
//   }
//
//   void phonePeInit() {
//     PhonePePaymentSdk.init(
//       environment,
//       appSignature,
//       merchantId,
//       enableLogging,
//     ).then((val) {
//       setState(() {
//         result = 'PhonePe SDK Initialized - $val';
//         print("Generated Order ID: $orderid1");
//       });
//     }).catchError((error) {
//       handleError(error);
//     });
//   }
//
//   String getChecksum() {
//     var requestData = {
//       "merchantId": merchantId,
//       "merchantTransactionId": orderid1,
//       "merchantUserId": "test_user",
//       "amount": (double.parse(AmountToCheck) * 100).toInt(),
//       "redirectUrl": callbackUrl,
//       "redirectMode": "POST",
//       "callbackUrl": callbackUrl,
//       "mobileNumber": "9876543210",
//       "paymentInstrument": {
//         "type": "PAY_PAGE",
//         "targetApp": ""com.hoprise.hoprise"
//       },
//     };
//
//     String base64Payload = base64.encode(utf8.encode(json.encode(requestData)));
//
//     checksum =
//         '${sha256.convert(utf8.encode(base64Payload + apiEndPoint + saltKey)).toString()}###1';
//     return base64Payload;
//   }
//
//   void startPgTransaction() async {
//     try {
//       var body = getChecksum();
//       var response = await PhonePePaymentSdk.startTransaction(
//         body,
//         callbackUrl,
//         checksum,
//         'com.hoprise.hoprise',
//       );
//       setState(() {
//         if (response != null) {
//           String status = response['status'].toString();
//           if (status == 'SUCCESS') {
//             result = 'Transaction Success';
//             checkTransactionStatus();
//           } else {
//             result = 'Transaction Failed: ${response['error']}';
//           }
//         } else {
//           result = 'Flow incomplete';
//         }
//       });
//     } catch (error) {
//       handleError(error);
//     }
//   }
//
//   void checkTransactionStatus() async {
//     try {
//       Future.delayed(Duration(seconds: 5), () {
//         String status = "SUCCESS";
//
//         setState(() {
//           if (status == "SUCCESS") {
//             result = "Payment Success";
//           } else if (status == "PENDING") {
//             result = "Transaction Pending. Rechecking status...";
//             checkTransactionStatus();
//           } else {
//             result = "Transaction Failed";
//           }
//         });
//       });
//     } catch (error) {
//       handleError(error);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('PhonePe Payment Example'),
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           ElevatedButton(
//             onPressed: startPgTransaction,
//             child: Text("Start Transaction"),
//           ),
//           const SizedBox(height: 20),
//           Text("Result: \n$result"),
//         ],
//       ),
//     );
//   }
//
//   void handleError(error) {
//     setState(() {
//       result = 'Error: $error';
//     });
//   }
// }
