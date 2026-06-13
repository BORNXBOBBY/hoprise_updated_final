// import 'package:dayjoyapp/theme/app_theme.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../providers/distributor_provider.dart';
//
// class SponsorUseriddetail extends StatefulWidget {
//   final String Userid;
//   final String strDate;
//   final String endDate;
//   final String distno;
//
//   const SponsorUseriddetail({super.key, required this.Userid, required this.strDate, required this.endDate, required this.distno});
//
//
//
//
//
//
//   @override
//   State<SponsorUseriddetail> createState() => _SponsorUseriddetailState();
// }
//
// class _SponsorUseriddetailState extends State<SponsorUseriddetail> {
//   bool showuseriddata = false;
//   bool isLoading = true;
//   bool noDataFound = false;
//   int? selectedIndex;
//   double totalRBV = 0.0;
//   double totalFBV = 0.0;
//   double totalOrderValue = 0.0;
//   bool isDistnoDataLoaded = false;  // Track whether distno data is loaded
//   String username = ''; // Variable to hold the username
//   // String? selectedUserId;
//   List<String> selectedUserIds = []; // List to hold selected User IDs
//
//
//   @override
//   void initState() {
//     super.initState();
//      _fetchOrderDetails();
//       _fetchDistnoData();
//   }
//
//
//   Future<void> _fetchDistnoData() async {
//     try {
//       await context.read<DistributorProvider>().fetchDistnodata(userId: widget.Userid); // Pass userId here
//
//     } catch (e) {
//       print('Error fetching distno data: $e');
//     }
//   }
//
//   Future<void> _fetchOrderDetails() async {
//     setState(() {
//       isLoading = true;
//     });
//
//     try {
//       await context.read<DistributorProvider>().fetchSponsorTeasmReportTable(
//         strDate: widget.strDate,
//         endDate: widget.endDate,
//         distno:widget.distno
//
//       );
//
//       setState(() {
//         isLoading = false;
//         noDataFound = context.read<DistributorProvider>().getSponsorTeamReportModel.isEmpty;
//       });
//
//       totalRBV = 0.0;
//       totalFBV = 0.0;
//       totalOrderValue = 0.0;
//
//       // Calculate totals based on the fetched data
//       for (var item in context.read<DistributorProvider>().getSponsorTeamReportModel) {
//         totalRBV += item.totalBv ?? 0.0;
//         totalFBV += item.totalPv ?? 0.0;
//         // totalOrderValue += item.billValue ?? 0.0;
//       }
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
//     final sponsordata = distributorProvider.getSponsorTeamReportModel;
//     final data = distributorProvider.getdistno;
//
//
//     return SafeArea(
//         child: Scaffold(
//             appBar: AppBar(title: const Text('PURCHASE LIST'),),
//             body:
//             isLoading
//                 ? Center(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const CircularProgressIndicator(),
//                   const SizedBox(width: 16),
//                   Text(
//                     'Please Wait...',
//                     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             )
//                 : noDataFound
//                 ? Center(
//               child: Text(
//                 'No data found',
//                 style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             )
//                 : Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   Text(
//                     selectedUserIds.isEmpty
//                         ? ''
//                         : selectedUserIds.join('>> '),
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 15,color: Colors.blue
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Expanded(
//                     child:  ListView.builder(
//                       shrinkWrap: true,
//                       itemCount: distributorProvider.getSponsorTeamReportModel.length,
//                       itemBuilder: (context, index) {
//                         final voucher = distributorProvider.getSponsorTeamReportModel[index];
//                         bool isSelected = selectedIndex == index; // Check if the current item is selected
//                         return GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               if (selectedIndex == index) {
//                                 selectedIndex = null; // Collapse if the same item is clicked again
//                               } else {
//                                 selectedIndex = index;
//                                 String selectedUserId = voucher.username ?? '';
//                                 // selectedUserIds.add(selectedUserId);
//                                 // _fetchDistnoData(selectedUserId); // Expand the clicked item
//                               }
//                             });
//                           },
//                           child: Card(
//                             elevation: 3,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(AppTheme.radius),
//                             ),
//                             child: Padding(
//                               padding: AppTheme.boxPadding,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   GestureDetector(
//                                     onTap: () {
//                                       setState(() {
//                                         if (!selectedUserIds.contains(voucher.username)) {
//                                           selectedUserIds.add(voucher.username ?? '');
//                                         }
//                                       });
//                                     },
//                                     child: Row(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             'User ID :',
//                                             style: Theme.of(context)
//                                                 .textTheme
//                                                 .bodyMedium
//                                                 ?.copyWith(fontWeight: FontWeight.bold),
//                                           ),
//                                         ),
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             '${voucher.username}', // Credit Amount
//                                             style: Theme.of(context).textTheme.bodyMedium,
//                                           ),
//                                         ),
//
//                                       ],
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Row(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Expanded(
//                                         flex: 3,
//                                         child: Text(
//                                           'Name :',
//                                           style: Theme.of(context)
//                                               .textTheme
//                                               .bodyMedium
//                                               ?.copyWith(fontWeight: FontWeight.bold),
//                                         ),
//                                       ),
//                                       Expanded(
//                                         flex: 3,
//                                         child: Text(
//                                           '${voucher.name}', // Debit Amount
//                                           style: Theme.of(context).textTheme.bodyMedium,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//
//                                   const SizedBox(height: 4),
//                                   Row(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Expanded(
//                                         flex: 3,
//                                         child: Text(
//                                           'TOTAL FBV :',
//                                           style: Theme.of(context)
//                                               .textTheme
//                                               .bodyMedium
//                                               ?.copyWith(fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                       ),
//                                       Expanded(
//                                         flex: 3,
//                                         child: Text(
//                                             '${voucher.totalPv}', // Particulars
//                                             style: Theme.of(context).textTheme.bodyMedium
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Row(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Expanded(
//                                         flex: 3,
//                                         child: Text(
//                                           'SELF RBV :',
//                                           style: Theme.of(context)
//                                               .textTheme
//                                               .bodyMedium
//                                               ?.copyWith(fontWeight: FontWeight.bold),
//                                         ),
//                                       ),
//                                       Expanded(
//                                         flex: 3,
//                                         child: Text(
//                                           '${voucher.selfBv}', // Voucher Date
//                                           style: Theme.of(context).textTheme.bodyMedium,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//
//
//                                   if (isSelected) ...[
//
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             'GROUP RBV :',
//                                             style: Theme.of(context)
//                                                 .textTheme
//                                                 .bodyMedium
//                                                 ?.copyWith(fontWeight: FontWeight.bold),
//                                           ),
//                                         ),
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             '${voucher.groupBv}', // Particulars
//                                             style: Theme.of(context).textTheme.bodyMedium,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             '(SELF+GROUP) RBV :',
//                                             style: Theme.of(context)
//                                                 .textTheme
//                                                 .bodyMedium
//                                                 ?.copyWith(fontWeight: FontWeight.bold),
//                                           ),
//                                         ),
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             '${voucher.selfGroupBv}', // Particulars
//                                             style: Theme.of(context).textTheme.bodyMedium,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//
//
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             'BONUS RBV :',
//                                             style: Theme.of(context)
//                                                 .textTheme
//                                                 .bodyMedium
//                                                 ?.copyWith(fontWeight: FontWeight.bold),
//                                           ),
//                                         ),
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             '${voucher.bonusBv}', // Balance
//                                             style: Theme.of(context).textTheme.bodyMedium,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             'Total RBV :',
//                                             style: Theme.of(context)
//                                                 .textTheme
//                                                 .bodyMedium
//                                                 ?.copyWith(fontWeight: FontWeight.bold),
//                                           ),
//                                         ),
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             '${voucher.totalBv}', // Particulars
//                                             style: Theme.of(context).textTheme.bodyMedium,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             'RANK :',
//                                             style: Theme.of(context)
//                                                 .textTheme
//                                                 .bodyMedium
//                                                 ?.copyWith(fontWeight: FontWeight.bold),
//                                           ),
//                                         ),
//                                         Expanded(
//                                           flex: 3,
//                                           child: Text(
//                                             '${voucher.rank}', // Balance
//                                             style: Theme.of(context).textTheme.bodyMedium,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ]
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                   BottomSheet(
//                     onClosing: () {},
//                     builder: (context) {
//                       return Container(
//                         decoration: BoxDecoration(
//                           color: context.colorScheme.secondary.withOpacity(0.05),
//                         ),
//                         padding: AppTheme.boxPadding * 1.5,
//                         height: 170,
//                         child: Column(
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.stretch,
//                               children: [
//                                 AppTheme.verticalSpacing(),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       'Total FBV',
//                                       style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
//                                     ),
//                                     Text(
//                                       totalFBV.toString(),
//                                       style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
//                                     ),
//                                   ],
//                                 ),
//
//                                 AppTheme.verticalSpacing(),
//                                 Divider(
//                                   color: Colors.grey.shade300,
//                                 ),
//                                 AppTheme.verticalSpacing(),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       'Total RBV',
//                                       style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
//                                     ),
//                                     Text(
//                                       totalRBV.toString(),
//                                       style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
//                                     ),
//                                   ],
//                                 ),
//                                 AppTheme.verticalSpacing(),
//                                 Divider(
//                                   color: Colors.grey.shade300,
//                                 ),
//                                 AppTheme.verticalSpacing(),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       'Total Bill Value',
//                                       style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
//                                     ),
//                                     Text(
//                                       totalOrderValue.toString(),
//                                       style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             )
//         )
//     );
//   }
// }
