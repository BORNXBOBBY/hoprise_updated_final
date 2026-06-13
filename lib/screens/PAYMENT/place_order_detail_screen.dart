import 'package:flutter/material.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:provider/provider.dart';
class PlaceOrderDetailScreen extends StatefulWidget {
  const PlaceOrderDetailScreen({super.key});

  @override
  State<PlaceOrderDetailScreen> createState() => _PlaceOrderDetailScreenState();
}

class _PlaceOrderDetailScreenState extends State<PlaceOrderDetailScreen> {
  double totalAmount = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCartTotals();
    });
  }

  Future<void> _loadCartTotals() async {
    final provider = context.read<ShoppingProvider>();
    await provider.calculateCartTotalAmount(); // Normal Sale or whatever is needed

    setState(() {
      totalAmount = provider.cartTotalAmount;
    });
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    return Scaffold(
      body: SingleChildScrollView(  // Wrap the entire body in SingleChildScrollView to allow scrolling
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 10,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildOrderSummaryRow('Product', 'Subtotal', isHeader: true),
                    Divider(color: Colors.grey.shade300),
                    // Dynamically sized ListView without fixed height
                    ListView.builder(
                      shrinkWrap: true, // Make the ListView size dynamically
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: provider.cartModel.length,
                      itemBuilder: (context, index) {
                        var item = provider.cartModel[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start, // Ensure alignment of text even if it wraps
                                children: [
                                  Text(
                                    '${item.srno}. ',
                                    style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w500),
                                  ),
                                  Expanded(  // This ensures the product name can wrap and not affect layout
                                    child: Text(
                                      item.productName,
                                      style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w500),
                                      maxLines: 2,  // Limit text to two lines
                                      overflow: TextOverflow.ellipsis,  // Prevent text overflow
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    '${item.amount}',
                                    style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(
                                    'Qty: ${item.qty}',
                                    style: TextStyle(fontSize: 14.0, color: Colors.grey[700]),
                                  ),
                                  SizedBox(width: 20),
                                  Text(
                                    'Rate: ₹${item.dp}',
                                    style: TextStyle(fontSize: 14.0, color: Colors.grey[700]),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    Divider(color: Colors.grey.shade300),
                    _buildOrderSummaryRow('Shipping charges', '${provider.cartTotalShipCharge}'),
                    _buildOrderSummaryRow('Total PV', '${provider.cartTotalFBV}'),
                    // _buildOrderSummaryRow('Total RBV', '${provider.cartTotalRBV}'),

                    _buildOrderSummaryRow('Subtotal', '${provider.cartTotalDPAmount}', isBold: true),
                    Divider(color: Colors.grey.shade300),
                    _buildOrderSummaryRow('Total', '${provider.cartTotalAmount}', isBold: true),
                  ],
                ),
              ),
              SizedBox(height: 20),
              _buildPrivacyPolicyText(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderSummaryRow(String label, String value, {bool isHeader = false, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 10.0),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isHeader ? 16.0 : 14.0,
              fontWeight: isBold || isHeader ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Spacer(),  // Ensure the label and value are pushed apart
          Text(
            value,
            style: TextStyle(
              fontSize: isHeader ? 16.0 : 14.0,
              fontWeight: isBold || isHeader ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacyPolicyText() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Text(
        "By placing this order, you agree to our Terms & Conditions and Privacy Policy.",
        style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
      ),
    );
  }
}