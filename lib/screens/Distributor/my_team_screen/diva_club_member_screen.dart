import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';  // Importing intl package for date formatting


import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';

class DivaClubMemberScreen extends StatefulWidget {
  const DivaClubMemberScreen({super.key});

  @override
  State<DivaClubMemberScreen> createState() => _DivaClubMemberScreenState();
}

class _DivaClubMemberScreenState extends State<DivaClubMemberScreen> {
  int? selectedIndex;
  bool isLoading = true;
  bool noDataFound = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      try {
        await context.read<DistributorProvider>().fetchDivaClubMemberListTable();
        var provider = context.read<DistributorProvider>();
        if (provider.divaClubMemberModel == null || provider.divaClubMemberModel.isEmpty) {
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
    var data = provider.divaClubMemberModel;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'DIVA CLUB MEMBER (DOWN TEAM)',
          ),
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
            : ListView.builder(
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
                          Expanded(
                            flex: 3,
                            child: Text(
                              'USER NAME :',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              '${voucher.username}', // Credit Amount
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
                              'NAME :',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              '${voucher.distname}', // Balance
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
                              'DIVA MEMBER DATE :',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              _formatDate(voucher.billDate.toString()), // Format the date here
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
                              'MOBILE NO :',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              '${voucher.mobile1}', // Balance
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
                                'STATE :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.stateName}', // Balance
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
                                'CITY :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.city}', // Balance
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
                                'PACKAGE :',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                '${voucher.packageName}', // Balance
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
        ),
      ),
    );
  }

  // Method to format the date in DD/MM/YYYY format
  String _formatDate(String dateString) {
    try {
      final DateTime parsedDate = DateTime.parse(dateString);  // Assuming the date is in a standard format (e.g., 'yyyy-MM-dd')
      final DateFormat formatter = DateFormat('dd/MM/yyyy');    // Format it to 'DD/MM/YYYY'
      return formatter.format(parsedDate);                       // Return the formatted date
    } catch (e) {
      return dateString; // If the date parsing fails, return the original string (could add error handling here)
    }
  }
}