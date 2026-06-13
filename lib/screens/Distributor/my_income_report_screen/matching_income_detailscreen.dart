import 'package:hoprise/screens/Distributor/my_order_screen/purchaselist_itemdetails.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import 'matching_income_print_screen.dart';
import 'mentorship_incentive.dart';
class MatchingIncomeDetailscreen extends StatefulWidget {
  final String strDate;
  final String endDate;

  const MatchingIncomeDetailscreen({super.key, required this.strDate, required this.endDate});

  @override
  State<MatchingIncomeDetailscreen> createState() => _MatchingIncomeDetailscreenState();
}

class _MatchingIncomeDetailscreenState extends State<MatchingIncomeDetailscreen> {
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
      await context.read<DistributorProvider>().fetchMatchingIncomeListTable(
        strDate: widget.strDate,
        endDate: widget.endDate,
      );

      setState(() {
        isLoading = false;
        noDataFound = context.read<DistributorProvider>().getMatchingIncomeReportlModel.isEmpty;
      });

      // totalRBV = 0.0;
      // totalFBV = 0.0;
      // totalOrderValue = 0.0;
      //
      // // Calculate totals based on the fetched data
      // for (var item in context.read<DistributorProvider>().getMatchingIncomeReportlModel) {
      //   totalRBV += item.totalBv ?? 0.0;
      //   totalFBV += item.totalPv ?? 0.0;
      //   totalOrderValue += item.billValue ?? 0.0;
      // }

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
            title: const Text('Matching Income'),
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
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: distributorProvider.getMatchingIncomeReportlModel.length,
                  itemBuilder: (context, index) {
                    final voucher = distributorProvider.getMatchingIncomeReportlModel[index];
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
                        elevation: 1,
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
                                    flex: 4,
                                    child: Text(
                                      'Payout Id :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,

                                    child: Text(
                                      '${voucher.payoutId}', // Credit Amount
                                      style: Theme.of(context).textTheme.bodyMedium,
                                    ),
                                  ),

                                  InkWell(
                                    onTap: () async{
                                      // Add your print functionality or any other action here
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => MatchingIncomePrintScreen(
                                            payoutId: voucher.payoutId, // Pass the dynamic payoutId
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
                              const SizedBox(height: 4),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      'Payout Date :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.payoutDate}', // Debit Amount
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
                              const SizedBox(height: 4),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      'Paid Status:',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.paidStatus}', // Particulars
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
                                        '${voucher.paidDate}', // Particulars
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
                                        'LSide PV :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                          '${voucher.lsidePv}', // Particulars
                                          style: Theme.of(context).textTheme.bodyMedium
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
                                        'RSide PV :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.rsidePv}', // Voucher Date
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
                                        'Matching PV :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.matchingPv}', // Balance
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
                                        'Matching Income :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.matchingIncome}', // Balance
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
                                        'Magnetic Club Bonus:',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.magnetiseClubbonus}', // Balance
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
                                        'Level Income :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.levelIncome}', // Balance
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
                                        'Mentorship Incentive :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    // Expanded(
                                    //   flex: 3,
                                    //   child: InkWell(
                                    //     onTap:()async{
                                    //
                                    //       Navigator.push(context,MaterialPageRoute(builder:(context)=>MentorshipIncentiveScreen(payoutid:voucher.payoutId,)));
                                    //     },
                                    //     child: Text(
                                    //         '${voucher.mentorshipIncentive.toStringAsFixed(2)}', // Balance
                                    //         style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold,
                                    //             color:Colors.blue,
                                    //             decoration:TextDecoration.underline,
                                    //             decorationColor:Colors.blue)
                                    //     ),
                                    //   ),
                                    // ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.mentorshipIncentive}', // Balance
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                // Row(
                                //   crossAxisAlignment: CrossAxisAlignment.start,
                                //   children: [
                                //     Expanded(
                                //       flex: 3,
                                //       child: Text(
                                //         'Direct Income :',
                                //         style: Theme.of(context)
                                //             .textTheme
                                //             .bodyMedium
                                //             ?.copyWith(fontWeight: FontWeight.bold),
                                //       ),
                                //     ),
                                //     Expanded(
                                //       flex: 3,
                                //       child: Text(
                                //         '${voucher.directincome}', // Balance
                                //         style: Theme.of(context).textTheme.bodyMedium,
                                //       ),
                                //     ),
                                //   ],
                                // ),

                              ]
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              // BottomSheet(
              //   onClosing: () {},
              //   builder: (context) {
              //     return Container(
              //       decoration: BoxDecoration(
              //         color: context.colorScheme.secondary.withOpacity(0.05),
              //       ),
              //       padding: AppTheme.boxPadding * 1.5,
              //       height: 170,
              //       child: Column(
              //         children: [
              //           Column(
              //             crossAxisAlignment: CrossAxisAlignment.stretch,
              //             children: [
              //               AppTheme.verticalSpacing(),
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                 children: [
              //                   Text(
              //                     'Total FBV',
              //                     style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
              //                   ),
              //                   Text(
              //                     totalFBV.toString(),
              //                     style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
              //                   ),
              //                 ],
              //               ),
              //
              //               AppTheme.verticalSpacing(),
              //               Divider(
              //                 color: Colors.grey.shade300,
              //               ),
              //               AppTheme.verticalSpacing(),
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                 children: [
              //                   Text(
              //                     'Total RBV',
              //                     style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
              //                   ),
              //                   Text(
              //                     totalRBV.toString(),
              //                     style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
              //                   ),
              //                 ],
              //               ),
              //               AppTheme.verticalSpacing(),
              //               Divider(
              //                 color: Colors.grey.shade300,
              //               ),
              //               AppTheme.verticalSpacing(),
              //               Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                 children: [
              //                   Text(
              //                     'Total Bill Value',
              //                     style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
              //                   ),
              //                   Text(
              //                     totalOrderValue.toString(),
              //                     style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
              //                   ),
              //                 ],
              //               ),
              //             ],
              //           ),
              //         ],
              //       ),
              //     );
              //   },
              // ),
            ],
          ),
        )
    );
  }
}





















