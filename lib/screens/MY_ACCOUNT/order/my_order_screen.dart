import 'package:hoprise/model/order_list_model.dart';
import 'package:hoprise/providers/loginProvider.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/screens/noData_screen.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:hoprise/widgets/textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../constants/assets.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  // List cart = [];
  @override
  void initState() {
    // TODO: implement initState

    context.read<ShoppingProvider>().getAllOrders();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var order = provider.orderListModel;
    return Scaffold(
      appBar: AppBar(
        title: Text('Order'),
      ),
      body: order.isEmpty
          ? NoDataScreen(
              image: Assets.noOrder,
              subtitle:
                  'Order Section is empty. After placing order, you can track them from here!',
              buttonText: 'Explore Shopping',
              onPressed: () {
                context.pushNamed(AppPages.home);
              },
              title: 'You haven’t placed any order yet!',
            )
          : SingleChildScrollView(
              child: Container(
                margin: AppTheme.boxPadding,
                height: context.screenHeight,
                child: ListView.builder(
                  itemCount: order.length,
                  itemBuilder: (context, index) {
                    var currentOrder = order[index];
                    return GestureDetector(
                      onTap: () {
                        provider.currentOrderProductList = currentOrder;
                        context.pushNamed(AppPages.OrderDetailsPage);
                      },
                      child: OrderCard(
                        order: currentOrder,
                      ),
                    );
                  },
                ),
              ),
            ),

    );
  }
}

class OrderCard extends StatefulWidget {
  final OrderListModel order;

  OrderCard({
    required this.order,
  });

