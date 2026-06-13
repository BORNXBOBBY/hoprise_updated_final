import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';

class MatchingIncomePrintScreen extends StatefulWidget {
  final int payoutId;
  MatchingIncomePrintScreen({required this.payoutId});
  @override
  _MatchingIncomePrintScreenState createState() =>
      _MatchingIncomePrintScreenState();
}

class _MatchingIncomePrintScreenState extends State<MatchingIncomePrintScreen> {
  bool isLoading = true;
  bool noDataFound = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      try {
        final distributorProvider =
            Provider.of<DistributorProvider>(context, listen: false);
        await distributorProvider
            .fetchMatchingIncomePrintTable(widget.payoutId);

        // Check if data is empty after fetching
        final data = distributorProvider.matchingIncomePrintShowModel;
        if (data == null || data.isEmpty) {
          setState(() {
            noDataFound = true;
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
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    var provider = Provider.of<DistributorProvider>(context);
    var data = provider.matchingIncomePrintShowModel;

    return Scaffold(
      appBar: AppBar(
        title: Text('Matching Income Print'),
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
          : noDataFound || data.isEmpty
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
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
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
                        _buildDetailsTable(context, screenWidth, data[0]),
                        const SizedBox(height: 16),
                        _buildIncomeStatement(screenWidth, data[0]),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _buildDetailsTable(BuildContext context, double screenWidth,
      MatchingIncomePrintShowModel matchingIncome) {
    return Table(
      border: TableBorder.all(),
      columnWidths: {
        0: FlexColumnWidth(3),
        1: FlexColumnWidth(5),
      },
      children: [
        _buildRow('Payout Date', matchingIncome.payoutDate),
        _buildRow('User ID', matchingIncome.username),
        _buildRow('Name', matchingIncome.distName),
        _buildRow('Address', matchingIncome.address),
        _buildRow('State', matchingIncome.state),
        _buildRow('Mobile No', matchingIncome.mobileNo),
        // _buildRow('Pay To', matchingIncome.payTo),
        // _buildRow('Bank Name', matchingIncome.bankName),
        // _buildRow('Account No', matchingIncome.acctNo),
        // _buildRow('IFSC Code', matchingIncome.ifscCode),
        // _buildRow('Pan No', matchingIncome.panNo),
        // _buildRow('Payout Date', matchingIncome.payoutDate),
      ],
    );
  }

  Widget _buildIncomeStatement(
      double screenWidth, MatchingIncomePrintShowModel matchingIncome) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'MATCHING INCOME STATEMENT',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Table(
          border: TableBorder.all(),
          columnWidths: {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(2),
            2: FlexColumnWidth(2),
          },
          children: [
            TableRow(
              children: [
                _buildHeaderCell('PAIR DETAILS'),
                _buildHeaderCell('LEFT'),
                _buildHeaderCell('RIGHT'),
              ],
            ),
            TableRow(
              children: [
                _buildCell('B/F'),
                _buildLeftCell(matchingIncome.bfLsidepv.toString()),
                _buildLeftCell(matchingIncome.bfRsidepv.toString()),
              ],
            ),
            TableRow(
              children: [
                _buildCell('Cur. Sch.'),
                _buildLeftCell(matchingIncome.curLsidepv.toString()),
                _buildLeftCell(matchingIncome.curRsidepv.toString()),
              ],
            ),
            TableRow(
              children: [
                _buildCell('Total'),
                _buildLeftCell(matchingIncome.totalLsidepv.toString()),
                _buildLeftCell(matchingIncome.totalRsidepv.toString()),
              ],
            ),
            TableRow(
              children: [
                _buildCell('C/F'),
                _buildLeftCell(matchingIncome.cfLsidepv.toString()),
                _buildLeftCell(matchingIncome.cfRsidepv.toString()),
              ],
            ),
          ],
        ),
        SizedBox(height: 20),
        Table(
          border: TableBorder.all(),
          columnWidths: {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(2),
          },
          children: [
            TableRow(
              children: [
                _buildHeaderCell('INCOME DETAILS'),
                _buildHeaderCell('Amount'),
              ],
            ),
            // _buildRow(
            //     'Direct Income', matchingIncome.matchingIncome.toString()),
            // _buildRow('Booster Bonus', '0.00'),
            _buildAmountRow('Magnetise Club Bonus',
                matchingIncome.magnetiseClubbonus.toStringAsFixed(2)),
            _buildAmountRow(
                'Level Income', matchingIncome.levelIncome.toStringAsFixed(2)),
            _buildAmountRow('Matching Income',
                matchingIncome.matchingIncome.toStringAsFixed(2)),
            _buildAmountRow('Mentorship Incentive',
                matchingIncome.mentorshipIncentive.toStringAsFixed(2)),
            _buildtotalAmountRow(
                'Total Amount', matchingIncome.totalAmount.toStringAsFixed(2)),
            _buildAmountRow(
                'Less(-)', matchingIncome.lessAmount.toStringAsFixed(2)),
            _buildtotalAmountRow(
                'Net Amount', matchingIncome.netAmount.toStringAsFixed(2)),
            _buildAmountRow('TDS (-)', matchingIncome.tds.toStringAsFixed(2)),
            _buildtotalAmountRow(
                'Payable Amount', matchingIncome.payAmount.toStringAsFixed(2)),
          ],
        ),
        SizedBox(height: 10),
        Text(
          'PAYMENT DUE DATE - UPCOMING MONDAY IF PERSONAL DETAILS ARE CORRECT',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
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

  Widget _buildHeaderCell(String value) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        value,
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  TableRow _buildAmountRow(String key, String value) {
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

  Widget _buildLeftCell(String value) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Text(
        value,
        style: TextStyle(fontSize: 14),
        textAlign: TextAlign.right,
      ),
    );
  }

  TableRow _buildtotalAmountRow(String key, String value) {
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
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        textAlign: TextAlign.right,
      ),
    );
  }
}
