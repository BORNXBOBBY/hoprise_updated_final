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

class PurchaseAccountPaymentMethodGrouporder extends StatefulWidget {
  const PurchaseAccountPaymentMethodGrouporder({this.address, this.isEdit = false, super.key});

  final OrderListModel? address;
  final bool isEdit;

  @override
  State<PurchaseAccountPaymentMethodGrouporder> createState() => _PurchaseAccountPaymentMethodGrouporderState();
}

class _PurchaseAccountPaymentMethodGrouporderState extends State<PurchaseAccountPaymentMethodGrouporder> {
  final formKey = GlobalKey<FormState>();
  var cartTotalAmount = 0.0;
  // Controllers for TextFormFields
  TextEditingController frieghtController = TextEditingController();
  TextEditingController totalPVController = TextEditingController();
  TextEditingController totalFBVController = TextEditingController();
  TextEditingController totalRBVController = TextEditingController();
  TextEditingController totalMRPController = TextEditingController();
  TextEditingController purchaseBalanceController = TextEditingController(); // ✅ Balance Controller

  @override
  void initState() {
    super.initState();

    final shopProvider = Provider.of<ShoppingProvider>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final distributorProvider = context.read<DistributorProvider>();

      await shopProvider.calculateCartTotalAmountGroupOrder(); // 2 means normal sale
      await distributorProvider.fetchAccountSummary(); // Get balance

      totalPVController.text = shopProvider.cartTotalDPAmount.toString();
      totalMRPController.text = shopProvider.cartTotalAmount.toString(); // ✅ Final amount with offer
      totalFBVController.text = shopProvider.cartTotalFBV.toString();
      totalRBVController.text = shopProvider.cartTotalRBV.toString();

      // Set account balance with acct_id == 2
      var balance = distributorProvider.accountSummaryDetails
          .firstWhere((acc) => acc.acctId == 2, orElse: () => AccountSummaryDetails(acctId: 0, acctName: '', balance: 0.0))
          .balance;

      setState(() {
        purchaseBalanceController.text = balance.toString();
      });
    });
  }


  Future<void> placeOrderGroupOrder() async {
    if (!formKey.currentState!.validate()) return;

    var shopProvider = context.read<ShoppingProvider>();
    var distributorProvider = context.read<DistributorProvider>();

    double balance = double.tryParse(purchaseBalanceController.text) ?? 0.0;
    double orderAmount = double.tryParse(totalMRPController.text) ?? 0.0;

    if (orderAmount > balance) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Insufficient Balance!")),
      );
      return;
    }

    // ✅ Deduct balance
    double newBalance = balance - orderAmount;
    purchaseBalanceController.text = newBalance.toString();

    final response = await shopProvider.placeOrderGroupOrder(context);

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✅ Order Placed Successfully!")),
      );

      // ✅ Update balance in provider
      distributorProvider.updateAccountBalance(2, newBalance);

      // ✅ Navigate to success screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SuccessfulScreen(
            totalFBVRBV: int.tryParse(totalFBVController.text) ?? 0,
            totalOrderAmount: orderAmount.round(),
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Order Failed! Please try again.")),
      );
    }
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
                  onPressed: placeOrderGroupOrder, // ✅ Call function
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
