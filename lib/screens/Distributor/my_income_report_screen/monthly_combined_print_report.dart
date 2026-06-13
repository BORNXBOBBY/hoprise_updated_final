import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';

class MonthlyCombinedPrintReport extends StatefulWidget {
  final int payout_id;

  MonthlyCombinedPrintReport({required this.payout_id});

  @override
  _MonthlyCombinedPrintReportState createState() =>
      _MonthlyCombinedPrintReportState();
}

class _MonthlyCombinedPrintReportState
    extends State<MonthlyCombinedPrintReport> {
  bool isLoading = true;
  bool noDataFound = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await fetchData();
    });
  }

  Future<void> fetchData() async {
    try {
      final distributorProvider =
      Provider.of<DistributorProvider>(context, listen: false);
      await distributorProvider.fetchCombinedIncomePrintTable(widget.payout_id);

      // Check if data is empty after fetching
      final data = distributorProvider.combinedIncomeStatementPrintModel;
      if (data == null || data.isEmpty) {
        setState(() {
          noDataFound = true;
        });
      } else {
        setState(() {
          noDataFound = false;
        });
      }
    } catch (e) {
      setState(() {
        noDataFound = true;
      });
    } finally {
      setState(() {
        isLoading = false; // Stop loading after data fetch completes
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    var provider = Provider.of<DistributorProvider>(context);
    var data = provider.combinedIncomeStatementPrintModel;

    return Scaffold(
      appBar: AppBar(
        title: const Text('COMBINED INCOME STATEMENT'),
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
          : SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Center(
                child: Text(
                  'HOPRISE WELLNESS PRIVATE LIMITED',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  '3/231 Sukhadiya Nagar, Bhilwara,RAJASTHAN',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              const Divider(thickness: 1),
              const SizedBox(height: 8),
              _buildDetailsTable(
                  context, screenWidth, data.first),
              const SizedBox(height: 16),
              _buildMonthlyBusinessStatement(
                  screenWidth, data.first),
              const SizedBox(height: 16),
              _buildBusinessStatement(screenWidth, data.first),
              const SizedBox(height: 16),
              _buildIncomeStatement(screenWidth, data.first),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsTable(BuildContext context, double screenWidth,
      CombinedIncomeStatementPrintModel data) {
    return Table(
      border: TableBorder.all(),
      columnWidths: {
        0: FlexColumnWidth(3),
        1: FlexColumnWidth(5),
      },
      children: [
        _buildRow('User ID', data.username),
        _buildRow('Name', data.distName),
        _buildRow('Address', data.address),
        _buildRow('State', data.state),
        _buildRow('Mobile No', data.mobileNo),
        // _buildRow('Pay To', data.payTo),
        // _buildRow('Bank Name', data.bankName),
        // _buildRow('Account No', data.acctNo),
        // _buildRow('IFSC Code', data.ifscCode),
        // _buildRow('Pan No', data.panNo),
      ],
    );
  }

  Widget _buildMonthlyBusinessStatement(
      double screenWidth, CombinedIncomeStatementPrintModel data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'MONTHLY COMBINED INCOME STATEMENT',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Table(
          border: TableBorder.all(),
          columnWidths: {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(2),
          },
          children: [
            _buildRow('Business Month:', data.monthName.toString()),
          ],
        ),
      ],
    );
  }

  Widget _buildBusinessStatement(
      double screenWidth, CombinedIncomeStatementPrintModel data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'REPURCHASE INCOME',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Table(
          border: TableBorder.all(),
          columnWidths: {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(2),
          },
          children: [
            _buildIncomeRow('Fast Track Bonus', data.fastTrackBonus.toString()),
            _buildIncomeRow('Mentorship Incentive', data.repMentorshipBonus.toString()),
            _buildIncomeRow('Startup Bonus', data.startupBonus.toString()),
            _buildIncomeRow('Travel Bonus', data.travelFund.toString()),
            _buildIncomeRow('Active Bonus', data.activeBonus.toString()),
            _buildIncomeRow('Super Active Bonus', data.superActiveBonus.toString()),
            _buildIncomeRow('House Bonus', data.houseFund.toString()),
            _buildIncomeRow('Car Bonus', data.carFund.toString()),
            _buildIncomeRow('Leadership Bonus', data.leadershipBonus.toString()),
            _buildIncomeRow('Life Style Fund', data.lifeStyleFund.toString()),
            _buildIncomeRow('Annual Royalty Bonus',
                data.lifetimeRoyaltyBonus.toString()),
            _buildIncomeRow('Referral Income', data.bonanzaFund.toString()),
            _buildtotalAmountRow('Total (A)', data.totalAmountA.toString()),
          ],
        ),
      ],
    );
  }

  Widget _buildIncomeStatement(
      double screenWidth, CombinedIncomeStatementPrintModel data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'MATCHING INCENTIVE',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Table(
          border: TableBorder.all(),
          columnWidths: {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(2),
          },
          children: [
            _buildIncomeRow('Matching Income', data.matchingIncome.toString()),
            _buildIncomeRow('Mentorship Income', data.mentorshipIncome.toString()),
            _buildIncomeRow('Booster Bonus', data.boosterBonus.toString()),
            _buildIncomeRow('Direct Income', data.directIncome.toString()),
            _buildtotalAmountRow('Total (B)', data.totalAmountB.toString()),
            _buildtotalAmountRow('Total (A + B)', data.totalAmountAb.toString()),
          ],
        ),
      ],
    );
  }

  TableRow _buildRow(String key, String value) {
    return TableRow(
      children: [
        _buildCell(key),
        _buildCell(value),
      ],
    );
  }

  Widget _buildCell(String value) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        value,
        style: const TextStyle(fontSize: 14),
      ),
    );
  }


  TableRow _buildIncomeRow(String key, String value) {
    return TableRow(
      children: [
        _buildAmountCell(key),
        _buildAmountCell(value),
      ],
    );
  }


  Widget _buildAmountCell(String value) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Text(
        value,
        style: TextStyle(fontSize: 14),
        textAlign: TextAlign.right,
      ),
    );
  }


  TableRow  _buildtotalAmountRow(String key, String value) {
    return TableRow(
      children: [
        _buildtotalAmountCell(key),
        _buildtotalAmountCell(value),
      ],
    );
  }


  Widget _buildtotalAmountCell(String value) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Text(
        value,
        style: TextStyle(fontSize: 14,fontWeight: FontWeight.w700),
        textAlign: TextAlign.right,
      ),
    );
  }
}