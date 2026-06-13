import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';

class LoyaltyProgrammeScreen extends StatefulWidget {
  const LoyaltyProgrammeScreen({super.key});

  @override
  State<LoyaltyProgrammeScreen> createState() => _LoyaltyProgrammeScreenState();
}

class _LoyaltyProgrammeScreenState extends State<LoyaltyProgrammeScreen> {
  @override
  void initState() {
    super.initState();
    // Using addPostFrameCallback to ensure context is available
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final distributorProvider = context.read<DistributorProvider>();
      await distributorProvider.fetchLoyaltyProgramStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final loyaltyProgramStatus = distributorProvider.loyaltyProgramStatus;

    // Calculate total amount
    double totalAmount = 0.0;

    for (var status in loyaltyProgramStatus) {
      totalAmount += status.amount; // Assuming status.amount is a double
    }

    return Scaffold(
      body: Container(
        child: SingleChildScrollView(
          padding: AppTheme.boxPadding,
          child: Column(
            children: [
              Container(
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radius),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Month', style: context.textTheme.titleMedium),
                            Text('Month Name', style: context.textTheme.titleMedium),
                            Text('Amount', style: context.textTheme.titleMedium),
                          ],
                        ),
                        Divider(thickness: 1, color: Color(0xFFE6E6E6)),
                        AppTheme.verticalSpacing(),
                        Container(
                          child: ListView.builder(
                            shrinkWrap: true, // Ensures the ListView adjusts to the content's height
                            physics: NeverScrollableScrollPhysics(), // Disables internal scrolling for ListView
                            itemCount: loyaltyProgramStatus.length,
                            itemBuilder: (context, index) {
                              final status = loyaltyProgramStatus[index];
                              return Padding(
                                padding: AppTheme.boxPadding,
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(status.monthCode.toString()), // Use the status item
                                        Text(status.monthName),
                                        Text(status.amount.toStringAsFixed(2)),
                                      ],
                                    ),
                                    Divider(thickness: 1, color: Color(0xFFE6E6E6)), // Add divider below the row
                                  ],
                                ),
                              );
                            },
                          ),
                        ),

                        AppTheme.verticalSpacing(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('', style: context.textTheme.labelMedium),
                            Text('Average: ${(totalAmount / loyaltyProgramStatus.length).toStringAsFixed(2)}', // Calculate average
                                style: context.textTheme.labelLarge),
                            Text('Total: ${totalAmount.toStringAsFixed(2)}', // Display total
                                style: context.textTheme.labelLarge),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
