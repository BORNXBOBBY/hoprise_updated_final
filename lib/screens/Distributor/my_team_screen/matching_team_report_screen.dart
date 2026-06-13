import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/date_picker.dart';
import 'matching_lsideteam.dart';
import 'matching_rsideteam.dart';


class MatchingTeamReportScreen extends StatefulWidget {
  const MatchingTeamReportScreen({super.key});

  @override
  State<MatchingTeamReportScreen> createState() =>
      _MatchingTeamReportScreenState();
}

class _MatchingTeamReportScreenState extends State<MatchingTeamReportScreen> {
  final formKey = GlobalKey<FormState>();
  bool isTableVisible = false;
  bool isLoading = false;
  bool noDataFound = false;
  int? selectedIndex;
  String? selectedFilter;
  DateTime selectedStartDate = DateTime.now();
  DateTime selectedEndDate = DateTime.now();

  // Store formatted dates
  String? formattedStartDate;
  String? formattedEndDate;

  final Map<String, String> filterMap = {
    'ORDER DATE WISE': 'ORDER',
    'GREEN DATE WISE': 'GREEN',
    'JOIN DATE WISE': 'JOIN',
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

    if (selectedFilter == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select a filter!'),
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

    // Calculate the difference in days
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

    formattedStartDate = DateFormat('yyyy-MM-dd').format(selectedStartDate);
    formattedEndDate = DateFormat('yyyy-MM-dd').format(selectedEndDate);

    print('📡 Sending API Request: Start: $formattedStartDate, End: $formattedEndDate, Filter: $filterValue');

    setState(() {
      isLoading = true;
      noDataFound = false;
    });

    await distributorProvider.fetchMatchingTeamReport(
      strDate: formattedStartDate!,
      endDate: formattedEndDate!,
      filterBy: filterValue,
    );

    setState(() {
      isTableVisible = distributorProvider.getmatchingteammodel.isNotEmpty;
      isLoading = false;
      noDataFound = !isTableVisible;
    });
  }

  /// Custom date picker widget with calendar icon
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
    var data = distributorProvider.getmatchingteammodel;
    return Scaffold(
      appBar: AppBar(
        title: const Text('DATE WISE LEFT RIGHT STRUCTURE'),
      ),
      body: Container(
        margin: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: Padding(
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

                SizedBox(height: 20),
                CustomDropDownButton(
                  items: [
                    'ORDER DATE WISE',
                    'GREEN DATE WISE',
                    'JOIN DATE WISE'
                  ],
                  label: 'Filter By',
                  onSelect: (val) => setState(() {
                    selectedFilter = val;
                  }),
                ),
                SizedBox(height: 30),
                CustomElevatedBtn(
                  onPressed: _fetchViewOrderData,
                  text: 'SHOW',
                ),

                AppTheme.verticalSpacing(mul: 3),
                if (isLoading)
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(width: 16),
                        Text(
                          'Please Wait...',
                          style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (noDataFound) ...[
                  AppTheme.verticalSpacing(mul: 3),
                  Center(
                    child: Text(
                      'No data found',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
                if (!isLoading && isTableVisible)
                  Column(
                    children: [
                      Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Matching Team",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 12),

                              /// Row 1: Total Left Side IDs | Total Right Side IDs
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildInfoCard("TOTAL LEFT SIDE ID'S",
                                      data[0].totalLsideIds.toString()),
                                  _buildInfoCard("TOTAL RIGHT SIDE ID'S",
                                      data[0].totalRsideIds.toString()),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildInfoCard("TOTAL LSIDE GREEN ID'S",
                                      data[0].totalLsideGreenIds.toString()),
                                  _buildInfoCard("TOTAL RSIDE GREEN ID'S",
                                      data[0].totalRsideGreenIds.toString()),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      AppTheme.verticalSpacing(mul: 2),

                      /// Row with Left Side & Right Side Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          /// Left Side Button
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                // Pass the correct parameters for LeftSideTeam
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MatchingLeftSideTeam(
                                      strDate: formattedStartDate ?? '', // Ensure formatted date is not null
                                      endDate: formattedEndDate ?? '',
                                      filterBy: filterMap[selectedFilter] ?? '',
                                    ),
                                  ),
                                );
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.grey.shade400,
                                  gradient: LinearGradient(
                                    colors: [Color(0xFF2E5941), Color(0xFFFF2124)],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Left Side Team",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12), // Space between buttons

                          /// Right Side Button
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MatchingRightSideTeam(
                                      strDate: formattedStartDate ?? '', // Ensure formatted date is not null
                                      endDate: formattedEndDate ?? '',
                                      filterBy: filterMap[selectedFilter] ?? '',
                                    ),
                                  ),
                                );
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.grey.shade400,
                                  gradient: LinearGradient(
                                    colors: [Color(0xFF2E5941), Color(0xFFFF2124) ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Right Side Team",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.grey[200], // Light background
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}