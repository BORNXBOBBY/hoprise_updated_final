import 'package:hoprise/screens/Distributor/my_order_screen/purchaselist_table.dart';
import 'package:hoprise/screens/Distributor/my_order_screen/vieworder_itemdetails.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../../providers/distributor_provider.dart';
import '../../../routing/app_pages.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/date_picker.dart';
import '../../../widgets/error_utils.dart';

class PurchaseListScreen extends StatefulWidget {
  const PurchaseListScreen({super.key});

  @override
  State<PurchaseListScreen> createState() => _PurchaseListScreenState();
}

class _PurchaseListScreenState extends State<PurchaseListScreen> {
  bool isLoading = false;
  DateTime selectedStartDate = DateTime.now();
  DateTime selectedEndDate = DateTime.now();

  // bool isOrderViewData = false;
  // bool isLoading = false;
  // bool noDataFound = false;
  // int? selectedIndex;
  // String? formattedStartDate;
  // String? formattedEndDate;
  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: isStartDate ? selectedStartDate : selectedEndDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(3000),
    );

    if (pickedDate != null) {
      setState(() {
        if (isStartDate) {
          selectedStartDate = pickedDate;
        } else {
          selectedEndDate = pickedDate;
        }
      });
    }
  }

  Future<void> _fetchViewOrderData() async {
    final distributorProvider = context.read<DistributorProvider>();
    setState(() {
      isLoading = true;
    });

    String formattedStartDate =
        DateFormat('dd/MM/yyyy').format(selectedStartDate);
    String formattedEndDate = DateFormat('dd/MM/yyyy').format(selectedEndDate);
    print(
        "Fetching Purchase  orders from: $formattedStartDate to $formattedEndDate");

    await distributorProvider.fetchPurchaseListTable(
      strDate: formattedStartDate!,
      endDate: formattedEndDate!,
    );
    setState(() {
      isLoading = false;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PurchaselistTableData(
          strDate: formattedStartDate,
          endDate: formattedEndDate,
        ),
      ),
    );
  }

  Widget _buildDatePicker(String label, bool isStartDate) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        GestureDetector(
          onTap: () => _selectDate(context, isStartDate),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('dd/MM/yyyy').format(
                      isStartDate ? selectedStartDate : selectedEndDate),
                  style: TextStyle(fontSize: 16),
                ),
                Icon(Icons.calendar_today,
                    color: Colors.blue), // ✅ Calendar Icon Added
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('PURCHASE LIST'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 20),

            /// Start Date Picker
            _buildDatePicker('Starting Date:', true),

            SizedBox(height: 20),

            /// End Date Picker
            _buildDatePicker('Ending Date:', false),

            SizedBox(height: 30),

            /// Show Button
            CustomElevatedBtn(
              onPressed: _fetchViewOrderData,
              text: 'SHOW',
            ),

            if (isLoading)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 10),
                    Text(
                      'Please Wait...',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
