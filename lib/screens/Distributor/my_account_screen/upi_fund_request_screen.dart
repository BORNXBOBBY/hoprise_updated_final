import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../routing/app_pages.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/textfield.dart';
import 'upi_fund_qr_code.dart'; // QR Code screen import

class UpiFundRequestScreen extends StatefulWidget {
  const UpiFundRequestScreen({super.key});

  @override
  State<UpiFundRequestScreen> createState() => _UpiFundRequestScreenState();
}

class _UpiFundRequestScreenState extends State<UpiFundRequestScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController amountController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  // Fetch QR Code
  Future<void> fetchQRCode() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    final distributorProvider = context.read<DistributorProvider>();
    await distributorProvider.fetchQrCodesUPI(amountController.text); // Pass the entered amount

    setState(() => isLoading = false);

    if (distributorProvider.getUpiFundModel.isNotEmpty) {
      context.pushNamed(
        AppPages.qrcodeScreen,
        extra: distributorProvider.getUpiFundModel,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('QR Code generation failed. Please try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LoginProvider>(context);
    final profile = provider.distributorUserProfile;

    return Scaffold(
      appBar: AppBar(title: const Text('ONLINE UPI FUND REQUEST')),
      body: Padding(
        padding: AppTheme.boxPadding,
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTheme.verticalSpacing(),

              // Request From Field
              CustomTextFormField(
                hintText: 'Request From',
                enabled: false,
                value: profile?.distname ?? "",
                validator: (val) => val!.isEmpty ? 'Enter value' : null,
              ),

              AppTheme.verticalSpacing(),

              // Amount Field
              CustomTextFormField(
                hintText: 'Enter Amount',
                controller: amountController,
                inputType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Enter amount';
                  }
                  final amount = double.tryParse(val);
                  if (amount == null) {
                    return 'Enter a valid amount';
                  }
                  if (amount < 1) {
                    // Dialog box show karne ke liye function call
                    Future.delayed(Duration.zero, () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('www.dayjoy.in says'),
                          content: Text('Minimum amount should be greater than ₹100.'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('OK'),
                            ),
                          ],
                        ),
                      );
                    });

                    return 'Amount must be at least ₹100';
                  }
                  return null;
                },
              ),


              AppTheme.verticalSpacing(mul: 3),

              // Pay Now Button
              CustomElevatedBtn(
                onPressed: fetchQRCode,
                text: 'PAY NOW',
              ),

              AppTheme.verticalSpacing(),

              // Loading Indicator
              if (isLoading)
                const Column(
                  children: [
                    Center(child: CircularProgressIndicator()),
                    SizedBox(height: 10),
                    Center(child: Text('Please wait...', style: TextStyle(fontSize: 16))),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
