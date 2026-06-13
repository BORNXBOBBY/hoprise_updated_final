import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/distributor_provider.dart';

class SponsorTeamdetail extends StatefulWidget {
  final String strDate;
  final String endDate;

  const SponsorTeamdetail(
      {super.key, required this.strDate, required this.endDate});

  @override
  State<SponsorTeamdetail> createState() => _SponsorTeamdetailState();
}

class _SponsorTeamdetailState extends State<SponsorTeamdetail> {
  bool isLoading = true;
  bool noDataFound = false;
  double totalRBV = 0.0;
  double totalFBV = 0.0;
  double totalOrderValue = 0.0;
  List<String> selectedUserIds = [];

  @override
  void initState() {
    super.initState();
    _fetchInitialData();
  }

  Future<void> _fetchInitialData() async {
    setState(() {
      isLoading = true;
    });

    try {
      final distributorProvider = context.read<DistributorProvider>();
      await distributorProvider.fetchSponsorTeasmReportTableShow(
        strDate: widget.strDate,
        endDate: widget.endDate,
        distno: "", // Initially empty, will be set dynamically
      );

      setState(() {
        isLoading = false;
        noDataFound = distributorProvider.getSponsorTeamReportModel.isEmpty;
        _calculateTotals(distributorProvider);
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        noDataFound = true;
      });
      print('Error fetching initial data: $e');
    }
  }

  void _calculateTotals(DistributorProvider provider) {
    totalRBV = 0.0;
    totalFBV = 0.0;
    totalOrderValue = 0.0;

    for (var item in provider.getSponsorTeamReportModel) {
      totalRBV += item.totalBv ?? 0.0;
      totalFBV += item.totalPv ?? 0.0;
    }
  }

  Future<void> _fetchOrderDetails(String distno) async {
    setState(() {
      isLoading = true;
    });

    try {
      await context
          .read<DistributorProvider>()
          .fetchSponsorTeasmReportTableShow(
            strDate: widget.strDate,
            endDate: widget.endDate,
            distno: distno,
          );

      setState(() {
        isLoading = false;
        noDataFound = context
            .read<DistributorProvider>()
            .getSponsorTeamReportModel
            .isEmpty;
        _calculateTotals(context.read<DistributorProvider>());
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        noDataFound = true;
      });
      print('Error fetching order details: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final sponsordata = distributorProvider.getSponsorTeamReportModel;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text('SPONSOR TEAM DETAIL')),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : noDataFound
                ? const Center(child: Text('No data found'))
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        Expanded(
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: sponsordata.length,
                            itemBuilder: (context, index) {
                              final voucher = sponsordata[index];

                              return GestureDetector(
                                onTap: () async {
                                  setState(() {
                                    if (!selectedUserIds
                                        .contains(voucher.username)) {
                                      selectedUserIds
                                          .add(voucher.username ?? '');
                                    }
                                  });

                                  final distributorProvider =
                                      Provider.of<DistributorProvider>(context,
                                          listen: false);
                                  await distributorProvider.fetchDistnodata(
                                      userId: voucher.username ?? '');

                                  final distno =
                                      distributorProvider.getdistno.isNotEmpty
                                          ? distributorProvider
                                              .getdistno.first.distno
                                          : '';

                                  if (distno.isNotEmpty) {
                                    _fetchOrderDetails(distno);
                                  } else {
                                    print('Distno not found!');
                                  }
                                },
                                child: Card(
                                  elevation: 3,
                                  margin: const EdgeInsets.symmetric(
                                      vertical: 6, horizontal: 8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                  flex: 3,
                                                  child: Text('User ID : ',
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.blue))),
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                    voucher.username ?? 'N/A',
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.blue)),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 4),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  'Name :',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  '${voucher.name}', // Debit Amount
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium,
                                                ),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 4),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  'TOTAL PV :',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                    '${voucher.totalPv}', // Particulars
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyMedium),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  'SELF PV :',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  '${voucher.selfBv}', // Voucher Date
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium,
                                                ),
                                              ),
                                            ],
                                          ),

                                          // if (isSelected) ...[

                                          const SizedBox(height: 4),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  'GROUP PV :',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  '${voucher.groupBv}', // Particulars
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  '(SELF+GROUP) PV :',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  '${voucher.selfGroupBv}', // Particulars
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium,
                                                ),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 4),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  'Total PV :',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  '${voucher.totalBv}', // Particulars
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium,
                                                ),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 4),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  'RANK :',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Text(
                                                  '${voucher.rank}', // Balance
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ]),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Total PV',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  Text(totalFBV.toString(),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}
