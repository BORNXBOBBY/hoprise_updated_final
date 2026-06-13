import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../theme/app_theme.dart';

class BoosterBonusPackageStatus extends StatefulWidget {
  const BoosterBonusPackageStatus({super.key});

  @override
  State<BoosterBonusPackageStatus> createState() => _BoosterBonusPackageStatusState();
}

class _BoosterBonusPackageStatusState extends State<BoosterBonusPackageStatus> {
  @override
  Widget build(BuildContext context) {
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
                            Text('Package Name', style: context.textTheme.titleMedium),
                            Text('Left Side',
                                style: context.textTheme.titleMedium),
                            Text('Right Side', style: context.textTheme.titleMedium),
                          ],
                        ),
                        Divider(thickness: 1, color: Color(0xFFE6E6E6)),
                        AppTheme.verticalSpacing(),
                        Container(
                          height: 60,
                          child: ListView.builder(
                            itemCount: 2,
                            itemBuilder: (context, index) {
                              // final status = loyaltyProgramStatus[index];
                              return Padding(
                                padding: AppTheme.boxPadding,
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('1'),
                                        Text('January'),
                                        Text('0.00'),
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
                            Text('Average:0',
                                style: context.textTheme.labelLarge),
                            Text('Total:0', style: context.textTheme.labelLarge),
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
      )
    );
  }
}
