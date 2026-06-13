import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/date_picker.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/textfield.dart';
import 'downline_detail_screen.dart';

class DownlineAllScreen extends StatefulWidget {
  const DownlineAllScreen({super.key});

  @override
  State<DownlineAllScreen> createState() => _DownlineAllScreenState();
}

class _DownlineAllScreenState extends State<DownlineAllScreen> {
  bool isLoading = false;
  DateTime selectedStartDate = DateTime.now();
  DateTime selectedEndDate = DateTime.now(); // Flag to control visibility of the table
  String? selectedFilter;

  final Map<String, String> filterMap = {
    'ALL': 'ALL',
    'GREEN': 'A',
    'RED': 'N',
    'YELLOW':'Y'
  };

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

    // final selectedStatus = distributorProvider.selectedStatus; // Fetch selected status from provider
    if (selectedFilter == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select a status!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    final filterValue = filterMap[selectedFilter] ?? '';
    if (filterValue.isEmpty) {
      print("Error: Invalid filter value!");
      return;
    }
    int daysDifference = selectedEndDate.difference(selectedStartDate).inDays;
    // Check if date range exceeds 31 days
    if (daysDifference > 31) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Maximum 30 days allowed between start date and End day!'),
          backgroundColor: Colors.red,
        ),
      );
      return; // Stop execution
    }
    setState(() {
      isLoading = true;
    });
    String formattedStartDate = DateFormat('dd/MM/yyyy').format(selectedStartDate);
    String formattedEndDate = DateFormat('dd/MM/yyyy').format(selectedEndDate);
    print("Fetching Downline from: $formattedStartDate to $formattedEndDate to $filterValue");

    await distributorProvider.fetchDownLineAllTable(
      strDate: formattedStartDate,
      endDate: formattedEndDate,
      status: filterValue,
    );

    setState(() {
      isLoading = false;
    });
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DownLineAllDetailScreen(
          strDate: formattedStartDate,
          endDate: formattedEndDate,
          status: filterValue,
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
                  DateFormat('dd/MM/yyyy').format(isStartDate ? selectedStartDate : selectedEndDate),
                  style: TextStyle(fontSize: 16),
                ),
                Icon(Icons.calendar_today, color: Colors.blue), // ✅ Calendar Icon Added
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
        title: const Text('DOWNLINE ALL'),
      ),
      body: Container(
        margin: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child:
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 20),
                _buildDatePicker('Starting Date:', true),

                SizedBox(height: 20),
                _buildDatePicker('Ending Date:', false),

                SizedBox(height: 20),
                CustomDropDownButton(
                  items: ['ALL', 'GREEN', 'RED', 'YELLOW'],
                  label: 'Status',
                  onSelect: (val) {
                    selectedFilter = val;
                  },

                ),
                SizedBox(height: 30),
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
        ),
      ),
    );
  }
}