//
//
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../providers/distributor_provider.dart';
// import '../../../theme/app_theme.dart';
// import 'matching_income_print_screen.dart';
// import 'mentorship_incentive.dart';
//
// class MatchingIncomeDetailscreen extends StatefulWidget {
//   final String strDate;
//   final String endDate;
//
//   const MatchingIncomeDetailscreen({super.key, required this.strDate, required this.endDate});
//
//   @override
//   State<MatchingIncomeDetailscreen> createState() => _MatchingIncomeDetailscreenState();
// }
//
// class _MatchingIncomeDetailscreenState extends State<MatchingIncomeDetailscreen> {
//   bool isLoading = true;
//   bool noDataFound = false;
//   int? selectedIndex;
//   Future<void> _fetchOrderDetails() async {
//     setState(() {
//       isLoading = true;
//     });
//
//     try {
//       await context.read<DistributorProvider>().fetchMatchingIncomeListTable(
//         strDate: widget.strDate,
//         endDate: widget.endDate,
//       );
//
//       setState(() {
//         isLoading = false;
//         noDataFound = context.read<DistributorProvider>().getMatchingIncomeReportlModel.isEmpty;
//       });
//
//
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//         noDataFound = true;
//       });
//       print('Error fetching data: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final distributorProvider = Provider.of<DistributorProvider>(context);
//     return SafeArea(
//         child: Scaffold(
//           appBar: AppBar(
//             title: const Text('Matching Income'),
//           ),
//           body: isLoading
//           ?Center(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const CircularProgressIndicator(),
//                 const SizedBox(width: 16),
//                 Text(
//                   'Please Wait...',
//                   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           )
//               : noDataFound
//               ? Center(
//             child: Text(
//               'No data found',
//               style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                 color: Colors.black,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           )
//               : Column(
//             children: [
//               Expanded(
//                 child:  ListView.builder(
//                   shrinkWrap: true,
//                   itemCount: distributorProvider.getMatchingIncomeReportlModel.length,
//                   itemBuilder: (context, index) {
//                     final voucher = distributorProvider.getMatchingIncomeReportlModel[index];
//                     bool isSelected = selectedIndex == index; // Check if the current item is selected
//                     return GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           if (selectedIndex == index) {
//                             selectedIndex = null; // Collapse if the same item is clicked again
//                           } else {
//                             selectedIndex = index; // Expand the clicked item
//                           }
//                         });
//                       },
//                       child: Card(
//                         elevation: 1,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(AppTheme.radius),
//                         ),
//                         child: Padding(
//                           padding: AppTheme.boxPadding,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Expanded(
//                                     flex: 4,
//                                     child: Text(
//                                       'Payout Id :',
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .bodyMedium
//                                           ?.copyWith(fontWeight: FontWeight.bold),
//                                     ),
//                                   ),
//                                   Expanded(
//                                     flex: 3,
//
//                                     child: Text(
//                                       '${voucher.payoutId}', // Credit Amount
//                                       style: Theme.of(context).textTheme.bodyMedium,
//                                     ),
//                                   ),
//
//                                   InkWell(
//                                     onTap: () async{
//                                       // Add your print functionality or any other action here
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) => MatchingIncomePrintScreen(
//                                             payoutId: voucher.payoutId, // Pass the dynamic payoutId
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                     child: Text(
//                                       'Print',
//                                       style: TextStyle(
//                                           color: Colors.blue, // Set the text color to blue
//                                           decoration: TextDecoration.underline,
//                                           decorationColor: Colors.blue// Optional: Adds underline for clickable appearance
//                                       ),
//                                     ),
//                                   ),
//
//                                 ],
//                               ),
//                               const SizedBox(height: 4),
//                               Row(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Expanded(
//                                     flex: 3,
//                                     child: Text(
//                                       'Payout Date :',
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .bodyMedium
//                                           ?.copyWith(fontWeight: FontWeight.bold),
//                                     ),
//                                   ),
//                                   Expanded(
//                                     flex: 3,
//                                     child: Text(
//                                       '${voucher.payoutDate}', // Debit Amount
//                                       style: Theme.of(context).textTheme.bodyMedium,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 4),
//                               Row(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Expanded(
//                                     flex: 3,
//                                     child: Text(
//                                       'Total Amount :',
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .bodyMedium
//                                           ?.copyWith(fontWeight: FontWeight.bold),
//                                     ),
//                                   ),
//                                   Expanded(
//                                     flex: 3,
//                                     child: Text(
//                                       '${voucher.totalAmount}', // Balance
//                                       style: Theme.of(context).textTheme.bodyMedium,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 4),
//                               Row(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Expanded(
//                                     flex: 3,
//                                     child: Text(
//                                       'Paid Status:',
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .bodyMedium
//                                           ?.copyWith(fontWeight: FontWeight.bold),
//                                     ),
//                                   ),
//                                   Expanded(
//                                     flex: 3,
//                                     child: Text(
//                                       '${voucher.paidStatus}', // Particulars
//                                       style: Theme.of(context).textTheme.bodyMedium,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//
//
//
//                               if (isSelected) ...[
//
//                                 const SizedBox(height: 4),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         'Paid Date :',
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .bodyMedium
//                                             ?.copyWith(fontWeight: FontWeight.bold),
//                                       ),
//                                     ),
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         '${voucher.paidDate}', // Particulars
//                                         style: Theme.of(context).textTheme.bodyMedium,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                                 const SizedBox(height: 4),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         'LSide FBV :',
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .bodyMedium
//                                             ?.copyWith(fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                     ),
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                           '${voucher.lsidePv}', // Particulars
//                                           style: Theme.of(context).textTheme.bodyMedium
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         'RSide FBV :',
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .bodyMedium
//                                             ?.copyWith(fontWeight: FontWeight.bold),
//                                       ),
//                                     ),
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         '${voucher.rsidePv}', // Voucher Date
//                                         style: Theme.of(context).textTheme.bodyMedium,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                                 const SizedBox(height: 4),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         'Matching FBV :',
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .bodyMedium
//                                             ?.copyWith(fontWeight: FontWeight.bold),
//                                       ),
//                                     ),
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         '${voucher.matchingPv}', // Balance
//                                         style: Theme.of(context).textTheme.bodyMedium,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                                 const SizedBox(height: 4),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         'Matching Income :',
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .bodyMedium
//                                             ?.copyWith(fontWeight: FontWeight.bold),
//                                       ),
//                                     ),
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         '${voucher.matchingIncome}', // Balance
//                                         style: Theme.of(context).textTheme.bodyMedium,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         'Mentorship Incentive :',
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .bodyMedium
//                                             ?.copyWith(fontWeight: FontWeight.bold),
//                                       ),
//                                     ),
//                                     Expanded(
//                                       flex: 3,
//                                       child: InkWell(
//                                         onTap:()async{
//
//                                           Navigator.push(context,MaterialPageRoute(builder:(context)=>MentorshipIncentiveScreen(payoutid:voucher.payoutId,)));
//                                         },
//                                         child: Text(
//                                             '${voucher.mentorshipIncentive.toStringAsFixed(2)}', // Balance
//                                             style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold,
//                                                 color:Colors.blue,
//                                                 decoration:TextDecoration.underline,
//                                                 decorationColor:Colors.blue)
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         'Direct Income :',
//                                         style: Theme.of(context)
//                                             .textTheme
//                                             .bodyMedium
//                                             ?.copyWith(fontWeight: FontWeight.bold),
//                                       ),
//                                     ),
//                                     Expanded(
//                                       flex: 3,
//                                       child: Text(
//                                         '${voucher.directincome}', // Balance
//                                         style: Theme.of(context).textTheme.bodyMedium,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                               ]
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           )
//         )
//     );
//   }
//
//
// }