  @override
  _OrderCardState createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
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
                    Text('Order #${widget.order.orderNo}',
                        style: context.textTheme.titleMedium),
                    AppTheme.verticalSpacing(mul: 0.5),
                    Text('Placed on ${widget.order.orderDate}',
                        style: context.textTheme.labelMedium
                            ?.copyWith(color: Colors.grey)),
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
                                text: '${widget.order.itemList.length}',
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
                                text: 'Amount: ',
                                style: context.textTheme.labelMedium,
                              ),
                              TextSpan(
                                text: widget.order.orderValue.toString(),
                                style: context.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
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
                Text('Order ${widget.order.orderStatus}',
                    style: context.textTheme.titleSmall?.copyWith(
                      color: Colors.grey.shade500,
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class OrderDetailsPage extends StatefulWidget {
  const OrderDetailsPage({super.key});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var product = provider.currentOrderProductList;
    double selectedRating = 5.0;
    String comment = "";
    return Scaffold(
      // backgroundColor: Colors.white,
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
                    Text('Order #${product?.orderNo}',
                        style: context.textTheme.titleMedium),
                    AppTheme.verticalSpacing(mul: 0.5),
                    Text('Placed on ${product?.orderDate}',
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
                            text: '${product?.itemList.length}',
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
                            text: '${product?.orderStatus}',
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
              '${product?.itemList.length} items',
              style: context.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            AppTheme.verticalSpacing(mul: 2),
            Container(
              height: 160.0 * product!.itemList.length,
              child: ListView.builder(
                  itemCount: product.itemList.length ?? 0,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    var currentProduct = product.itemList[index];

                    return Container(
                      color: Colors.white,
                      padding: AppTheme.boxPadding,
                      margin: AppTheme.boxPadding / 2,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            currentProduct.imgUrl,
                            width: 100,
                            height: 120,
                            fit: BoxFit.fill,
                          ),
                          AppTheme.horizontalSpacing(mul: 1),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Text(
                                //   '$index Brand Name',
                                //   style: context.textTheme.labelMedium
                                //       ?.copyWith(
                                //           color: Colors.red,
                                //           fontWeight: FontWeight.bold),
                                // ),
                                AppTheme.verticalSpacing(mul: 0.2),
                                // Text(
                                //   currentProduct.itemName,
                                //   overflow: TextOverflow.ellipsis,
                                //   style: context.textTheme.labelLarge
                                //       ?.copyWith(fontWeight: FontWeight.w600),
                                // ),
                                Text(
                                  currentProduct.itemName,
                                  maxLines: 3, // Text ko 2 lines tak allow karega
                                  softWrap: true, // Text ko agli line par move hone dega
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Price : ',
                                            style: context.textTheme.labelLarge
                                                ?.copyWith(
                                              color: Colors.grey,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          TextSpan(
                                            text:
                                                '\u{20B9} ${currentProduct.dp}',
                                            style: context.textTheme.labelLarge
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
                                            style: context.textTheme.labelLarge
                                                ?.copyWith(
                                              color: Colors.grey,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          TextSpan(
                                            text: '${currentProduct.itemQty}',
                                            style: context.textTheme.labelLarge
                                                ?.copyWith(
                                              letterSpacing: 0.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    CustomTextBtn(
                                      onPressed: () {
                                        showModalBottomSheet(
                                          context: context,
                                          builder: (context) => Container(
                                            height: context.screenHeight,
                                            padding: AppTheme.boxPadding,
                                            width: context.screenWidth,
                                            child: Column(
                                              children: [
                                                const Text(
                                                  'Did you rate the product ?',
                                                  style: TextStyle(
                                                      fontSize: 18.0,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                AppTheme.verticalSpacing(
                                                    mul: 2),
                                                RatingBar.builder(
                                                  initialRating: selectedRating,
                                                  minRating: 1,
                                                  direction: Axis.horizontal,
                                                  allowHalfRating: false,
                                                  itemCount: 5,
                                                  itemPadding: AppTheme
                                                      .screenHorizontalPadding,
                                                  itemBuilder: (context, _) =>
                                                      const Icon(
                                                    Icons.star,
                                                    color: Colors.amber,
                                                  ),
                                                  onRatingUpdate: (rating) {
                                                    setState(() {
                                                      selectedRating = rating;
                                                    });
                                                  },
                                                ),
                                                AppTheme.verticalSpacing(
                                                    mul: 2),
                                                // Row(
                                                //   mainAxisAlignment:
                                                //       MainAxisAlignment.center,
                                                //   children: List.generate(
                                                //       5,
                                                //       (index) =>
                                                //           _buildStar(index)),
                                                // ),

                                                Text(
                                                  'Please share your opinion about the product',
                                                  textAlign: TextAlign.center,
                                                  style: context
                                                      .textTheme.labelLarge
                                                      ?.copyWith(
                                                    // fontSize: 14.0,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                                AppTheme.verticalSpacing(),
                                                Expanded(
                                                  child: TextField(
                                                    maxLines: null,
                                                    expands: true,
                                                    onChanged: (val) {
                                                      comment = val;
                                                      setState(() {});
                                                    },
                                                    decoration: InputDecoration(
                                                      hintText: 'Your review',
                                                      border:
                                                          OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                      contentPadding:
                                                          AppTheme.boxPadding,
                                                    ),
                                                  ),
                                                ),
                                                AppTheme.verticalSpacing(),
                                                SizedBox(
                                                  width: double.infinity,
                                                  child: CustomElevatedBtn(
                                                    onPressed: () {
                                                      provider
                                                          .updateProductReview(
                                                        productId:
                                                            currentProduct
                                                                .productId,
                                                        comment: comment,
                                                        name: currentProduct.customerName,
                                                        orderNo: currentProduct
                                                            .orderNo,
                                                        rating: selectedRating,
                                                      );
                                                      context.pop();
                                                    },
                                                    // style: ElevatedButton
                                                    //     .styleFrom(
                                                    //   backgroundColor:
                                                    //       Colors.orange,
                                                    //   padding:
                                                    //       AppTheme.boxPadding,
                                                    // ),
                                                    // child: const Text(
                                                    text: 'Send Review',
                                                    // style: TextStyle(
                                                    //     fontSize: 16.0,
                                                    //     color: Colors.white),
                                                    // ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                      text: 'Rate & Review Us',
                                     color: Color(0xFF2E5941),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
            ),
            // AppTheme.verticalSpacing(),
            Divider(
              color: Colors.grey.shade300,
            ),
            Container(
              // color: Colors.white,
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
                          style: context.textTheme.titleMedium?.copyWith(
                              color: Colors.grey,
                              fontWeight: FontWeight
                                  .w400), // Adjust color and style as needed
                        ),
                        TextSpan(
                            text:
                                product.shippingAddress,
                            style: context.textTheme.labelLarge?.copyWith(
                              letterSpacing: 0.0,
                            )),
                      ],
                    ),
                  ),
                  AppTheme.verticalSpacing(mul: 2),
                  Table(
                    // border: TableBorder.all(),
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    columnWidths: const {
                      0: FlexColumnWidth(2),
                      1: FlexColumnWidth(1),
                    },
                    children: [
                      TableRow(
                        children: [
                          Text(
                            'Amount',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: Colors.grey,
                                ),
                          ),
                          Text(
                            "\u{20B9} ${product?.amount}",
                            textAlign: TextAlign.end,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ],
                      ),
                      TableRow(
                        children: [
                          Text(
                            'CGST Amount',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: Colors.grey,
                                ),
                          ),
                          Text(
                            "\u{20B9} ${product?.cgstAmount}",
                            textAlign: TextAlign.end,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ],
                      ),
                      TableRow(
                        children: [
                          Text(
                            'SGST Amount',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: Colors.grey,
                                ),
                          ),
                          Text(
                            "\u{20B9} ${product?.sgstAmount}",
                            textAlign: TextAlign.end,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ],
                      ),
                      TableRow(
                        children: [
                          Text(
                            'IGST Amount',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: Colors.grey,
                                ),
                          ),
                          Text(
                            "\u{20B9} ${product?.igstAmount}",
                            textAlign: TextAlign.end,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ],
                      ),
                      TableRow(
                        children: [
                          Text(
                            'Freight Charges',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: Colors.grey,
                                ),
                          ),
                          Text(
                            "\u{20B9} ${product?.freightCharges}",
                            textAlign: TextAlign.end,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ],
                      ),
                      TableRow(
                        children: [
                          Text(
                            'Other Charges',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: Colors.grey,
                                ),
                          ),
                          Text(
                            "\u{20B9} ${product?.otherCharges}",
                            textAlign: TextAlign.end,
                            style: Theme.of(context).textTheme.titleSmall,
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
                            'Total Amount',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Colors.black,
                                ),
                          ),
                          Text(
                            "\u{20B9} ${product?.orderValue}",
                            textAlign: TextAlign.end,
                            style: context.textTheme.titleMedium?.copyWith(
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  AppTheme.verticalSpacing(mul: 2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
