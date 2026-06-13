import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../routing/app_pages.dart';
import '../menu_bar_screen.dart';

class UpifundTransactionFailedScreen extends StatefulWidget {
  const UpifundTransactionFailedScreen({super.key});

  @override
  State<UpifundTransactionFailedScreen> createState() => _UpifundTransactionFailedScreenState();
}

class _UpifundTransactionFailedScreenState extends State<UpifundTransactionFailedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        // backgroundColor: Colors.red.shade700,
        // title: const Text("Transaction Failed", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Error Icon
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.red.withOpacity(0.2),
              child: const Icon(FontAwesomeIcons.timesCircle, size: 60, color: Colors.red),
            ),
            const SizedBox(height: 20),

            // Transaction Failed Text
            const Text(
              "Transaction Failed",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 10),

            // Error Message
            const Text(
              "Your payment could not be processed. Please check your internet connection or try again later.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // Retry Button
            ElevatedButton.icon(
              onPressed: () {
                context.pushReplacementNamed(AppPages.upiFundRequest);// Retry Action (Go Back)
              },
              icon: const Icon(Icons.refresh),
              label: const Text("Try Again"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              ),
            ),
            const SizedBox(height: 15),

            // Go to Home Button
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MenuBarScreen(),
                  ),
                );
              },
              child: const Text("Go to Home", style: TextStyle(fontSize: 16, color: Colors.blue)),
            ),
          ],
        ),
      ),
    );
  }
}