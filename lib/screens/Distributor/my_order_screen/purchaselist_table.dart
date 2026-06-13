import 'package:hoprise/screens/Distributor/my_order_screen/purchaselist_itemdetails.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
class PurchaselistTableData extends StatefulWidget {
  final String strDate;
  final String endDate;

  const PurchaselistTableData({super.key, required this.strDate, required this.endDate});

  @override
  State<PurchaselistTableData> createState() => _PurchaselistTableDataState();
}

class _PurchaselistTableDataState extends State<PurchaselistTableData> {
  bool isLoading = true;
  bool noDataFound = false;
  int? selectedIndex;
  double totalRBV = 0.0;
  double totalFBV = 0.0;
  double totalOrderValue = 0.0;



  @override
  void initState() {
    super.initState();
    _fetchOrderDetails();
  }


  Future<void> _fetchOrderDetails() async {
    setState(() {
      isLoading = true;
    });

    try {
      await context.read<DistributorProvider>().fetchPurchaseListTable(
        strDate: widget.strDate,
        endDate: widget.endDate,
      );

      setState(() {
        isLoading = false;
        noDataFound = context.read<DistributorProvider>().getPurchaseListTableModel.isEmpty;
      });

      totalRBV = 0.0;
      totalFBV = 0.0;
      totalOrderValue = 0.0;

      // Calculate totals based on the fetched data
      for (var item in context.read<DistributorProvider>().getPurchaseListTableModel) {
        totalRBV += item.totalBv ?? 0.0;
        totalFBV += item.totalPv ?? 0.0;
        totalOrderValue += item.billValue ?? 0.0;
      }

    } catch (e) {
      setState(() {
        isLoading = false;
        noDataFound = true;
      });
      print('Error fetching data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    return SafeArea(
        child: Scaffold(
          appBar:AppBar(
            title: const Text('PURCHASE LIST'),
          ),
          body: isLoading
              ? Center(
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
          )
              : noDataFound
              ?Center(
            child: Image.asset('assets/no_Data.png'),
          )
              :
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: distributorProvider.getPurchaseListTableModel.length,
                  itemBuilder: (context, index) {
                    final voucher = distributorProvider.getPurchaseListTableModel[index];
                    bool isSelected = selectedIndex == index; // Check if the current item is selected
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (selectedIndex == index) {
                            selectedIndex = null; // Collapse if the same item is clicked again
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
                              const SizedBox(height: 4),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      'Bill No. :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.billNo}', // Debit Amount
                                      style: Theme.of(context).textTheme.bodyMedium,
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
                                      'Bill Date :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.billDate}', // Balance
                                      style: Theme.of(context).textTheme.bodyMedium,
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
                                      'Bill Value :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.billValue}', // Voucher Date
                                      style: Theme.of(context).textTheme.bodyMedium,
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
                                        'Total PV :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.totalPv}', // Particulars
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),

                                // const SizedBox(height: 4),
                                // Row(
                                //   crossAxisAlignment: CrossAxisAlignment.start,
                                //   children: [
                                //     Expanded(
                                //       flex: 3,
                                //       child: Text(
                                //         'Total RBV :',
                                //         style: Theme.of(context)
                                //             .textTheme
                                //             .bodyMedium
                                //             ?.copyWith(fontWeight: FontWeight.bold),
                                //       ),
                                //     ),
                                //     Expanded(
                                //       flex: 3,
                                //       child: Text(
                                //         '${voucher.totalBv}', // Particulars
                                //         style: Theme.of(context).textTheme.bodyMedium,
                                //       ),
                                //     ),
                                //   ],
                                // ),

                                const SizedBox(height: 4),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        'Sales Type :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.saleType}', // Particulars
                                        style: Theme.of(context).textTheme.bodyMedium,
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
                                        'Dispatch Remark :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.dispatchRemark}', // Particulars
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                  onTap:(){
                                    Navigator.push(context,MaterialPageRoute(builder:(context)=>PurchaseListItemdetailScreen(BillNo:voucher.billNo,)));
                                  },
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      'View All',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(color: Colors.blue),
                                    ),
                                  ),
                                ),
                              ]
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              BottomSheet(
                onClosing: () {},
                builder: (context) {
                  return Container(
                    decoration: BoxDecoration(
                      color: context.colorScheme.secondary.withOpacity(0.05),
                    ),
                    padding: AppTheme.boxPadding * 1.5,
                    height: 150,
                    child: Column(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AppTheme.verticalSpacing(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total PV',
                                  style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  totalFBV.toString(),
                                  style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),

                            AppTheme.verticalSpacing(),
                            // Divider(
                            //   color: Colors.grey.shade300,
                            // ),
                            // AppTheme.verticalSpacing(),
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //   children: [
                            //     Text(
                            //       'Total RBV',
                            //       style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                            //     ),
                            //     Text(
                            //       totalRBV.toString(),
                            //       style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                            //     ),
                            //   ],
                            // ),
                            AppTheme.verticalSpacing(),
                            Divider(
                              color: Colors.grey.shade300,
                            ),
                            AppTheme.verticalSpacing(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Bill Value',
                                  style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  totalOrderValue.toString(),
                                  style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        )
    );
  }
}
