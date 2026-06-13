
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/distributor_provider.dart';
import '../../theme/app_theme.dart';
class OrderStatusPage extends StatefulWidget {
  @override
  _OrderStatusPageState createState() => _OrderStatusPageState();
}

class _OrderStatusPageState extends State<OrderStatusPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final distributorProvider = context.read<DistributorProvider>();
      await distributorProvider.gettrackingorderData();
    });
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<DistributorProvider>(context);
    var data = provider.getordertrackingmodel;

    if (data.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Order Tracking'),
        ),
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    // Determine the dot position based on available data
    double dotPosition = 0.0;
    bool isOrderPlaced = data[0].orderPlacedDatetime != null;
    bool isOrderPacked = data[0].orderPackedDatetime != null;
    bool isOrderDispatched = data[0].orderDispatchedDatetime != null;

    // Set dot position based on the most recent completed step
    if (isOrderDispatched) {
      dotPosition = 2.0; // Order Delivered
    } else if (isOrderPacked) {
      dotPosition = 1.5; // In Process
    } else if (isOrderPlaced) {
      dotPosition = 1.0; // Order Placed
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Order Tracking'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildOrderStep(
                  icon: Icons.inventory_2_outlined,
                  title: 'Order Placed',
                  date: _getDate(data[0].orderPlacedDatetime),
                  time: _getTime(data[0].orderPlacedDatetime),
                  isCompleted: isOrderPlaced,
                  lineColor: isOrderPlaced ? Color(0xFF2E5941) : Colors.black,
                  dotColor: isOrderPlaced ? Color(0xFF2E5941)  : Colors.grey,
                  isLastStep: false, // Not the last step
                ),
                _buildOrderStep(
                  icon: Icons.check_circle_outline,
                  title: 'In Process',
                  date: _getDate(data[0].orderPackedDatetime),
                  time: _getTime(data[0].orderPackedDatetime),
                  isCompleted: isOrderPacked,
                  lineColor: isOrderPacked ? Color(0xFF2E5941) : Colors.grey,
                  dotColor: isOrderPacked ? Color(0xFF2E5941) : Colors.grey,
                  isLastStep: false, // Not the last step
                ),
                _buildOrderStep(
                  icon: Icons.shopping_cart_outlined,
                  title: 'Order Delivered',
                  date: _getDate(data[0].orderDispatchedDatetime),
                  time: _getTime(data[0].orderDispatchedDatetime),
                  isCompleted: isOrderDispatched,
                  lineColor: isOrderDispatched ? Color(0xFF2E5941) : Colors.grey,
                  dotColor: isOrderDispatched ? Color(0xFF2E5941) : Colors.grey,
                  isLastStep: true, // Last step
                ),
              ],
            ),
            // Position the dot based on the data
            Positioned(
              top: (dotPosition * 74) + 65 - 7, // Adjust dot's position based on the step
              left: 23, // Align dot with the vertical line
              child: Container(
                height: 15,
                width: 15,
                decoration: BoxDecoration(
                  color: isOrderPlaced || isOrderPacked || isOrderDispatched
                      ? Color(0xFF2E5941)
                      : Colors.transparent, // Only show dot if step is completed
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderStep({
    required IconData icon,
    required String title,
    required String date,
    String? time,
    required bool isCompleted,
    required Color lineColor,
    required Color dotColor,
    required bool isLastStep, // Last step flag
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            CircleAvatar(
              backgroundColor: Colors.orange.shade100,
              radius: 32,
              child: Icon(
                icon,
                size: 36,
                color: isCompleted ? Color(0xFF2E5941)  : Colors.grey,
              ),
            ),
            // Vertical line visibility based on completion status
            if (!isLastStep) _buildVerticalLine(isCompleted, lineColor),
          ],
        ),
        AppTheme.horizontalSpacing(),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isCompleted ? Colors.black : Colors.grey,
                ),
              ),
              SizedBox(height: 4),
              Text(
                date,
                style: TextStyle(
                  color: isCompleted ? Colors.black : Colors.grey,
                ),
              ),
              if (time != null)
                Text(
                  time,
                  style: TextStyle(
                    color: isCompleted ? Colors.black : Colors.grey,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalLine(bool isCompleted, Color lineColor) {
    return Container(
      height: 80,
      width: 2,
      color: isCompleted ? lineColor : Colors.black, // Black line if not completed
      margin: const EdgeInsets.only(top: 0),
    );
  }

  String _getDate(String? datetime) {
    if (datetime != null && datetime.isNotEmpty) {
      return datetime.split(' ').first;
    }
    return 'Pending...';
  }

  String? _getTime(String? datetime) {
    if (datetime != null && datetime.isNotEmpty) {
      var parts = datetime.split(' ');
      if (parts.length > 1) {
        return parts[1] + ' ' + parts[2];
      }
    }
    return null;
  }
}




//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../providers/distributor_provider.dart';
//
// class OrderTracking extends StatefulWidget {
//   @override
//   State<OrderTracking> createState() => _OrderTrackingState();
// }
//
// class _OrderTrackingState extends State<OrderTracking> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       final distributorProvider = context.read<DistributorProvider>();
//       await distributorProvider.gettrackingorderData();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<DistributorProvider>(context);
//     var data = provider.getordertrackingmodel;
//
//     if (data.isEmpty) {
//       return Scaffold(
//         appBar: AppBar(
//           title: Text('Order Tracking'),
//         ),
//         body: Center(
//           child: CircularProgressIndicator(),
//         ),
//       );
//     }
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Order Tracking'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(40.0),
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: [
//             TrackItem(
//               title: 'Order Placed',
//               details: [
//                 "Order placed on ${data[0].orderDate} "
//               ],
//               isLastItem: false,
//             ),
//             TrackItem(
//               title: 'In Process',
//               details: [data[0].orderPackedDatetime],
//               isLastItem: false,
//             ),
//             TrackItem(
//               title: 'Order Delivered',
//               details: [
//                 "Your item has been delivered  ${data[0].orderDispatchedDatetime}"
//               ],
//               isLastItem: true,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class TrackItem extends StatelessWidget {
//   final String title;
//   final List<String> details;
//   final bool isLastItem;
//
//   TrackItem({
//     required this.title,
//     required this.details,
//     required this.isLastItem,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start, // Aligns the dot and title at the top
//         children: [
//           // Column to show dot and line beneath it
//           Column(
//             children: [
//               Container(
//                 width: 20,  // Dot size
//                 height: 20,  // Dot size
//                 decoration: BoxDecoration(
//                   color: Color(0xFF26A92F),  // Green color for the dot
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                     color: Colors.white.withOpacity(0.74), // White border around the dot
//                     width: 5,
//                   ),
//                 ),
//               ),
//               // Line connecting the steps
//               if (!isLastItem)
//                 Container(
//                   width: 1,
//                   height: 80,  // Line length between dots
//                   color: Colors.black,  // Line color
//                 ),
//             ],
//           ),
//           SizedBox(width: 15),  // Spacer between dot and text
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontWeight: FontWeight.w500,
//                     fontSize: 13,
//                   ),
//                 ),
//                 SizedBox(height: 5),
//                 ...details.map((detail) {
//                   return Text(
//                     detail,
//                     style: TextStyle(
//                       color: Color(0xB3000000),
//                       fontSize: 12,
//                     ),
//                   );
//                 }).toList(),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
