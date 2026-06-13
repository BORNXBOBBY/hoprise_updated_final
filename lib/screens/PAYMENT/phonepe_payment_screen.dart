import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';

// class PhonepePaymentScreen extends StatefulWidget {
//   const PhonepePaymentScreen({super.key});
//
//   @override
//   State<PhonepePaymentScreen> createState() => _PhonepePaymentScreenState();
// }
//
// class _PhonepePaymentScreenState extends State<PhonepePaymentScreen> {
//   String environment = "SANDBOX";
//   String appId = "";
//   String merchantId = "PGTESTPAYUAT86";
//   bool enableLogging = true;
//
//   String checksum = "";
//   String saltKey = "96434309-7796-489d-8924-ab56988a6076";
//   String saltIndex = "1";
//   String callbackUrl = "https://www.youtube.com/";
//   String body = '';
//   String apiEndPoint = '/pg/v1/pay';
//   Object? result;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//
//     super.initState();
//
//     phonePeInit();
//     body = getChecksum().toString();
//   }
//
//   void phonePeInit() {
//     PhonePePaymentSdk.init(environment, null, merchantId, enableLogging)
//         .then((val) => {
//               setState(() {
//                 result = 'PhonePe SDK Initialized - $val';
//               })
//             })
//         .catchError((error) {
//       handleError(error);
//       return <dynamic>{};
//     });
//   }
//
//   getChecksum() {
//     final requestData = {
//       "merchantId": merchantId,
//       "merchantTransactionId": "transaction_123",
//       "merchantUserId": "90223250",
//       "amount": 1000,
//       "mobileNumber": "9999999999",
//       "callbackUrl": "https://webhook.site/callback-url",
//       "paymentInstrument": {
//         "type": "PAY_PAGE",
//       },
//     };
//     String base64Body = base64.encode(utf8.encode(json.encode(requestData)));
//     checksum =
//         '${sha256.convert(utf8.encode(base64Body + apiEndPoint + saltKey)).toString()}###$saltIndex';
//     return base64Body;
//   }
//
//   void startPgTransaction() async {
//     try {
//       var response =
//           PhonePePaymentSdk.startTransaction(body, callbackUrl, checksum, '');
//       response
//           .then((val) => {
//                 setState(() {
//                   if (val != null) {
//                     String status = val['status'].toString();
//                     String error = val['error'].toString();
//                     if (status == 'SUCCESS') {
//                       result = ' SUccess';
//                     } else {
//                       result = '$status // $error';
//                     }
//                   } else {
//                     result = 'Flow incomplete';
//                   }
//                 })
//               })
//           .catchError((error) {
//         handleError(error);
//         return <dynamic>{};
//       });
//     } catch (error) {
//       handleError(error);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           CustomElevatedBtn(
//               onPressed: () {
//                 startPgTransaction();
//               },
//               text: 'pay'),
//           Text('Result \n\n $result')
//         ],
//       ),
//     );
//   }
//
//   void handleError(error) {}
// }



class PhonepePaymentScreen extends StatefulWidget {
  final String redirectUrl; // Declare the redirectUrl parameter

  const PhonepePaymentScreen({super.key, required this.redirectUrl}); // Constructor accepts redirectUrl

  @override
  State<PhonepePaymentScreen> createState() => _PhonepePaymentScreenState();
}

class _PhonepePaymentScreenState extends State<PhonepePaymentScreen> {
  String result = '';
  String environment = "PRODUCTION"; // or "SANDBOX"
  String merchantId = "DIRECTSELLINGONLINE";
  late String orderid1; // Declare the order ID as late
  String AmountToCheck = "1"; // Set amount to 1 rupee (1 rupee = 100 paise)
  late String callbackUrl; // Declare callbackUrl as late
  String saltKey = "aef3b6a8-26fb-4de9-a5b2-e6e22c890adb"; // Ensure you have a salt key
  String apiEndPoint = "/pg/v1/pay";
  String checksum = "";
  bool enableLogging = true;

  @override
  void initState() {
    super.initState();
    orderid1 = generateTransactionId(); // Generate a unique order ID
    callbackUrl = "https://webhook.site/28503f95-8116-47f0-886e-22f0ac549512"; // Use widget.redirectUrl to initialize callbackUrl
    phonePeInit(); // Initialize PhonePe SDK
  }

  // Generate a unique transaction ID based on current timestamp
  String generateTransactionId() {
    return DateTime.now().millisecondsSinceEpoch.toString(); // Unique ID based on timestamp
  }

  // Initialize the PhonePe SDK
  void phonePeInit() {
    PhonePePaymentSdk.init(environment, null, merchantId, enableLogging)
        .then((val) {
      setState(() {
        result = 'PhonePe SDK Initialized - $val';
      });
    }).catchError((error) {
      handleError(error); // Handle initialization error
    });
  }

  // Function to generate the checksum
  String getChecksum() {
    var requestData = {
      "merchantId": merchantId,
      "merchantTransactionId": orderid1,
      "merchantUserId": "test_user", // Replace with actual user ID
      "amount": (double.parse(AmountToCheck) * 100).toInt(), // 1 rupee = 100 paise
      "redirectUrl": callbackUrl, // Set redirect URL here
      "redirectMode": "POST",
      "callbackUrl": callbackUrl,
      "mobileNumber": "9876543210", // Replace with actual mobile number
      "paymentInstrument": {"type": "PAY_PAGE"},
    };

    // Create the base64-encoded payload
    String base64Payload = base64.encode(utf8.encode(json.encode(requestData)));

    // Calculate checksum
    checksum = '${sha256.convert(utf8.encode(base64Payload + apiEndPoint + saltKey)).toString()}###1';
    return base64Payload; // Return the base64-encoded payload
  }

  // Start the payment transaction
  void startPgTransaction() async {
    try {
      var body = getChecksum(); // Generate the checksum
      var response = await PhonePePaymentSdk.startTransaction(body, callbackUrl, checksum, 'com.phonepe.app');
      setState(() {
        if (response != null) {
          String status = response['status'].toString();
          if (status == 'SUCCESS') {
            result = 'Transaction Success';
            // Start status check here
            checkTransactionStatus();
          } else {
            result = 'Transaction Failed: ${response['error']}';
          }
        } else {
          result = 'Flow incomplete';
        }
      });
    } catch (error) {
      handleError(error); // Handle any errors during the transaction
    }
  }

  // Function to check the transaction status
  void checkTransactionStatus() async {
    try {
      // Simulating API call to check transaction status (Replace with actual API call)
      Future.delayed(Duration(seconds: 5), () {
        String status = "SUCCESS";  // Replace with actual status from API response

        setState(() {
          if (status == "SUCCESS") {
            result = "Payment Success";
          } else if (status == "PENDING") {
            result = "Transaction Pending. Rechecking status...";
            checkTransactionStatus();
          } else {
            result = "Transaction Failed";
          }
        });
      });
    } catch (error) {
      handleError(error); // Handle any errors during status check
    }
  }

  // Display the result or handle errors
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('PhonePe Payment Example'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              startPgTransaction(); // Start the transaction
            },
            child: Text("Start Transaction"),
          ),
          const SizedBox(height: 20),
          Text("Result: \n$result"), // Display the result
        ],
      ),
    );
  }

  // Handle errors by displaying them
  void handleError(error) {
    setState(() {
      result = 'Error: $error';
    });
  }
}