import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../constants/assets.dart';
import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../constants/assets.dart';
import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';

class ViewOrderItemDetailPage extends StatefulWidget {
  final String strDate;
  final String endDate;

  const ViewOrderItemDetailPage({super.key, required this.strDate, required this.endDate});

  @override
  State<ViewOrderItemDetailPage> createState() => _ViewOrderItemDetailPageState();
}

class _ViewOrderItemDetailPageState extends State<ViewOrderItemDetailPage> {
  bool isLoading = true;
  bool noDataFound = false;
  late var orderDetails;
  double totalRBV = 0.0;
  double totalFBV = 0.0;
  double totalOrderValue = 0.0;

  @override
  void initState() {
    super.initState();
    _fetchOrderDetails();
  }

  Future<void> _fetchOrderDetails() async {
    setState(() {
      isLoading = true;
    });

    try {
      await context.read<DistributorProvider>().fetchViewOrderTable(
        strDate: widget.strDate,
        endDate: widget.endDate,
      );

      setState(() {
        isLoading = false;
        noDataFound = context.read<DistributorProvider>().viewOrderTableModel.isEmpty;
      });

      // Reset totals
      totalRBV = 0.0;
      totalFBV = 0.0;
      totalOrderValue = 0.0;

      // Calculate totals based on the fetched data
      for (var item in context.read<DistributorProvider>().viewOrderTableModel) {
        totalRBV += item.totalBv ?? 0.0;
        totalFBV += item.totalPv ?? 0.0;
        totalOrderValue += item.orderValue ?? 0.0;
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        noDataFound = true;
      });
      print('Error fetching data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Order'),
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
            : Column(
          children: [
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: distributorProvider.viewOrderTableModel.length,
                itemBuilder: (context, index) {
                  final item = distributorProvider.viewOrderTableModel[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ViewOrderDetailsPage(
                              orderno: item.orderNo.toString(),
                            ),
                          ),
                        );
                      });
                    },
                    child: Card(
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  Assets.order,
                                  height: 50,
                                ),
                                AppTheme.horizontalSpacing(),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Order #${item.orderNoDisplay}',
                                      style: context.textTheme.titleMedium,
                                    ),
                                    AppTheme.verticalSpacing(mul: 0.5),
                                    Text(
                                      'Placed on ${item.orderDate}',
                                      style: context.textTheme.labelMedium
                                          ?.copyWith(color: Colors.grey),
                                    ),
                                    AppTheme.verticalSpacing(mul: 0.5),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: 'Items: ',
                                                style: context.textTheme.labelMedium,
                                              ),
                                              TextSpan(
                                                text: '${item.itemList.length}',
                                                style: context.textTheme.labelLarge?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        AppTheme.horizontalSpacing(mul: 3),
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: 'Order Value: ',
                                                style: context.textTheme.labelMedium,
                                              ),
                                              TextSpan(
                                                text: item.orderValue.toString(),
                                                style: context.textTheme.labelLarge?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    AppTheme.verticalSpacing(mul: 0.5),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Sale Type: ',
                                            style: context.textTheme.labelMedium,
                                          ),
                                          TextSpan(
                                            text: item.saleType.toString(),
                                            style: context.textTheme.labelLarge?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    AppTheme.verticalSpacing(mul: 0.5),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Purchase Method: ',
                                            style: context.textTheme.labelMedium,
                                          ),
                                          TextSpan(
                                            text: item.purchaseMethod,
                                            style: context.textTheme.labelLarge?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Divider(
                              color: Colors.grey.shade200,
                            ),
                            Row(
                              children: [
                                const Icon(Icons.check_circle, color: Colors.green),
                                AppTheme.horizontalSpacing(),
                                Text(
                                  'Status : ${item.orderStatus}',
                                  style: context.textTheme.titleSmall?.copyWith(
                                    color: Colors.grey.shade500,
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
            ),
            BottomSheet(
              onClosing: () {},
              builder: (context) {
                return Container(
                  decoration: BoxDecoration(
                    color: context.colorScheme.secondary.withOpacity(0.05),
                  ),
                  padding: AppTheme.boxPadding * 1.5,
                  height: 140,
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
                                'Total PV',
                                style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                totalFBV.toString(),
                                style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),

                          // AppTheme.verticalSpacing(),
                          // Divider(
                          //   color: Colors.grey.shade300,
                          // ),
                          // AppTheme.verticalSpacing(),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Text(
                          //       'Total RBV',
                          //       style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                          //     ),
                          //     Text(
                          //       totalRBV.toString(),
                          //       style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                          //     ),
                          //   ],
                          // ),
                          AppTheme.verticalSpacing(),
                          Divider(
                            color: Colors.grey.shade300,
                          ),
                          AppTheme.verticalSpacing(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total Order Value',
                                style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                totalOrderValue.toStringAsFixed(2),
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
        ),
      ),
    );
  }
}

class ViewOrderDetailsPage extends StatefulWidget {
  final String orderno;

  const ViewOrderDetailsPage({super.key, required this.orderno});

  @override
  State<ViewOrderDetailsPage> createState() => _ViewOrderDetailsPageState();
}

class _ViewOrderDetailsPageState extends State<ViewOrderDetailsPage> {
  OrderDetailModel? orderDetails;
  @override
  void initState() {
    super.initState();
    _fetchOrderDetails();
  }
  Future<void> _fetchOrderDetails() async {
    final provider = Provider.of<DistributorProvider>(context, listen: false);

    // Fetch from API
    await provider.fetchViewOrderDetails(orderNo: widget.orderno);

    setState(() {
      orderDetails = provider.orderDetailData;
    });
  }
  @override
  Widget build(BuildContext context) {
    if (orderDetails == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
        appBar: AppBar(
          title: const Text('Order Details'),
        ),
        body: Container(
            margin: AppTheme.boxPadding,
            child: ListView(
                children: [
                  Row(
                    children: [
                      Image.asset(
                        Assets.order,
                        height: 70,
                      ),
                      AppTheme.horizontalSpacing(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Order #${orderDetails!.orderNoDisplay}',
                              style: context.textTheme.titleMedium),
                          AppTheme.verticalSpacing(mul: 0.5),
                          Text('Placed on ${orderDetails!.orderDate}',
                              style: context.textTheme.labelMedium
                                  ?.copyWith(color: Colors.grey)),
                          AppTheme.verticalSpacing(mul: 0.5),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Items: ',
                                  style: context.textTheme.labelMedium,
                                ),
                                TextSpan(
                                  text: '${orderDetails!.itemList.length}',
                                  style: context.textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          AppTheme.horizontalSpacing(mul: 3),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Status: ',
                                  style: context.textTheme.labelMedium,
                                ),
                                TextSpan(
                                  text: '${orderDetails!.orderStatus}',
                                  style: context.textTheme.labelLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Divider(
                    color: Colors.grey.shade300,
                  ),
                  AppTheme.verticalSpacing(),
                  Text(
                    '${orderDetails!.itemList.length} items',
                    style: context.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  AppTheme.verticalSpacing(mul: 2),
                  Container(
                    height: 160.0 * orderDetails!.itemList.length,
                    child: ListView.builder(
                      itemCount: orderDetails!.itemList.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        var currentProduct = orderDetails!.itemList[index];
                        return Container(
                          color: Colors.white,
                          padding: AppTheme.boxPadding,
                          margin: AppTheme.boxPadding / 2,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              currentProduct.imgUrl.isNotEmpty
                                  ? Image.network(
                                currentProduct.imgUrl,
                                width: 100,
                                height: 120,
                                fit: BoxFit.fill,
                                errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    'assets/loading.gif',
                                    width: 100,
                                    height: 120,
                                    fit: BoxFit.contain,
                                  );
                                },
                              )
                                  : Image.asset(
                                'assets/loading.gif',
                                width: 100,
                                height: 120,
                                fit: BoxFit.contain,
                              ),
                              AppTheme.horizontalSpacing(mul: 1),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppTheme.verticalSpacing(mul: 0.2),
                                    Text(
                                      currentProduct.itemName,
                                      maxLines: 2,
                                      softWrap: true,
                                      overflow: TextOverflow.ellipsis, // 2 lines se zyada hone par "..." dikhayega
                                      style: context.textTheme.labelLarge?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        height: 1.2, // Lines ke beech balance spacing ke liye
                                      ),
                                    ),
                                    Divider(
                                      color: Colors.grey.shade200,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: 'Rate : ',
                                                style: context.textTheme
                                                    .labelLarge
                                                    ?.copyWith(
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              TextSpan(
                                                text: '\u{20B9} ${currentProduct
                                                    .dp}',
                                                style: context.textTheme
                                                    .labelLarge
                                                    ?.copyWith(
                                                  letterSpacing: 0.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: 'Qty : ',
                                                style: context.textTheme
                                                    .labelLarge
                                                    ?.copyWith(
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              TextSpan(
                                                text: '${currentProduct
                                                    .itemQty}',
                                                style: context.textTheme
                                                    .labelLarge
                                                    ?.copyWith(
                                                  letterSpacing: 0.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    AppTheme.verticalSpacing(mul: 1),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .spaceBetween,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: 'FBV : ',
                                                style: context.textTheme
                                                    .labelLarge
                                                    ?.copyWith(
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              TextSpan(
                                                text: ' ${currentProduct.totalPV}',
                                                style: context.textTheme
                                                    .labelLarge
                                                    ?.copyWith(
                                                  letterSpacing: 0.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: 'RBV : ',
                                                style: context.textTheme
                                                    .labelLarge
                                                    ?.copyWith(
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              TextSpan(
                                                text: '${currentProduct.totalBV}',
                                                style: context.textTheme
                                                    .labelLarge
                                                    ?.copyWith(
                                                  letterSpacing: 0.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    AppTheme.verticalSpacing(mul: 1),
                                    Align(
                                      alignment:Alignment.centerRight,
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Amount : ',
                                              style: context.textTheme
                                                  .labelLarge
                                                  ?.copyWith(
                                                color: Colors.grey,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            TextSpan(
                                              text: '\u{20B9} ${currentProduct.totalAmount}',
                                              style: context.textTheme
                                                  .labelLarge
                                                  ?.copyWith(
                                                letterSpacing: 0.0,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Divider(
                    color: Colors.grey.shade300,
                  ),
                  Container(
                      padding: AppTheme.boxPadding,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Order information',
                              style: context.textTheme.titleMedium
                                  ?.copyWith(color:Color(0xFF2E5941)),
                            ),
                            AppTheme.verticalSpacing(),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Shipping Address : ',
                                    style: context.textTheme.titleMedium
                                        ?.copyWith(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w400),
                                  ),
                                  TextSpan(
                                      text: orderDetails!.shippingAddress,
                                      style: context.textTheme.labelLarge
                                          ?.copyWith(
                                        letterSpacing: 0.0,
                                      )),
                                ],
                              ),
                            ),
                            AppTheme.verticalSpacing(mul: 2),
                            AppTheme.verticalSpacing(mul: 2),
                            Table(
                                defaultVerticalAlignment: TableCellVerticalAlignment
                                    .middle,
                                columnWidths: const {
                                  0: FlexColumnWidth(2),
                                  1: FlexColumnWidth(1),
                                },
                                children: [

                                  TableRow(
                                    children: [
                                      Text(
                                        'Total PV',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                          color: Colors.black,
                                        ),
                                      ),
                                      Text(
                                        '${orderDetails!.totalPV}',
                                        textAlign: TextAlign.end,
                                        style: context.textTheme.titleMedium?.copyWith(
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const TableRow(children: [
                                    Divider(
                                      color: Colors.grey,
                                    ),
                                    Divider(
                                      color: Colors.grey,
                                    ),
                                  ]),
                                  TableRow(
                                    children: [
                                      Text(
                                        'Total RBV',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                          color: Colors.black,
                                        ),
                                      ),
                                      Text(
                                        '${orderDetails!.totalBV}',
                                        textAlign: TextAlign.end,
                                        style: context.textTheme.titleMedium?.copyWith(
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const TableRow(children: [
                                    Divider(
                                      color: Colors.grey,
                                    ),
                                    Divider(
                                      color: Colors.grey,
                                    ),
                                  ]),
                                  TableRow(
                                    children: [
                                      Text(
                                        'Freight Charges',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                          color: Colors.black,
                                        ),
                                      ),
                                      Text(
                                        '${orderDetails!.freightCharges}',
                                        textAlign: TextAlign.end,
                                        style: context.textTheme.titleMedium?.copyWith(
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const TableRow(children: [
                                    Divider(
                                      color: Colors.grey,
                                    ),
                                    Divider(
                                      color: Colors.grey,
                                    ),
                                  ]),
                                  TableRow(
                                    children: [
                                      Text(
                                        'Order Value',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                          color: Colors.black,
                                        ),
                                      ),
                                      Text(
                                        '${orderDetails!.orderValue}',
                                        textAlign: TextAlign.end,
                                        style: context.textTheme.titleMedium?.copyWith(
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),

                                ]
                            )
                          ]
                      )
                  )
                ]
            )
        )
    );
  }
}
