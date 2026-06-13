import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../model/address_model.dart';
import '../../model/order_list_model.dart';
import '../../model/user_model.dart';
import '../../providers/distributor_provider.dart';
import '../../providers/loginProvider.dart';
import '../../providers/shopping_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/button.dart';
import '../../widgets/textfield.dart';
import '../Distributor/my_order_screen/successful_screen_quickbuy.dart';

class PurchaseAccountPaymentMethod extends StatefulWidget {
  const PurchaseAccountPaymentMethod({this.address, this.isEdit = false, super.key});

  final OrderListModel? address;
  final bool isEdit;

  @override
  State<PurchaseAccountPaymentMethod> createState() => _PurchaseAccountPaymentMethodState();
}

class _PurchaseAccountPaymentMethodState extends State<PurchaseAccountPaymentMethod> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController frieghtController = TextEditingController();
  final TextEditingController totalPVController = TextEditingController();
  final TextEditingController totalFBVController = TextEditingController();
  final TextEditingController totalRBVController = TextEditingController();
  final TextEditingController totalMRPController = TextEditingController();
  final TextEditingController purchaseBalanceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => loadInitialData());
  }

  Future<void> loadInitialData() async {
    final shopProvider = context.read<ShoppingProvider>();
    final distributorProvider = context.read<DistributorProvider>();

    await shopProvider.calculateCartTotalAmount(); // 2 = Normal Sale
    await distributorProvider.fetchAccountSummary();

    setState(() {
      totalPVController.text = shopProvider.cartTotalDPAmount.toStringAsFixed(2);
      totalMRPController.text = shopProvider.cartTotalAmount.toStringAsFixed(2);
      totalFBVController.text = shopProvider.cartTotalFBV.toStringAsFixed(2);
      totalRBVController.text = shopProvider.cartTotalRBV.toStringAsFixed(2);

      final balance = distributorProvider.accountSummaryDetails
          .firstWhere((acc) => acc.acctId == 2, orElse: () => AccountSummaryDetails(acctId: 0, acctName: '', balance: 0.0))
          .balance;

      purchaseBalanceController.text = balance.toStringAsFixed(2);
    });
  }

  Future<void> placeOrder() async {
    if (!formKey.currentState!.validate()) return;

    final shopProvider = context.read<ShoppingProvider>();
    final distributorProvider = context.read<DistributorProvider>();

    final balance = double.tryParse(purchaseBalanceController.text) ?? 0.0;
    final orderAmount = double.tryParse(totalMRPController.text) ?? 0.0;

    if (orderAmount > balance) {
      showSnack("❌ Insufficient Balance!");
      return;
    }

    final newBalance = balance - orderAmount;
    purchaseBalanceController.text = newBalance.toStringAsFixed(2);

    // Assuming you need selectedProductIds for the quick buy process:
    final selectedProductIds = shopProvider.selectedProductIds;  // Get the selected product IDs from the provider

    // Now call placeOrderQuickBuy with the necessary parameters (context and selectedProductIds)
    final response = await shopProvider.placeOrderQuickBuy(context);

    if (response.statusCode == 200) {
      distributorProvider.updateAccountBalance(2, newBalance);
      showSnack("✅ Order Placed Successfully!");

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SuccessfulScreen(
            totalFBVRBV: int.tryParse(totalFBVController.text) ?? 0,
            totalOrderAmount: orderAmount.round(),
          ),
        ),
      );
    } else {
      showSnack("❌ Order Failed! Please try again.");
    }
  }

  void showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Summary')),
      body: SingleChildScrollView(
        child: Container(
          margin: AppTheme.boxPadding,
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomTextFormField(
                  controller: totalFBVController,
                  hintText: "Total PV",
                  inputType: TextInputType.number,
                  length: 10,
                  enabled: false,
                ),
                // AppTheme.verticalSpacing(),
                // CustomTextFormField(
                //   controller: totalRBVController,
                //   hintText: "Total RBV",
                //   inputType: TextInputType.number,
                //   length: 10,
                //   enabled: false,
                // ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  controller: totalMRPController,
                  hintText: "Total Order Value",
                  inputType: TextInputType.number,
                  length: 10,
                  enabled: false,
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  controller: purchaseBalanceController,
                  hintText: "Purchase A/C Balance",
                  inputType: TextInputType.number,
                  length: 10,
                  enabled: false,
                ),
                AppTheme.verticalSpacing(mul: 3),
                CustomElevatedBtn(
                  onPressed: placeOrder,
                  text: 'Place Order',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
