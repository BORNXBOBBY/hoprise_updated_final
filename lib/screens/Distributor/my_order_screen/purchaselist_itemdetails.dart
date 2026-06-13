// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../providers/distributor_provider.dart';
// import '../../../theme/app_theme.dart';
//
// class PurchaseListItemdetailScreen extends StatefulWidget {
//   final String BillNo;
//
//   const PurchaseListItemdetailScreen({super.key, required this.BillNo});
//
//   @override
//   State<PurchaseListItemdetailScreen> createState() => _PurchaseListItemdetailScreenState();
// }
//
// class _PurchaseListItemdetailScreenState extends State<PurchaseListItemdetailScreen> {
//   bool isLoading = true;
//   bool noDataFound = false;
//   late var PurchaseDetails;
//   int? selectedIndex;
//   @override
//   void initState() {
//     super.initState();
//     // Fetch the details when the screen is initialized
//     _fetchOrderDetails();
//   }
//   Future<void> _fetchOrderDetails() async {
//     var provider = Provider.of<DistributorProvider>(context, listen: false);
//     // Filter the order details using the passed order number
//     var data = provider.getPurchaseListTableModel;
//     PurchaseDetails = data.firstWhere(
//           (order) => order.billNo == widget.BillNo,
//       // Return null if no match is found
//     );
//
//     setState(() {
//       if (PurchaseDetails != null) {
//         isLoading = false;
//       } else {
//         noDataFound = true;
//         isLoading = false;
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBar(
//         ),
//         body: isLoading
//             ? Center(
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const CircularProgressIndicator(),
//               const SizedBox(width: 16),
//               Text(
//                 'Please Wait...',
//                 style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         )
//             : noDataFound
//             ? Center(
//                 child: Image.asset('assets/no_Data.png'),
//               )
//             : ListView.builder(
//           shrinkWrap: true,
//           itemCount: PurchaseDetails.itemList.length,
//           itemBuilder: (context, index) {
//             final item = PurchaseDetails.itemList[index];
//             bool isSelected = selectedIndex == index;
//             return GestureDetector(
//               onTap: () {
//                 setState(() {
//                   selectedIndex = selectedIndex == index ? null : index;
//                 });
//               },
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Card(
//                   elevation: 2,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(AppTheme.radius),
//                   ),
//                   child: Padding(
//                     padding: AppTheme.boxPadding,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         _buildRow('Sr No :', '${item.srNo}'),
//                         _buildRow('Item Name :', '${item.itemName}'),
//                        // _buildRow('Product ID :', '${item.productId}'),
//                         _buildRow('Quantity :', '${item.itemQty}'),
//                         _buildRow('Rate :', '${item.itemRate}'),
//                       if (isSelected) ...[
//                         _buildRow('CGST Amount :', '${item.cgstAmount}'),
//                         _buildRow('CGST Rate :', '${item.cgstRate}'),
//                         _buildRow('SGST Amount :', '${item.sgstAmount}'),
//                         _buildRow('SGST Rate :', '${item.sgstRate}'),
//                         _buildRow('IGST Rate :', '${item.igstRate}'),
//                         _buildRow('IGST Amount :', '${item.igstAmount}'),
//                         _buildRow('Total Amount :', '${item.totalAmount}'),
//                         _buildRow('Total FBV :', '${item.totalPv}'),
//                         _buildRow('Total RBV :', '${item.totalBv}'),
//                       ],
//                 ]
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildRow(String title, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 2),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             flex: 3,
//             child: Text(
//               title,
//               style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
//             ),
//           ),
//           Expanded(
//             flex: 3,
//             child: Text(
//               value,
//               style: Theme.of(context).textTheme.bodyMedium,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';

class PurchaseListItemdetailScreen extends StatefulWidget {
  final String BillNo;

  const PurchaseListItemdetailScreen({super.key, required this.BillNo});

  @override
  State<PurchaseListItemdetailScreen> createState() => _PurchaseListItemdetailScreenState();
}

class _PurchaseListItemdetailScreenState extends State<PurchaseListItemdetailScreen> {
  bool isLoading = true;
  bool noDataFound = false;
  var PurchaseDetails;
  int? selectedIndex;

  double totalFBV = 0.0;
  double totalRBV = 0.0;
  double totalamountValue = 0.0;

  @override
  void initState() {
    super.initState();
    _fetchOrderDetails();
  }

  Future<void> _fetchOrderDetails() async {
    var provider = Provider.of<DistributorProvider>(context, listen: false);
    var data = provider.getPurchaseListTableModel;

    try {
      PurchaseDetails = data.firstWhere(
            (order) => order.billNo == widget.BillNo,

      );

      if (PurchaseDetails != null) {
        for (var item in PurchaseDetails.itemList) {
          totalFBV += double.tryParse(item.totalPv.toString()) ?? 0.0;
          totalRBV += double.tryParse(item.totalBv.toString()) ?? 0.0;
          totalamountValue += double.tryParse(item.totalAmount.toString()) ?? 0.0;
        }

        setState(() {
          isLoading = false;
        });
      } else {
        setState(() {
          noDataFound = true;
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        noDataFound = true;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar:AppBar(
          title: const Text('PURCHASE LIST DETAILS'),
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
            ? Center(child: Image.asset('assets/no_Data.png'))
            : Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: PurchaseDetails.itemList.length,
                itemBuilder: (context, index) {
                  final item = PurchaseDetails.itemList[index];
                  bool isSelected = selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = selectedIndex == index ? null : index;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppTheme.radius),
                        ),
                        child: Padding(
                          padding: AppTheme.boxPadding,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildRow('Sr No :', '${item.srNo}'),
                              _buildRow('Item Name :', '${item.itemName}'),
                              _buildRow('Quantity :', '${item.itemQty}'),
                              _buildRow('Rate :', '${item.itemRate}'),
                              if (isSelected) ...[
                                _buildRow('CGST Amount :', '${item.cgstAmount}'),
                                _buildRow('CGST Rate :', '${item.cgstRate}'),
                                _buildRow('SGST Amount :', '${item.sgstAmount}'),
                                _buildRow('SGST Rate :', '${item.sgstRate}'),
                                _buildRow('IGST Rate :', '${item.igstRate}'),
                                _buildRow('IGST Amount :', '${item.igstAmount}'),
                                _buildRow('Total Amount :', '${item.totalAmount}'),
                                _buildRow('Total PV :', '${item.totalPv}'),
                                // _buildRow('Total RBV :', '${item.totalBv}'),
                              ],
                            ],
                          ),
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
                          _buildBottomRow('Total PV', totalFBV.toStringAsFixed(2), context),
                          AppTheme.verticalSpacing(),
                          // Divider(color: Colors.grey.shade300),
                          // AppTheme.verticalSpacing(),
                          // _buildBottomRow('Total RBV', totalRBV.toStringAsFixed(2), context),
                          AppTheme.verticalSpacing(),
                          Divider(color: Colors.grey.shade300),
                          AppTheme.verticalSpacing(),
                          _buildBottomRow('Total Amount', totalamountValue.toStringAsFixed(2), context), // Update if you have this data

                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomRow(String label, String value, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          value,
          style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
