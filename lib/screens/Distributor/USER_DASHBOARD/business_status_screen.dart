import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../constants/assets.dart';
import '../../../providers/distributor_provider.dart';
import '../../../widgets/button.dart';

class BusinessStatusScreen extends StatefulWidget {
  const BusinessStatusScreen({super.key});

  @override
  State<BusinessStatusScreen> createState() => _BusinessStatusScreenState();
}

class _BusinessStatusScreenState extends State<BusinessStatusScreen> {
  bool _isContainerVisible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final distributorProvider = context.read<DistributorProvider>();
      await distributorProvider.fetchCurrentMonthBusiness();
      await distributorProvider.gettodayCurrentbusinessdata();
    });
  }
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<DistributorProvider>(context);
    var points = provider.currentMonthBusinessStatusModel;
    var data = provider.gettodaybusinessmodel;

    double leftTotal = 0;
    double rightTotal  = 0;
    for(var item in data){
      leftTotal += item.lSide ?? 0.0;
      rightTotal += item.rSide ?? 0.0;
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BUSINESS STATUS',
        ),
      ),
      body: Container(
        // padding: AppTheme.boxPadding,
        child: SingleChildScrollView(
          padding: AppTheme.boxPadding,
          // height: context.screenHeight,
          // width: context.screenWidth,
          child: Column(
            children: [
              AppTheme.verticalSpacing(),
              Container(
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radius),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: AppTheme.boxPadding,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                          ),
                          gradient: LinearGradient(
                            colors: [Color(0xFF2E5941), Color(0xFFFF2124)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Current Week Business Status',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: EdgeInsets.all(12),
                            child: Table(
                              border: TableBorder.all(color: Colors.grey.shade300, width: 1),
                              columnWidths: {
                                0: FlexColumnWidth(1),
                                1: FlexColumnWidth(1),
                                2: FlexColumnWidth(1),
                              },
                              children: [
                                // Table Headers
                                TableRow(
                                  decoration: BoxDecoration(color: Colors.grey.shade200),
                                  children: [
                                    tableCell(" ", isHeader: true),
                                    tableCell("Left Side", isHeader: true),
                                    tableCell("Right Side", isHeader: true),
                                  ],
                                ),
                                // Data Rows
                                for (var item in data)
                                  TableRow(
                                    children: [
                                      tableCell(item.remark),
                                      tableCell(item.lSide.toStringAsFixed(2),),
                                      tableCell(item.rSide.toStringAsFixed(2),),
                                    ],
                                  ),
                                // Total Row
                                TableRow(
                                  decoration: BoxDecoration(color: Colors.grey.shade300),
                                  children: [
                                    tableCell("Total", isBold: true),
                                    tableCell(leftTotal.toStringAsFixed(2), isBold: true),
                                    tableCell(rightTotal.toStringAsFixed(2), isBold: true),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      )

                    ],
                  ),
                ),
              ),
              AppTheme.verticalSpacing(),
              // Container(
              //   child: Card(
              //     color: Colors.white,
              //     shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.circular(AppTheme.radius),
              //     ),
              //     child: Column(
              //       children: [
              //         Container(
              //           width: double.infinity,
              //           padding: AppTheme.boxPadding,
              //           decoration: const BoxDecoration(
              //             borderRadius: BorderRadius.only(
              //               topLeft: Radius.circular(15),
              //               topRight: Radius.circular(15),
              //             ),
              //             gradient: LinearGradient(
              //               colors: [Color(0xFF2E5941), Color(0xFFFF2124)],
              //               begin: Alignment.topLeft,
              //               end: Alignment.bottomRight,
              //             ),
              //           ),
              //           child: Align(
              //             alignment: Alignment.centerLeft,
              //             child: Text(
              //               'Current Month Business Status',
              //               style: Theme.of(context)
              //                   .textTheme
              //                   .titleMedium
              //                   ?.copyWith(
              //                 color: Colors.white,
              //               ),
              //             ),
              //           ),
              //         ),
              //         Padding(
              //           padding: AppTheme.boxPadding,
              //           child: Column(
              //             children: [
              //               Padding(
              //                 padding: AppTheme.boxPadding,
              //                 child: Row(
              //                   crossAxisAlignment: CrossAxisAlignment.start,
              //                   mainAxisAlignment:
              //                   MainAxisAlignment.spaceBetween,
              //                   children: [
              //                     Expanded(
              //                       child: Row(
              //                         children: [
              //                           Container(
              //                             height: 50,
              //                             width: 50,
              //                             decoration: BoxDecoration(
              //                               borderRadius:
              //                               BorderRadius.circular(10),
              //                               color: Color(0xFFD7F9EF),
              //                             ),
              //                             child: Center(
              //                               child: SvgPicture.asset(
              //                                 Assets.graphfourth,
              //                                 height: 30,
              //                               ),
              //                             ),
              //                           ),
              //                           AppTheme.horizontalSpacing(),
              //                           Column(
              //                             crossAxisAlignment:
              //                             CrossAxisAlignment.start,
              //                             children: [
              //                               Text(
              //                                 points?.monthBv.first.usernameA
              //                                     .replaceAll(
              //                                     " -", "\n-") ??
              //                                     "",
              //                                 style: Theme.of(context)
              //                                     .textTheme
              //                                     .titleSmall,
              //                                 maxLines: 2,
              //                                 overflow: TextOverflow.ellipsis,
              //                                 softWrap: true,
              //                               ),
              //                               Text(
              //                                 points?.monthBv.first
              //                                     .usernameABv ??
              //                                     "",
              //                                 style: Theme.of(context)
              //                                     .textTheme
              //                                     .labelSmall,
              //                               ),
              //                             ],
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                     Expanded(
              //                       child: Row(
              //                         mainAxisAlignment: MainAxisAlignment.end,
              //                         children: [
              //                           Container(
              //                             height: 50,
              //                             width: 50,
              //                             decoration: BoxDecoration(
              //                               borderRadius:
              //                               BorderRadius.circular(10),
              //                               color: Color(0xFFEEE5FF),
              //                             ),
              //                             child: Center(
              //                               child: SvgPicture.asset(
              //                                 Assets.graphsecond,
              //                                 height: 30,
              //                               ),
              //                             ),
              //                           ),
              //                           AppTheme.horizontalSpacing(),
              //                           Column(
              //                             crossAxisAlignment:
              //                             CrossAxisAlignment.start,
              //                             children: [
              //                               Text(
              //                                 points?.monthBv.first.usernameB ??
              //                                     "",
              //                                 style: Theme.of(context)
              //                                     .textTheme
              //                                     .titleSmall,
              //                               ),
              //                               Text(
              //                                 points?.monthBv.first
              //                                     .usernameBBv ??
              //                                     "",
              //                                 style: Theme.of(context)
              //                                     .textTheme
              //                                     .labelSmall,
              //                               ),
              //                             ],
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ],
              //                 ),
              //               ),
              //               AppTheme.horizontalSpacing(),
              //             ],
              //           ),
              //         ),
              //         Divider(
              //           thickness: 1,
              //           color: Color(0xFFE6E6E6),
              //         ),
              //         Padding(
              //           padding: AppTheme.boxPadding,
              //           child: Column(
              //             children: [
              //               // First Item
              //               Padding(
              //                 padding: AppTheme.boxPadding,
              //                 child: Row(
              //                   crossAxisAlignment: CrossAxisAlignment.center,
              //                   mainAxisAlignment:
              //                   MainAxisAlignment.spaceBetween,
              //                   children: [
              //                     Row(
              //                       children: [
              //                         Column(
              //                           crossAxisAlignment:
              //                           CrossAxisAlignment.start,
              //                           children: [
              //                             Text(
              //                               points?.monthBv.first
              //                                   .usernameTotal ??
              //                                   "",
              //                               style: Theme.of(context)
              //                                   .textTheme
              //                                   .titleMedium,
              //                             ),
              //                           ],
              //                         ),
              //                       ],
              //                     ),
              //                     Row(
              //                       mainAxisAlignment: MainAxisAlignment.center,
              //                       children: [
              //                         Column(
              //                           crossAxisAlignment:
              //                           CrossAxisAlignment.start,
              //                           children: [
              //                             Text(
              //                               points?.monthBv.first
              //                                   .usernameTotalBv ??
              //                                   "",
              //                               style: Theme.of(context)
              //                                   .textTheme
              //                                   .titleMedium,
              //                             ),
              //                           ],
              //                         ),
              //                       ],
              //                     ),
              //                   ],
              //                 ),
              //               ),
              //             ],
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),

              Container(
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radius),
                  ),
                  child: Column(
                    children: [
                      // --- Header Section ---
                      Container(
                        width: double.infinity,
                        padding: AppTheme.boxPadding,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                          ),
                          gradient: LinearGradient(
                            colors: [Color(0xFF2E5941), Color(0xFFFF2124)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'CUR. MONTH REPURCHASE PV',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      // --- 1. Left Side Section ---
                      Padding(
                        padding: AppTheme.boxPadding,
                        child: Column(
                          children: [
                            Padding(
                              padding: AppTheme.boxPadding,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 50, width: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: const Color(0xFFD7F9EF),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(Assets.graphfourth, height: 30),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: AppTheme.boxPadding,
                                      child: Text(
                                        'Left Side PV', // Label
                                        style: Theme.of(context).textTheme.titleSmall,
                                      ),
                                    ),
                                  ),
                                  // Yahan Text + Value dono hain
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        points?.monthBv.first.usernameA.replaceAll(" -", "") ?? "",
                                        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.grey),
                                      ),
                                      Text(
                                        points?.monthBv.first.usernameABv ?? "0",
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Divider(thickness: 1, color: Color(0xFFE6E6E6)),
                          ],
                        ),
                      ),

                      // --- 2. Right Side Section ---
                      Padding(
                        padding: AppTheme.boxPadding,
                        child: Column(
                          children: [
                            Padding(
                              padding: AppTheme.boxPadding,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 50, width: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: const Color(0xFFEEE5FF),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(Assets.graphsecond, height: 30),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: AppTheme.boxPadding,
                                      child: Text(
                                        'Right Side PV', // Label
                                        style: Theme.of(context).textTheme.titleSmall,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        points?.monthBv.first.usernameB ?? "",
                                        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.grey),
                                      ),
                                      Text(
                                        points?.monthBv.first.usernameBBv ?? "0",
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Divider(thickness: 1, color: Color(0xFFE6E6E6)),
                          ],
                        ),
                      ),

                      // --- 3. Total Section ---
                      Padding(
                        padding: AppTheme.boxPadding,
                        child: Column(
                          children: [
                            Padding(
                              padding: AppTheme.boxPadding,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 50, width: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: const Color(0xFFFFE1BE),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(Assets.graphthird, height: 30),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: AppTheme.boxPadding,
                                      child: Text(
                                        'Total PV', // Label
                                        style: Theme.of(context).textTheme.titleSmall,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        points?.monthBv.first.usernameTotal ?? "Total",
                                        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.grey),
                                      ),
                                      Text(
                                        points?.monthBv.first.usernameTotalBv ?? "0",
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // AppTheme.verticalSpacing(),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.end,
              //   children: [
              //     CustomElevatedIconBtn(
              //       onPressed: () {
              //         // Toggle the visibility of the container
              //         setState(() {
              //           _isContainerVisible = !_isContainerVisible;
              //         });
              //       },
              //       text: 'Eligible Points',
              //       icon: Icons.sunny,
              //       iconColor: Colors.orange,
              //       color: Colors.black,
              //       textColor: Colors.white,
              //       textSize: 10.0,
              //     ),
              //   ],
              // ),
              // AppTheme.verticalSpacing(),
              // if (_isContainerVisible) ...[
              //   Container(
              //     height: 300,
              //     child: Card(
              //       color: Colors.white,
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(AppTheme.radius),
              //       ),
              //       child: Padding(
              //         padding: AppTheme.boxPadding,
              //         child: ListView.builder(
              //           itemCount: points?.monthPoint.length ?? 0,
              //           itemBuilder: (context, index) {
              //             return Padding(
              //               padding: const EdgeInsets.symmetric(vertical: 8.0),
              //               child: Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                 children: [
              //                   Text(
              //                     '${points?.monthPoint[index].pointName} :  ',
              //                     style:
              //                     context.textTheme.titleMedium?.copyWith(
              //                       fontWeight: FontWeight.bold,
              //                     ),
              //                   ),
              //                   Text(
              //                       points?.monthPoint[index].pointValue ?? ""),
              //                 ],
              //               ),
              //             );
              //           },
              //         ),
              //       ),
              //     ),
              //   ),
              // ]
            ],
          ),
        ),
      ),
    );
  }

  Widget tableCell(String text, {bool isHeader = false, bool isBold = false}) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: isHeader ? 16 : 14,
          fontWeight: isBold ? FontWeight.bold : (isHeader ? FontWeight.w600 : FontWeight.normal),
          color: isHeader ? Colors.black : Colors.black87,
        ),
      ),
    );
  }
}