import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_appbar.dart';

class MatchingRightSideTeam extends StatefulWidget {
  final String strDate;
  final String endDate;
  final String filterBy;

  const MatchingRightSideTeam({
    super.key,
    required this.strDate,
    required this.endDate,
    required this.filterBy,
  });

  @override
  State<MatchingRightSideTeam> createState() => _MatchingRightSideTeamState();
}

class _MatchingRightSideTeamState extends State<MatchingRightSideTeam> {
  double totalFBV = 0;
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<DistributorProvider>(context);

    return SafeArea(
      child: Scaffold(
        appBar: CustomAppbarWidget(
          context: context,
          title: "RIGHT SIDE TEAM",
          onPressed: () {
            context.pop();
          },
          isBack: true,
        ),
        body: FutureBuilder(
          future: provider.fetchMatchingTeamReport(
            strDate: widget.strDate,
            endDate: widget.endDate,
            filterBy: widget.filterBy,
          ),
          builder: (context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildLoadingState();
            }

            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Failed to load data',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }

            var data = provider.getmatchingteammodel;
            if (data.isEmpty) {
              return Center(
                child: Text(
                  'No data found',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }
            totalFBV = data.fold(0, (sum, voucher) {
              return sum + voucher. rSideTeam.fold(0, (innerSum, team) {
                return innerSum + team.selfPv; // Summing selfPv values
              });
            });

            return Column(
              children: [

                const SizedBox(height: 10),

                /// **✅ Fix: Wrap ListView.builder inside Expanded**
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: data.map((voucher) {
                        return Padding(
                          padding: AppTheme.boxPadding,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: voucher.rSideTeam.map((team) {
                              return Card(
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(AppTheme.radius),
                                ),
                                child: Padding(
                                  padding: AppTheme.boxPadding,
                                  child: Column(
                                    children: [
                                      _buildTeamRow('MEMBER ID:', team.memberId),
                                      _buildTeamRow('NAME:', team.memberName),
                                      // _buildTeamRow('MATCHING ID:', team.matchingId),
                                      _buildTeamRow('GREEN DATE:', team.greenDate),
                                      _buildTeamRow('SELF PV:', team.selfPv.toString()),
                                      // _buildTeamRow('KYC:', team.kycStatus),
                                      const SizedBox(height: 8),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      }).toList(),
                    ),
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
                      height: 100,
                      child: Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              AppTheme.verticalSpacing(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Total Right Side PV',
                                    style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    totalFBV.toString(),
                                    style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),


                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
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
    );
  }

  Widget _buildTeamRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Text(
            label,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontWeight: FontWeight.bold),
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
    );
  }
}