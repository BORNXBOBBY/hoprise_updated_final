import 'dart:async';
import 'package:hoprise/screens/Distributor/my_account_screen/upi_fund_request_screen.dart';
import 'package:hoprise/screens/Distributor/my_account_screen/upifund_successfulScreen.dart';
import 'package:hoprise/widgets/error_utils.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../../constants/api_urls.dart';
import '../../../model/order_list_model.dart';
import '../../../routing/app_pages.dart';
import '../../../services/app_services.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import 'Upifund_transactionfailed.dart';

class UpiFundQrCode extends StatefulWidget {
  final List<GetUpiFundModel> qrList;

  const UpiFundQrCode({super.key, required this.qrList});

  @override
  State<UpiFundQrCode> createState() => _UpiFundQrCodeState();
}

class _UpiFundQrCodeState extends State<UpiFundQrCode> {
  int countdown = 180; // 5 seconds countdown
  Timer? _countdownTimer;
  Timer? _apiTimer;
  String paymentStatus = "Checking...";
  final _apiClient = APIService.ApiClient();

  @override
  void initState() {
    super.initState();
    startCountdown();
    startPollingPaymentStatus();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _apiTimer?.cancel();
    super.dispose();
  }

  // Start countdown timer
  void startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (countdown > 0) {
        setState(() => countdown--);
      } else {
        timer.cancel();
        _apiTimer?.cancel(); // Stop API polling when countdown ends
        Navigator.push(context,MaterialPageRoute(builder:(context)=>UpifundTransactionFailedScreen()));// Show failed transaction dialog after countdown ends
      }
    });
  }

  // Start polling the payment status every 2 seconds
  void startPollingPaymentStatus() {
    fetchPaymentStatus(); // Initial API call
    _apiTimer = Timer.periodic(const Duration(seconds:5), (timer) {
      fetchPaymentStatus();
    });
  }

  // Fetch payment status from API
  Future<void> fetchPaymentStatus() async {
    if (widget.qrList.isEmpty) return;

    String transID = widget.qrList.first.transId; // Get transaction ID from the first QR code

    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getUpiFundStatusCheck,
        params: {"transID": transID},
      );

      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        setState(() {
          paymentStatus = response.data["status"] ?? "Unknown";
          print("Transaction id:$transID");
        });

        // Stop polling if payment is successful or failed
        if (paymentStatus != "wait") {
          _apiTimer?.cancel();
          _countdownTimer?.cancel();

          if (paymentStatus.toLowerCase() == "failed") {

            Navigator.push(context,MaterialPageRoute(builder:(context)=>UpifundTransactionFailedScreen()));

          } else if (paymentStatus.toLowerCase() == "success") {
            // showTransactionSuccessDialog();
            Navigator.push(context,MaterialPageRoute(builder:(context)=>UpifundSuccessfulscreen()));
          }
        }
      } else {
        setState(() {
          paymentStatus = "Error fetching status";
        });
      }
    } catch (e) {
      setState(() {
        paymentStatus = "Failed to fetch status";
      });
    }
  }




  // Cancel Transaction
  void cancelTransaction() {
    setState(() => countdown = 0);
    _countdownTimer?.cancel();
    _apiTimer?.cancel();

    // Navigate to UPI Fund Request screen
    context.pushReplacementNamed(AppPages.upiFundRequest);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UPI QR Code')),
      body: Padding(
        padding: AppTheme.boxPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTheme.verticalSpacing(),

            // Countdown Timer
            Center(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  children: [
                    const TextSpan(text: "Checking payment status... "),
                    TextSpan(
                      text: "${countdown ~/ 60}:${(countdown % 60).toString().padLeft(2, '0')}",
                      style: const TextStyle(color: Colors.red), // Countdown Timer in Red
                    ),
                  ],
                ),
              ),
            ),

            AppTheme.verticalSpacing(),

            Center(
              child: Text(
                "Payment Status: $paymentStatus",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            AppTheme.verticalSpacing(mul: 2),

            // QR Code Display
            Expanded(
              child: ListView.builder(
                itemCount: widget.qrList.length,
                itemBuilder: (context, index) {
                  final qrModel = widget.qrList[index];
                  return Column(
                    children: [
                      Image.network(qrModel.qrImgUrl, height: 400, fit: BoxFit.contain),
                      const SizedBox(height: 10),
                      const Text(
                        'Note:- QR code is valid for single transaction only. For another payment generate new QR code.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                },
              ),
            ),

            AppTheme.verticalSpacing(mul: 2),

            // Cancel Button
            CustomElevatedBtn(
              onPressed: cancelTransaction,
              text: 'Cancel Transaction',
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}