import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../widgets/video_player.dart';
import 'monthly_income_statement.dart';

class RepurchaseIncomeScreen extends StatefulWidget {
  const RepurchaseIncomeScreen({super.key});

  @override
  State<RepurchaseIncomeScreen> createState() => _RepurchaseIncomeScreenState();
}

class _RepurchaseIncomeScreenState extends State<RepurchaseIncomeScreen> {
  int? selectedIndex;
  bool isLoading = true;
  bool noDataFound = false;
  @override
  void initState() {
    super.initState();
    // Fetch data after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      // await context.read<DistributorProvider>().fetchRepurchaseIncomeTable();
      try {
        await context.read<DistributorProvider>().fetchRepurchaseIncomeTable();
        var provider = context.read<DistributorProvider>();
        if (provider.repurchaseIncomeModel == null || provider.repurchaseIncomeModel.isEmpty) {
          setState(() {
            noDataFound = true; // No data was found
          });
        }
      } catch (e) {
        noDataFound = true;
      } finally {
        setState(() {
          isLoading = false; // Stop showing the loader after fetching data
        });
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<DistributorProvider>(context);
    var data = provider.repurchaseIncomeModel;

    // If data is null, show a loading indicator
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: const Text('MONTHLY BUSINESS REPORT'),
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
              ? Center(
            child: Image.asset('assets/no_Data.png'),
          )
              :
          ListView.builder(
            shrinkWrap: true,
            itemCount: data.length,
            itemBuilder: (context, index) {
              final voucher = data[index];
              bool isSelected = selectedIndex == index; // Check if the current item is selected

              return GestureDetector(
                onTap: () {
                  setState(() {
                    // Toggle the expanded view based on the index clicked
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
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Expanded(
                            //   flex: 4,
                            //   child: Text(
                            //     'Payment Name :',
                            //     style: Theme.of(context)
                            //         .textTheme
                            //         .bodyMedium
                            //         ?.copyWith(fontWeight: FontWeight.bold),
                            //   ),
                            // ),

                            Expanded(
                              // flex: 3,
                              child: Text(
                                '${voucher.payoutName}', // Credit Amount
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                            InkWell(
                              onTap: () async{
                                // Add your print functionality or any other action here
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MonthlyIncomeStatement(
                                      payoutid: voucher.payoutId, // Pass the dynamic payoutId
                                    ),
                                  ),
                                );
                              },
                              child: Text(
                                'Print',
                                style: TextStyle(
                                    color: Colors.blue, // Set the text color to blue
                                    decoration: TextDecoration.underline,
                                    decorationColor: Colors.blue// Optional: Adds underline for clickable appearance
                                ),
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
                        //         '${voucher.groupBv}', // Balance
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
                                'Major Group PV :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.majorgroupbv}', // Balance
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
                                'Rest all PV :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.restallrbv}', // Balance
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
                                'Total Amount :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.totalAmount}', // Balance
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
                                'Less :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.lessamount}', // Balance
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
                                'Net Amount :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.netamount}', // Debit Amount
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
                                'TDS :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.tds}', // Balance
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
                                'Pay Amount :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.payAmount}', // Balance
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
                                'Paid Status :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.paidStatus}', // Balance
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
                                'Paid Date :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.paidDate}', // Balance
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),





                        ]





                      ],
                    ),
                  ),
                ),
              );
            },
          )
          ,


        )
    );
  }
}