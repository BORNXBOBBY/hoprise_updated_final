import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../routing/app_pages.dart';

class AccountSummaryScreen extends StatefulWidget {
  const AccountSummaryScreen({super.key});

  @override
  State<AccountSummaryScreen> createState() => _AccountSummaryScreenState();
}

class _AccountSummaryScreenState extends State<AccountSummaryScreen> {
  @override
  void initState() {
    super.initState();
    // Using addPostFrameCallback to ensure context is available
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final distributorProvider = context.read<DistributorProvider>();
      await distributorProvider.fetchAccountSummary();
    });
  }

  double calculateTotalBalance(
      List<AccountSummaryDetails> accountSummaryDetails) {
    double total = 0.0;
    for (var detail in accountSummaryDetails) {
      total += detail.balance;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final accountSummaryDetails = distributorProvider.accountSummaryDetails;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Summary'),
      ),
      body: Container(
        child: SingleChildScrollView(
          padding: AppTheme.boxPadding,
          child: Column(
            children: [
              if (accountSummaryDetails != null &&
                  accountSummaryDetails.isNotEmpty) ...[
                Container(
                  child: Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTheme.radius),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Header Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Account Name',
                                  style: context.textTheme.titleMedium),
                              Text('Balance',
                                  style: context.textTheme.titleMedium),
                            ],
                          ),

                          AppTheme.verticalSpacing(),
                          Container(
                            height: 60,
                            child: ListView.builder(
                              itemCount: accountSummaryDetails.length,
                              itemBuilder: (context, index) {
                                return Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(accountSummaryDetails[index].acctName,
                                        style: context.textTheme.labelMedium),
                                    AppTheme.verticalSpacing(mul: 4),
                                    GestureDetector(
                                      onTap: () async {
                                        await context.read<DistributorProvider>().fetchAccountSummaryViewTable(accountSummaryDetails[index].acctId);
                                        context.pushNamed(
                                          AppPages.accountSummaryTable,
                                          extra: {
                                            'acctId': accountSummaryDetails[index].acctId, // Pass acctId
                                            'acctName': accountSummaryDetails[index].acctName, // Pass acctName
                                          },

                                        );
                                      },
                                      child: Text(
                                          accountSummaryDetails[index]
                                              .balance
                                              .toStringAsFixed(2), // Convert double to String
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(
                                            color: Colors.blueAccent,
                                            fontWeight: FontWeight.bold,
                                            decoration: TextDecoration.underline,
                                            decorationColor: Colors.blueAccent, // Underline color matches text color
                                            decorationThickness: 2.0,
                                          )
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          AppTheme.verticalSpacing(mul: 2),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                'Total: ${calculateTotalBalance(accountSummaryDetails).toStringAsFixed(2)}',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ] else ...[
                const Center(
                  child: Text('Loading account summary...'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}