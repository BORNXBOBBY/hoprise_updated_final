import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../constants/assets.dart';
import '../../providers/distributor_provider.dart';
import 'package:hoprise/theme/app_theme.dart';

class MyDetailsScreen extends StatefulWidget {
  const MyDetailsScreen({Key? key}) : super(key: key);

  @override
  State<MyDetailsScreen> createState() => _MyDetailsScreenState();
}

class _MyDetailsScreenState extends State<MyDetailsScreen> {
  @override
  void initState() {
    super.initState();
    // Using addPostFrameCallback to ensure context is available
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final distributorProvider = context.read<DistributorProvider>();
      await distributorProvider.fetchMySelfDetails();
      await distributorProvider.fetchMyCarrierDetails();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final dashboardDetails = distributorProvider.dashboardMyDetails;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Details'),
      ),
      body: Container(
        child: SingleChildScrollView(
          padding: AppTheme.boxPadding,
          child: Column(
            children: [
              // Self Details Table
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
                            'Self Details',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      // Check if dashboardDetails is null before displaying the Table
                      if (dashboardDetails != null) ...[
                        Table(
                          border: TableBorder(
                            horizontalInside:
                            BorderSide(color: Color(0xFFE6E6E6), width: 1),
                            verticalInside: const BorderSide(
                                color: Color(0xFFE6E6E6), width: 1),
                            top: const BorderSide(
                                color: Color(0xFFE6E6E6), width: 1),
                            bottom: const BorderSide(
                                color: Color(0xFFE6E6E6), width: 1),
                            left: const BorderSide(
                                color: Color(0xFFE6E6E6), width: 1),
                            right: const BorderSide(
                                color: Color(0xFFE6E6E6), width: 1),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                            ),
                          ),
                          children: [
                            TableRow(
                              children: [
                                _buildGridCell(
                                    'Join Date', dashboardDetails.joinDate),
                                _buildGridCell(
                                    'Status ID',
                                    dashboardDetails.idStatus
                                        .toString()), // Ensure toString() for non-string types

                                _buildGridCell('Package Name',
                                    dashboardDetails.packageName),
                              ],
                            ),
                            TableRow(
                              children: [
                                _buildGridCell('Activation Date',
                                    dashboardDetails.activationDate),
                                _buildGridCell(
                                    'Total Activations',
                                    dashboardDetails.totalActivation
                                        .toString()), // Ensure toString() for non-string types
                                _buildGridCell(
                                    'Left Side Active',
                                    dashboardDetails.lsideActive
                                        .toString()), // Ensure toString() for non-string types
                              ],
                            ),
                            TableRow(
                              children: [
                                _buildGridCell(
                                    'Right Side Active',
                                    dashboardDetails.rsideActive
                                        .toString()), // Ensure toString() for non-string types
                                _buildGridCell(
                                    'Self PV',
                                    dashboardDetails.selfPv
                                        .toString()), // Ensure toString() for non-string types
                                _buildGridCell(
                                    'KYC Status', dashboardDetails.kycStatus),
                              ],
                            ),
                          ],
                        ),
                      ] else ...[
                        // Placeholder if dashboardDetails is null
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            'No details available yet.',
                            textAlign: TextAlign.center,
                            // style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            //   color: Colors.black54, // Optional styling for placeholder
                            // ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              AppTheme.verticalSpacing(),
              // Carrier Status
              Container (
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
                            'Total Joining PV',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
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
                                    height: 50,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Color(0xFFFFDACB),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        Assets.graphfirst,
                                        height: 30,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: AppTheme.boxPadding,
                                      child: Text(
                                        'Left Side PV',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 130,
                                    child: Text(
                                      dashboardDetails?.curMonthSelfBv??"",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall,
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              thickness: 1,
                              color: Color(0xFFE6E6E6),
                            ),
                          ],
                        ),
                      ),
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
                                    height: 50,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Color(0xFFAABFFF),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        Assets.graphsecond,
                                        height: 30,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: AppTheme.boxPadding,
                                      child: Text(
                                        'Right Side PV',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 130,
                                    child: Text(
                                      dashboardDetails?.curMonthDownBv??"",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall,
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              thickness: 1,
                              color: Color(0xFFE6E6E6),
                            ),
                          ],
                        ),
                      ),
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
                                    height: 50,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Color(0xFFFFE1BE),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        Assets.graphthird,
                                        height: 30,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: AppTheme.boxPadding,
                                      child: Text(
                                        'Total PV',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 130,
                                    child: Text(
                                      dashboardDetails?.totalSelfBv??"",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall,
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              thickness: 1,
                              color: Color(0xFFE6E6E6),
                            ),
                          ],
                        ),
                      ),
                      // Padding(
                      //   padding: AppTheme.boxPadding,
                      //   child: Column(
                      //     children: [
                      //       Padding(
                      //         padding: AppTheme.boxPadding,
                      //         child: Row(
                      //           crossAxisAlignment: CrossAxisAlignment.center,
                      //           children: [
                      //             Container(
                      //               height: 50,
                      //               width: 50,
                      //               decoration: BoxDecoration(
                      //                 borderRadius: BorderRadius.circular(10),
                      //                 color: Color(0xFFE2FFBE),
                      //
                      //               ),
                      //               child: Center(
                      //                 child: SvgPicture.asset(
                      //                   Assets.graphfourth,
                      //                   height: 30,
                      //                 ),
                      //               ),
                      //             ),
                      //             Expanded(
                      //               child: Padding(
                      //                 padding: AppTheme.boxPadding,
                      //                 child: Text(
                      //                   'Total Bonus  RBV',
                      //                   style: Theme.of(context)
                      //                       .textTheme
                      //                       .titleSmall,
                      //                   textAlign: TextAlign.left,
                      //                 ),
                      //               ),
                      //             ),
                      //             Container(
                      //               width: 130,
                      //               child: Text(
                      //                 dashboardDetails?.totalBonusBv??"",
                      //                 style: Theme.of(context)
                      //                     .textTheme
                      //                     .titleSmall,
                      //                 textAlign: TextAlign.right,
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //       Divider(
                      //         thickness: 1,
                      //         color: Color(0xFFE6E6E6),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      // Padding(
                      //   padding: AppTheme.boxPadding,
                      //   child: Column(
                      //     children: [
                      //       Padding(
                      //         padding: AppTheme.boxPadding,
                      //         child: Row(
                      //           crossAxisAlignment: CrossAxisAlignment.center,
                      //           children: [
                      //             Container(
                      //               height: 50,
                      //               width: 50,
                      //               decoration: BoxDecoration(
                      //                 borderRadius: BorderRadius.circular(10),
                      //                 color: Color(0xFFEAECF0),
                      //               ),
                      //               child: Center(
                      //                 child: SvgPicture.asset(
                      //                   Assets.graphfifth,
                      //                   height: 30,
                      //                 ),
                      //               ),
                      //             ),
                      //             Expanded(
                      //               child: Padding(
                      //                 padding: AppTheme.boxPadding,
                      //                 child: Text(
                      //                   'Total Down  RBV',
                      //                   style: Theme.of(context)
                      //                       .textTheme
                      //                       .titleSmall,
                      //                   textAlign: TextAlign.left,
                      //                 ),
                      //               ),
                      //             ),
                      //             Container(
                      //               width: 130,
                      //               child: Text(
                      //                 dashboardDetails?.totalDownBv??"",
                      //                 style: Theme.of(context)
                      //                     .textTheme
                      //                     .titleSmall,
                      //                 textAlign: TextAlign.right,
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //       Divider(
                      //         thickness: 1,
                      //         color: Color(0xFFE6E6E6),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      // Padding(
                      //   padding: AppTheme.boxPadding,
                      //   child: Column(
                      //     children: [
                      //       Padding(
                      //         padding: AppTheme.boxPadding,
                      //         child: Row(
                      //           crossAxisAlignment: CrossAxisAlignment.center,
                      //           children: [
                      //             Container(
                      //               height: 50,
                      //               width: 50,
                      //               decoration: BoxDecoration(
                      //                 borderRadius: BorderRadius.circular(10),
                      //                 color: Color(0xFFDFE1FF),
                      //               ),
                      //               child: Center(
                      //                 child: SvgPicture.asset(
                      //                   Assets.graphsixth,
                      //                   height: 30,
                      //                 ),
                      //               ),
                      //             ),
                      //             Expanded(
                      //               child: Padding(
                      //                 padding: AppTheme.boxPadding,
                      //                 child: Text(
                      //                   'Rank',
                      //                   style: Theme.of(context)
                      //                       .textTheme
                      //                       .titleSmall,
                      //                   textAlign: TextAlign.left,
                      //                 ),
                      //               ),
                      //             ),
                      //             Container(
                      //               width: 130,
                      //               child: Text(
                      //                 dashboardDetails?.rank??"",
                      //                 style: Theme.of(context)
                      //                     .textTheme
                      //                     .titleSmall,
                      //                 textAlign: TextAlign.right,
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGridCell(String mainText, String subText,
      {bool isSecondIndex = false}) {
    return SizedBox(
      height: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              mainText,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          AppTheme.verticalSpacing(),
          Center(
            child: Text(
              subText,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color:
                isSecondIndex ? Colors.green : const Color(0xFF868889),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}