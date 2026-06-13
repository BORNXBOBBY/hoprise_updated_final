import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';

class DownLineAllDetailScreen extends StatefulWidget {
  final String strDate;
  final String endDate;
  final String status;

  const DownLineAllDetailScreen({super.key, required this.strDate, required this.endDate, required this.status});



  @override
  State<DownLineAllDetailScreen> createState() => _DownLineAllDetailScreenState();
}

class _DownLineAllDetailScreenState extends State<DownLineAllDetailScreen> {
  bool isLoading = true;
  bool noDataFound = false;
  int? selectedIndex;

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
      await context.read<DistributorProvider>().fetchDownLineAllTable(
        strDate: widget.strDate,
        endDate: widget.endDate,
        status: widget.status,
      );

      setState(() {
        isLoading = false;
        noDataFound = context.read<DistributorProvider>().downLineAllModel.isEmpty;
      });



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
            title: const Text('DownLine ALL'),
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
            child: Text(
              'No data found',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
              :
          SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                  shrinkWrap: true, // Allow the ListView to fit inside the SingleChildScrollView
                  physics: const NeverScrollableScrollPhysics(), // Prevent scrolling conflicts
                  itemCount: distributorProvider.downLineAllModel.length,
                  itemBuilder: (context, index) {
                    final voucher = distributorProvider.downLineAllModel[index];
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
                                      'SR NO :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.srNo}',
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
                                      'User ID :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.username}',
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
                                      'Name :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.name}',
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
                                      'ID STATUS :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.idStatus.toUpperCase()}', // Convert text to uppercase
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: voucher.idStatus.toLowerCase() == 'green'
                                            ? Colors.green
                                            : voucher.idStatus.toLowerCase() == 'red'
                                            ? Colors.red
                                            : voucher.idStatus.toLowerCase() == 'yellow'
                                            ? Colors.yellow
                                            : Colors.black, // Default color for unknown statuses
                                        fontWeight: FontWeight.bold, // Bold text
                                      ),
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
                                        'JOIN DATE :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.joindate}',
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
                                        'JOIN SIDE :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.joinside}',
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
                                        'RANK :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.rank}',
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
                                        'KYC STATUS :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.kycStatus}',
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

              ],
            ),
          ),
        )
    );
  }
}