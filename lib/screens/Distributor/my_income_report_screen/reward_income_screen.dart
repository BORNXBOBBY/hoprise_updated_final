import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../widgets/video_player.dart';

class RewardIncomeScreen extends StatefulWidget {
  const RewardIncomeScreen({super.key});

  @override
  State<RewardIncomeScreen> createState() => _RewardIncomeScreenState();
}

class _RewardIncomeScreenState extends State<RewardIncomeScreen> {
  int? selectedIndex;
  bool isLoading = true;
  bool noDataFound = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      // await context.read<DistributorProvider>().fetchRewardIncomeListTable();
      try {
        await context.read<DistributorProvider>().fetchRewardIncomeListTable();
        var provider = context.read<DistributorProvider>();
        if (provider.getRewardIncomeModel == null ||
            provider.getRewardIncomeModel.isEmpty) {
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
    var data = provider.getRewardIncomeModel;

    // Step 1: Calculate the total of Achieved Amounts
    // double totalAchievedAmount = 0;
    // if (data != null && data.isNotEmpty) {
    //   totalAchievedAmount = data.fold(0, (sum, item) => sum + item.rewardAmount);
    // }

    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: const Text('REWARD INCOME'),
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
                    bool isSelected = selectedIndex ==
                        index; // Check if the current item is selected

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          // Toggle the expanded view based on the index clicked
                          if (selectedIndex == index) {
                            selectedIndex =
                                null; // Collapse if the same item is clicked again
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
                                      'Reward Period :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.period}', // Credit Amount
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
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
                                      'Achieved Amount :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.rewardAmount}', // Debit Amount
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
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
                                      'Paid Status :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.paidStatus}', // Balance
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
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
                                      'Paid Date :',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '${voucher.paidDate}', // Balance
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
    ));
  }
}
