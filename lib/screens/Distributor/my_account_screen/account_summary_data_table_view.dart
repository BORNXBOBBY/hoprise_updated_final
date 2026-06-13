import 'package:hoprise/providers/distributor_provider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../widgets/custom_appbar.dart';

class AccountSummaryDataTableView extends StatefulWidget {
  const AccountSummaryDataTableView({super.key});

  @override
  State<AccountSummaryDataTableView> createState() =>
      _AccountSummaryDataTableViewState();
}

class _AccountSummaryDataTableViewState
    extends State<AccountSummaryDataTableView> {
  String? acctName;
  String? acctId;

  // This will store the index of the item that has been clicked
  int? selectedIndex;

  @override
  void initState() {
    super.initState();

    // Fetch the account summary view table data when the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (acctId != null) {
        final provider =
            Provider.of<DistributorProvider>(context, listen: false);
        provider.fetchAccountSummaryViewTable(acctId!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? extra =
        GoRouterState.of(context).extra as Map<String, dynamic>?;
    acctId = extra?['acctId']?.toString();
    acctName = extra?['acctName'];

    var provider = Provider.of<DistributorProvider>(context);
    var data = provider.accountSummaryViewTableModel;

    return SafeArea(
      child: Scaffold(
        appBar: CustomAppbarWidget(
          context: context,
          title: acctName ?? "Account Name",
          onPressed: () {
            context.pop();
          },
          isBack: true,
        ),
        body: data == null || data.isEmpty
            ? Center(
                child: Image.asset('assets/no_Data.png'),
              )
            : ListView.builder(
                shrinkWrap: true,
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final voucher = data[index];
                  bool isSelected = selectedIndex ==
                      index; // Check if the current item is selected

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        // Toggle the expanded view based on the index clicked
                        if (selectedIndex == index) {
                          selectedIndex =
                              null; // Collapse if the same item is clicked again
                        } else {
                          selectedIndex = index; // Expand the clicked item
                        }
                      });
                    },
                    child: Card(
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Cr Amount :',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    '${voucher.crAmount}', // Credit Amount
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Dr Amount :',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    '${voucher.drAmount.toStringAsFixed(2)}', // Debit Amount
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Balance :',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    '${voucher.balance}', // Balance
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Date :',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    '${voucher.voucherDate}', // Voucher Date
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                            if (isSelected) ...[
                              const SizedBox(height: 4),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      'Particulars :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.particulars}', // Particulars
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ),
                                ],
                              ),

                              // If the item is selected, show full data
                            ]
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
