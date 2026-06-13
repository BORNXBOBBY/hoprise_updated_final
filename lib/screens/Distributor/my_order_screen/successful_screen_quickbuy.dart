import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routing/app_pages.dart';

class SuccessfulScreen extends StatefulWidget {
  final int totalFBVRBV;
  final int totalOrderAmount;

  const SuccessfulScreen({
    Key? key,
    required this.totalFBVRBV,
    required this.totalOrderAmount,
  }) : super(key: key);

  @override
  _SuccessfulScreenState createState() => _SuccessfulScreenState();
}

class _SuccessfulScreenState extends State<SuccessfulScreen> {
  Future<bool> _onWillPop() async {
    context.goNamed(AppPages.CustomBottomNavBar);
    return false; // Prevent default back navigation
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop, // Handle back press
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Order Success'),
          automaticallyImplyLeading: false, // Hide default back arrow
        ),
        body: Center(
          child: Card(
            elevation: 5,
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Thank you. Your Order has been placed successfully.',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 5),
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                      children: [
                        const TextSpan(text: 'Your Total Order Amount is: '),
                        TextSpan(
                          text: widget.totalOrderAmount.toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  GestureDetector(
                    onTap: () {
                      context.goNamed(AppPages.CustomBottomNavBar);
                    },
                    child: const Text(
                      'Click here for more shopping',
                      style: TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

