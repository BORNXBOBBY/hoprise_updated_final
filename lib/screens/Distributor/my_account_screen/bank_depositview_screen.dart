import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../providers/distributor_provider.dart';


class BankDepositViewScreen extends StatefulWidget {
  const BankDepositViewScreen({super.key});

  @override
  State<BankDepositViewScreen> createState() => _BankDepositViewScreenState();
}

class _BankDepositViewScreenState extends State<BankDepositViewScreen> {
  void navigateToDetail(String type, String paymentMode) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DepositDetailScreen(depositType: type, paymentMode: paymentMode),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bank Deposit View'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1,
            children: [
              DepositOption(
                icon: Icons.receipt_long,
                title: "Cheque Details",
                onTap: () => navigateToDetail("Cheque", "Cheque"),
              ),
              DepositOption(
                icon: Icons.account_balance,
                title: "NEFT Details",
                onTap: () => navigateToDetail("NEFT", "NEFT"),
              ),
              DepositOption(
                icon: Icons.money,
                title: "Cash Details",
                onTap: () => navigateToDetail("Cash", "Cash"),
              ),
              DepositOption(
                icon: Icons.payment,
                title: "UPI/Wallet",
                onTap: () => navigateToDetail("UPI", "UPI"),
              ),
              DepositOption(
                icon: Icons.attach_money,
                title: "IMPS/Others",
                onTap: () => navigateToDetail("IMPS/Others", "Others"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DepositOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const DepositOption({
    required this.icon,
    required this.title,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),

        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 70, color: Colors.green.shade400),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}



class DepositDetailScreen extends StatefulWidget {
  final String depositType;
  final String paymentMode;

  const DepositDetailScreen({
    super.key,
    required this.depositType,
    required this.paymentMode,
  });

  @override
  State<DepositDetailScreen> createState() => _DepositDetailScreenState();
}

class _DepositDetailScreenState extends State<DepositDetailScreen> {
  int? selectedIndex;
  bool isLoading = true;
  bool noDataFound = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      try {
        var userId = await context.read<DistributorProvider>().getUserId();
        await context.read<DistributorProvider>().fetchBankDepositViewTable(type: widget.paymentMode);
        var provider = context.read<DistributorProvider>();
        if (provider.bankDepositViewTable == null || provider.bankDepositViewTable.isEmpty || userId == null) {
          setState(() {
            noDataFound = true;
          });
        }
      } catch (e) {
        noDataFound = true;
      } finally {
        setState(() {
          isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<DistributorProvider>(context);
    var data = provider.bankDepositViewTable;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text('${widget.depositType} Details')),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : noDataFound
            ? Center(
          child: Image.asset('assets/no_Data.png'),
        )
            : ListView.builder(
          shrinkWrap: true,
          itemCount: data.length,
          itemBuilder: (context, index) {
            final voucher = data[index];
            bool isSelected = selectedIndex == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = isSelected ? null : index;
                });
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildRow('Transaction ID :', voucher.voucherNo),
                      _buildRow('Transaction Date :', _formatDate(voucher.voucherDate)),
                      _buildRow('Amount :', voucher.depositeAmount.toString()),
                      _buildRow('Company Bank :', voucher.paidToCompanyBank),
                      _buildRow('Branch Name :', voucher.depositeBranchName),
                      if (isSelected) ...[
                        _buildRow('IFSC Code :', voucher.depositeBranchIfscCode),
                        _buildRow('Status :', voucher.status),
                      ],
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

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(value),
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final DateTime parsedDate = DateTime.parse(dateString);
      final DateFormat formatter = DateFormat('dd/MM/yyyy');
      return formatter.format(parsedDate);
    } catch (e) {
      return dateString;
    }
  }
}
