import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/date_picker.dart';
import '../../../widgets/error_utils.dart';

class ShoppingVoucherScreen extends StatefulWidget {
  const ShoppingVoucherScreen({super.key});

  @override
  State<ShoppingVoucherScreen> createState() => _ShoppingVoucherScreenState();
}

class _ShoppingVoucherScreenState extends State<ShoppingVoucherScreen> {
  bool isShoppingvoucher = false; // Tracks if data is available
  bool isLoading = false; // Tracks loading state
  bool noDataFound = false; // Tracks if no data is found

  Future<void> _fetchViewOrderData() async {
    final distributorProvider = context.read<DistributorProvider>();
    DateTime currentDate = DateTime.now();
    DateTime? startingDate = distributorProvider.startingDate ?? currentDate;
    DateTime? endingDate = distributorProvider.endingDate ?? currentDate;

    // Show "Please wait..." message and set loading to true
    setState(() {
      isLoading = true;
      noDataFound = false; // Reset no data found state
    });

    // Format the dates for the API request
    String formattedStartDate = DateFormat('dd/MM/yyyy').format(startingDate);
    String formattedEndDate = DateFormat('dd/MM/yyyy').format(endingDate);

    // Fetch data from the provider
    await distributorProvider.fetchShoppingVoucherTable(
      strDate: formattedStartDate,
      endDate: formattedEndDate,
    );

    setState(() {
      isShoppingvoucher = distributorProvider.shoppingVoucherModel.isNotEmpty;
      isLoading = false; // Stop loading after data fetch
      noDataFound = !isShoppingvoucher; // If no data, set to true
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('VIEW SHOPPING VOUCHER'),
      ),
      body: Container(
        margin: AppTheme.boxPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTheme.verticalSpacing(),
            PickTimeWidget(
              title: 'Starting Date',
              onPickedDate: (date) {
                distributorProvider.setStartingDate(date);
              },
              isPreviousDate: true,
              isFutureDate: false,
              initialValue: DateTime.now(), // Default to current date
            ),
            AppTheme.verticalSpacing(),
            PickTimeWidget(
              title: 'Ending Date',
              onPickedDate: (date) {
                distributorProvider.setEndingDate(date);
              },
              isPreviousDate: true,
              isFutureDate: false,
              initialValue: DateTime.now(), // Default to current date
            ),
            AppTheme.verticalSpacing(mul: 3),
            CustomElevatedBtn(
              onPressed: () {
                if (isLoading) {
                  ErrorUtils.showSuccessSnackBar('Please wait...');
                } else {
                  _fetchViewOrderData();
                }
              },
              text: 'SHOW',
            ),
            AppTheme.verticalSpacing(mul: 3),
            if (isLoading)
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(width: 16),
                    Text(
                      'Please Wait...',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            if (noDataFound) ...[
              AppTheme.verticalSpacing(mul: 3),
              Center(
                child: Image.asset('assets/no_Data.png'),
              )
            ],
            if (!isLoading && isShoppingvoucher)
              Expanded(
                child: ListView.builder(
                  itemCount: distributorProvider.shoppingVoucherModel.length,
                  itemBuilder: (context, index) {
                    final voucher = distributorProvider.shoppingVoucherModel[index];
                    return Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radius),
                      ),
                      child: Padding(
                        padding: AppTheme.boxPadding,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Voucher No:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    '${voucher.orderId}',
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Voucher Date:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    '${voucher.createdonDisplay}',
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Voucher Amount:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    '${voucher.totalAmount.toStringAsFixed(2)}',
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}