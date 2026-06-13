import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';

class MonthlyIncomeStatement extends StatefulWidget {
  final int payoutid;

  MonthlyIncomeStatement({required this.payoutid});

  @override
  _MonthlyIncomeStatementState createState() =>
      _MonthlyIncomeStatementState();
}

class _MonthlyIncomeStatementState extends State<MonthlyIncomeStatement> {
  @override
  void initState() {
    super.initState();
    final distributorProvider =
    Provider.of<DistributorProvider>(context, listen: false);
    distributorProvider.fetchMonthlytBusinessPrintTable(widget.payoutid); // Fetch data
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    var provider = Provider.of<DistributorProvider>(context);
    var data = provider.monthlyBusinessPrintShowModel;

    if (data.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text('MONTHLY INCOME STATEMENT'),
        ),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // Access the first model in the list safely
    final MonthlyBusinessPrintShowModel matchingIncome = data.first;

    return Scaffold(
      appBar: AppBar(
        title: Text('MONTHLY INCOME STATEMENT'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Center(
                child: Text(
                  'HOPRISE WELLNESS PRIVATE LIMITED',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  '3/231 Sukhadiya Nagar, Bhilwara,RAJASTHAN',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ),
              const Divider(thickness: 1),
              const SizedBox(height: 8),
              _buildDetailsTable(context, screenWidth, matchingIncome),
              const SizedBox(height: 16),
              _buildMonthlyBusinessStatement(screenWidth, matchingIncome),
              const SizedBox(height: 16),
              _buildBusinessStatement(screenWidth, matchingIncome),
              const SizedBox(height: 16),
              _buildIncomeStatement(screenWidth, matchingIncome),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsTable(
      BuildContext context, double screenWidth, MonthlyBusinessPrintShowModel matchingIncome) {
    return Table(
      border: TableBorder.all(),
      columnWidths: {
        0: FlexColumnWidth(3),
        1: FlexColumnWidth(5),
      },
      children: [
        _buildRow('User ID', matchingIncome.username),
        _buildRow('Name', matchingIncome.distName),
        _buildRow('Address', matchingIncome.address),
        _buildRow('State', matchingIncome.state),
        _buildRow('Mobile No', matchingIncome.mobileNo),


      ],
    );
  }
  Widget _buildMonthlyBusinessStatement(
      double screenWidth, MonthlyBusinessPrintShowModel matchingIncome) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ' ${matchingIncome.incomeNo.toString()}',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        // SizedBox(height: 10),
        // Table(
        //   border: TableBorder.all(),
        //   columnWidths: {
        //     0: FlexColumnWidth(2),
        //     1: FlexColumnWidth(2),
        //   },
        //   children: [
        //     _buildRow('Income No :', matchingIncome.incomeNo.toString()),
        //
        //     // _buildRow('Rest All RBV	', matchingIncome.re.toString()),
        //
        //   ],
        // ),

      ],
    );
  }
  Widget _buildBusinessStatement(
      double screenWidth, MonthlyBusinessPrintShowModel matchingIncome) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'BUSINESS DETAILS:-',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Table(
          border: TableBorder.all(),
          columnWidths: {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(2),
          },
          children: [
            // _buildIncomeRow('Total RBV', matchingIncome.groupBv.toStringAsFixed(2)),
            _buildIncomeRow('Major Group PV', matchingIncome.teamABv.toStringAsFixed(2)),
            _buildIncomeRow('Rest All PV', (matchingIncome.teamBBv).toStringAsFixed(2),)

            // _buildRow('Rest All RBV	', matchingIncome.re.toString()),

          ],
        ),

      ],
    );
  }
  Widget _buildIncomeStatement(
      double screenWidth, MonthlyBusinessPrintShowModel matchingIncome) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'INCOME DETAILS:-',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Table(
          border: TableBorder.all(),
          columnWidths: {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(2),
          },
          children: [
            _buildIncomeRow('Fast Track Bonus', matchingIncome.fastTrackBonus.toStringAsFixed(2)),
            _buildIncomeRow('Rep.Mentorship Incentive', matchingIncome.repMentorshipBonus.toStringAsFixed(2)),
            _buildIncomeRow('Startup Bonus', matchingIncome.startUpBonus.toStringAsFixed(2)),
            _buildIncomeRow('Travel Bonus', matchingIncome.travelBonus.toStringAsFixed(2)),
            _buildIncomeRow('Active Bonus', matchingIncome.activeNonus.toStringAsFixed(2)),
            _buildIncomeRow('Super Active Bonus', matchingIncome.superActiveNonus.toStringAsFixed(2)),
            _buildIncomeRow('House Bonus', matchingIncome.houseBonus.toStringAsFixed(2)),
            _buildIncomeRow('Car Bonus', matchingIncome.carBonus.toStringAsFixed(2)),
            _buildIncomeRow('Leadership Bonus', matchingIncome.leadershipBonus.toStringAsFixed(2)),
            _buildIncomeRow('Life Style Bonus', matchingIncome.lifeStyleBonus.toStringAsFixed(2)),
            _buildIncomeRow('Annual Royalty Bonus', matchingIncome.lifetimeRoyaltyBonus.toStringAsFixed(2)),
            _buildIncomeRow('Referral Income', matchingIncome.referenceAmount.toStringAsFixed(2)),
            _buildtotalAmountRow('Total Amount	', matchingIncome.totalAmount.toStringAsFixed(2)),
            _buildIncomeRow('Less(-)', matchingIncome.lessAmount.toStringAsFixed(2)),
            _buildtotalAmountRow('Net Amount', matchingIncome.netAmount.toStringAsFixed(2)),
            _buildIncomeRow('TDS(-)', matchingIncome.tds.toStringAsFixed(2)),
            _buildtotalAmountRow('Payable Amount', matchingIncome.payAmount.toStringAsFixed(2)),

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
        style: TextStyle(fontSize: 14),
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