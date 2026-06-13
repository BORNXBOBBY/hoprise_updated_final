import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/screens/noData_screen.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:provider/provider.dart';

import '../../constants/assets.dart';
import '../../constants/constant_variables.dart';
import '../../providers/loginProvider.dart';
import '../../services/app_services.dart';
import 'home_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    // TODO: implement initState

    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        await context.read<ShoppingProvider>().getCartItems();
        await context.read<ShoppingProvider>().getAllAddress();
      },
    );
    super.initState();
  }

  var userType;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var cartList = provider.cartModel;
    var address = provider.addressModel;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
      ),
      body: cartList.isNotEmpty
          ? SingleChildScrollView(
              child: Container(
                margin: AppTheme.boxPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  // padding: EdgeInsets.all(16.0),
                  children: [
                    if (address.isNotEmpty) AddressSection(),
                    AppTheme.verticalSpacing(mul: 2),
                    Text(
                      '${cartList.length} Item(s)',
                      textAlign: TextAlign.start,
                      style: context.textTheme.titleMedium,
                    ),
                    AppTheme.verticalSpacing(),
                    Container(
                      width: context.screenWidth,
                      height: (150.0 * cartList.length),
                      child: ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: cartList.length,
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              Container(
                                // height: 100,
                                margin: AppTheme.boxPadding / 2,
                                padding: AppTheme.boxPadding,
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(AppTheme.radius),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      spreadRadius: 0.1,
                                      blurRadius: 2,
                                      color: context.colorScheme.shadow
                                          .withOpacity(0.4),
                                    )
                                  ],
                                ),
                                // color: Colors.green,
                                // margin: EdgeInsets.only(bottom: 10),
                                child: Column(
                                  children: [
                                    Row(
                                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CachedNetworkImage(
                                          height: 100,
                                          width: 100,
                                          imageUrl: cartList[index].imagePath,
                                          // progressIndicatorBuilder: (context, url, download) =>
                                          //     CircularProgressIndicator(
                                          //   value: download.progress,
                                          //   strokeWidth: 2,
                                          // ),
                                          // placeholder: ,
                                          errorWidget: (context, url, error) =>
                                              Icon(Icons.error),
                                        ),
                                        AppTheme.horizontalSpacing(),
                                        Expanded(
                                          flex: 8,
                                          child: Container(
                                            // width: context.screenWidth - 160,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        cartList[index]
                                                            .productName,
                                                        // softWrap: true,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        maxLines: 1,
                                                        style: context.textTheme
                                                            .titleSmall
                                                            ?.copyWith(
                                                                color: context
                                                                    .colorScheme
                                                                    .primary,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                AppTheme.verticalSpacing(),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Consumer<LoginProvider>(
                                                      builder: (context,
                                                          loginProvider,
                                                          child) {
                                                        return loginProvider
                                                                    .userType ==
                                                                UserType
                                                                    .customer
                                                            ? Text(
                                                                'MRP: \u{20B9} ${cartList[index].mrp} ',
                                                                style: context
                                                                    .textTheme
                                                                    .titleMedium
                                                                    ?.copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: context
                                                                      .colorScheme
                                                                      .primary,
                                                                ),
                                                              )
                                                            : Text(
                                                                'DP: \u{20B9} ${cartList[index].dp} ',
                                                                style: context
                                                                    .textTheme
                                                                    .titleMedium
                                                                    ?.copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: context
                                                                      .colorScheme
                                                                      .primary,
                                                                ),
                                                              );
                                                      },
                                                    ),
                                                    AppTheme
                                                        .horizontalSpacing(),
                                                  ],
                                                ),
                                                AppTheme.verticalSpacing(),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      alignment:
                                                          Alignment.center,
                                                      height: 30,
                                                      decoration: BoxDecoration(
                                                          border: Border.all(
                                                            color: Colors
                                                                .grey.shade200,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  AppTheme
                                                                      .radius)),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceAround,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          GestureDetector(
                                                            onTap: cartList[index]
                                                                        .qty <=
                                                                    1.0
                                                                ? null
                                                                : () {
                                                                    double val =
                                                                        cartList[index]
                                                                            .qty;

                                                                    val--;

                                                                    cartList[index]
                                                                            .qty =
                                                                        val;
                                                                    provider.updateCartItemQty(
                                                                        currentProduct:
                                                                            cartList[
                                                                                index],
                                                                        qty:
                                                                            val);
                                                                    setState(
                                                                        () {});
                                                                  },
                                                            child: Container(
                                                              height: 30,
                                                              width: 30,
                                                              // margin: AppTheme
                                                              //         .boxPadding /
                                                              //     3,
                                                              decoration:
                                                                  BoxDecoration(
                                                                      color: Colors
                                                                          .grey
                                                                          .shade200,
                                                                      // border: Border
                                                                      //     .all(),
                                                                      borderRadius:
                                                                          const BorderRadius
                                                                              .only(
                                                                        topLeft:
                                                                            Radius.circular(AppTheme.radius),
                                                                        bottomLeft:
                                                                            Radius.circular(AppTheme.radius),
                                                                      )),
                                                              child: Icon(
                                                                  Icons.remove),
                                                            ),
                                                          ),
                                                          AppTheme
                                                              .horizontalSpacing(
                                                                  mul: 0.5),
                                                          Text(
                                                            '${cartList[index].qty}',
                                                            style: context
                                                                .textTheme
                                                                .labelMedium,
                                                          ),
                                                          AppTheme
                                                              .horizontalSpacing(
                                                                  mul: 0.5),
                                                          GestureDetector(
                                                            onTap: () async {
                                                              double val =
                                                                  cartList[
                                                                          index]
                                                                      .qty;
                                                              val++;

                                                              cartList[index]
                                                                  .qty = val;

                                                              provider.updateCartItemQty(
                                                                  currentProduct:
                                                                      cartList[
                                                                          index],
                                                                  qty: val);
                                                              setState(() {});
                                                            },
                                                            child: Container(
                                                                height: 30,
                                                                width: 30,
                                                                decoration:
                                                                    BoxDecoration(
                                                                        color: Colors
                                                                            .grey
                                                                            .shade200,
                                                                        // border: Border
                                                                        //     .all(),
                                                                        borderRadius:
                                                                            const BorderRadius
                                                                                .only(
                                                                          topRight:
                                                                              Radius.circular(AppTheme.radius),
                                                                          bottomRight:
                                                                              Radius.circular(AppTheme.radius),
                                                                        )),
                                                                child: Icon(
                                                                    Icons.add)),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    AppTheme.horizontalSpacing(
                                                        mul: 0.5),
                                                    IconButton(
                                                      onPressed: () {
                                                        provider.removeCartItems(
                                                            productId:
                                                                cartList[index]
                                                                    .productid);
                                                      },
                                                      // text: 'Delete',
                                                      icon: const Icon(
                                                          Icons.delete_outline),
                                                      color: Colors.red,
                                                      // isBigSize: false,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),

                    // Container(
                    //   width: context.screenWidth,
                    //   height: (150.0 * cartList.length),
                    //   child: ListView.builder(
                    //     physics: const NeverScrollableScrollPhysics(),
                    //     itemCount: cartList.length,
                    //     scrollDirection: Axis.vertical,
                    //     itemBuilder: (context, index) {
                    //       return Column(
                    //         children: [
                    //           Container(
                    //             margin: AppTheme.boxPadding / 2,
                    //             padding: AppTheme.boxPadding,
                    //             decoration: BoxDecoration(
                    //               borderRadius: BorderRadius.circular(AppTheme.radius),
                    //               color: Colors.white,
                    //               boxShadow: [
                    //                 BoxShadow(
                    //                   spreadRadius: 0.1,
                    //                   blurRadius: 2,
                    //                   color: context.colorScheme.shadow.withOpacity(0.4),
                    //                 )
                    //               ],
                    //             ),
                    //             child: Column(
                    //               children: [
                    //                 Row(
                    //                   crossAxisAlignment: CrossAxisAlignment.start,
                    //                   children: [
                    //                     CachedNetworkImage(
                    //                       height: 100,
                    //                       width: 100,
                    //                       imageUrl: cartList[index].imagePath,
                    //                       errorWidget: (context, url, error) =>
                    //                       const Icon(Icons.error),
                    //                     ),
                    //                     AppTheme.horizontalSpacing(),
                    //                     Expanded(
                    //                       flex: 8,
                    //                       child: Column(
                    //                         crossAxisAlignment: CrossAxisAlignment.start,
                    //                         children: [
                    //                           Row(
                    //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                             crossAxisAlignment: CrossAxisAlignment.start,
                    //                             children: [
                    //                               Flexible(
                    //                                 child: Text(
                    //                                   cartList[index].productName,
                    //                                   overflow: TextOverflow.ellipsis,
                    //                                   maxLines: 1,
                    //                                   style: context.textTheme.titleSmall?.copyWith(
                    //                                     color: context.colorScheme.primary,
                    //                                     fontWeight: FontWeight.bold,
                    //                                   ),
                    //                                 ),
                    //                               ),
                    //                             ],
                    //                           ),
                    //
                    //                           AppTheme.verticalSpacing(),
                    //
                    //                           // ✅ DP & BV Row
                    //                           Row(
                    //                             children: [
                    //                               Text(
                    //                                 '\u{20B9} ${cartList[index].dp} ',
                    //                                 style: context.textTheme.titleMedium?.copyWith(
                    //                                   fontWeight: FontWeight.bold,
                    //                                   color: context.colorScheme.primary,
                    //                                 ),
                    //                               ),
                    //                               AppTheme.horizontalSpacing(),
                    //                               Text(
                    //                                 '\u{20B9} ${cartList[index].bv} ',
                    //                                 style: context.textTheme.titleMedium?.copyWith(
                    //                                   fontWeight: FontWeight.bold,
                    //                                   color: context.colorScheme.primary,
                    //                                 ),
                    //                               ),
                    //                             ],
                    //                           ),
                    //
                    //                           AppTheme.verticalSpacing(),
                    //
                    //                           // ✅ PV को DP & BV के नीचे दिखाया
                    //                           Text(
                    //                             'PV: \u{20B9} ${cartList[index].pv} ',
                    //                             style: context.textTheme.titleMedium?.copyWith(
                    //                               fontWeight: FontWeight.bold,
                    //                               color: context.colorScheme.primary,
                    //                             ),
                    //                           ),
                    //
                    //                           AppTheme.verticalSpacing(),
                    //
                    //                           // ✅ Quantity Selector & Delete Button Row
                    //                           Row(
                    //                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                             children: [
                    //                               Container(
                    //                                 alignment: Alignment.center,
                    //                                 height: 30,
                    //                                 decoration: BoxDecoration(
                    //                                   border: Border.all(
                    //                                     color: Colors.grey.shade200,
                    //                                   ),
                    //                                   borderRadius: BorderRadius.circular(AppTheme.radius),
                    //                                 ),
                    //                                 child: Row(
                    //                                   mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //                                   crossAxisAlignment: CrossAxisAlignment.center,
                    //                                   children: [
                    //                                     GestureDetector(
                    //                                       onTap: cartList[index].qty <= 1.0
                    //                                           ? null
                    //                                           : () {
                    //                                         double val = cartList[index].qty;
                    //                                         val--;
                    //                                         cartList[index].qty = val;
                    //                                         provider.updateCartItemQty(
                    //                                           currentProduct: cartList[index],
                    //                                           qty: val,
                    //                                         );
                    //                                         setState(() {});
                    //                                       },
                    //                                       child: Container(
                    //                                         height: 30,
                    //                                         width: 30,
                    //                                         decoration: BoxDecoration(
                    //                                           color: Colors.grey.shade200,
                    //                                           borderRadius: const BorderRadius.only(
                    //                                             topLeft: Radius.circular(AppTheme.radius),
                    //                                             bottomLeft: Radius.circular(AppTheme.radius),
                    //                                           ),
                    //                                         ),
                    //                                         child: const Icon(Icons.remove),
                    //                                       ),
                    //                                     ),
                    //                                     AppTheme.horizontalSpacing(mul: 0.5),
                    //                                     Text(
                    //                                       '${cartList[index].qty}',
                    //                                       style: context.textTheme.labelMedium,
                    //                                     ),
                    //                                     AppTheme.horizontalSpacing(mul: 0.5),
                    //                                     GestureDetector(
                    //                                       onTap: () async {
                    //                                         double val = cartList[index].qty;
                    //                                         val++;
                    //                                         cartList[index].qty = val;
                    //                                         provider.updateCartItemQty(
                    //                                           currentProduct: cartList[index],
                    //                                           qty: val,
                    //                                         );
                    //                                         setState(() {});
                    //                                       },
                    //                                       child: Container(
                    //                                         height: 30,
                    //                                         width: 30,
                    //                                         decoration: BoxDecoration(
                    //                                           color: Colors.grey.shade200,
                    //                                           borderRadius: const BorderRadius.only(
                    //                                             topRight: Radius.circular(AppTheme.radius),
                    //                                             bottomRight: Radius.circular(AppTheme.radius),
                    //                                           ),
                    //                                         ),
                    //                                         child: const Icon(Icons.add),
                    //                                       ),
                    //                                     ),
                    //                                   ],
                    //                                 ),
                    //                               ),
                    //                               AppTheme.horizontalSpacing(mul: 0.5),
                    //                               IconButton(
                    //                                 onPressed: () {
                    //                                   provider.removeCartItems(
                    //                                       productId: cartList[index].productid);
                    //                                 },
                    //                                 icon: const Icon(Icons.delete_outline),
                    //                                 color: Colors.red,
                    //                               ),
                    //                             ],
                    //                           ),
                    //                         ],
                    //                       ),
                    //                     ),
                    //                   ],
                    //                 ),
                    //               ],
                    //             ),
                    //           ),
                    //         ],
                    //       );
                    //     },
                    //   ),
                    // ),
                    AppTheme.verticalSpacing(),
                    if (provider.homeDataModel!.bestSellerList.isNotEmpty)
                      ProductCardScreen(
                        isShowDetail: false,
                        productList:
                            provider.homeDataModel?.bestSellerList ?? [],
                        title: 'Best Seller',
                      ),
                    // TotalSection(),
                    const SizedBox(
                      height: 250,
                    )
                  ],
                ),
              ),
            )
          : NoDataScreen(
              image: 'assets/noCart.png',
              subtitle:
                  'Ohh... your cart is empty but it doesn\'t have to be...',
              title: 'Empty Cart',
              buttonText: 'Browse',
              onPressed: () {
                context.pushNamed(AppPages.CustomBottomNavBar);
              },
            ),
      bottomSheet: cartList.isNotEmpty
          ? BottomSheet(
              onClosing: () {},
              builder: (context) {
                return Container(
                    decoration: BoxDecoration(
                        color: context.colorScheme.secondary.withOpacity(0.05),
                        boxShadow: []),
                    padding: AppTheme.boxPadding * 1.5,
                    height: 240,
                    child: Column(
                      children: [
                        const TotalSection(),
                        AppTheme.verticalSpacing(mul: 2),
                        CheckoutButton(),
                      ],
                    ));
              },
            )
          : const SizedBox(),
    );
  }
}

class AddressSection extends StatelessWidget {
  const AddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var address = provider.addressModel;
    return Container(
      decoration: BoxDecoration(color: Colors.white, boxShadow: [
        BoxShadow(
          spreadRadius: 0.1,
          blurRadius: 2,
          color: context.colorScheme.shadow.withOpacity(0.4),
        ),
      ]),
      padding: AppTheme.boxPadding,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Image.asset(
          Assets.address,
          height: 60,
        ),
        trailing: CustomOutlinedBtn(
          onPressed: () {
            context.pushNamed(AppPages.AddressScreen);
          },
          text: 'Change',
          isBigSize: false,
        ),
        title: Text(
          address.first.name,
          style: context.textTheme.titleMedium,
        ),
        subtitle: Text(
          address.first.address,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.labelMedium
              ?.copyWith(fontWeight: FontWeight.w500, color: Colors.grey),
        ),
      ),
    );
  }
}

class TotalSection extends StatelessWidget {
  const TotalSection({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var loginProvider = Provider.of<LoginProvider>(context); // ✅ UserType Check

    bool isDistributor =
        loginProvider.userType == UserType.distributor; // ✅ Distributor Check

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Payment Summary',
          textAlign: TextAlign.start,
          style: context.textTheme.titleMedium,
        ),
        AppTheme.verticalSpacing(),

        // ✅ Subtotal - Distributor के लिए DP और Customer के लिए MRP
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Subtotal',
              style: context.textTheme.labelLarge?.copyWith(color: Colors.grey),
            ),
            Text(
              '\u{20B9} ${isDistributor ? provider.cartTotalDPAmount : provider.cartTotalProductAmount}',
              style: context.textTheme.labelLarge?.copyWith(color: Colors.grey),
            ),
          ],
        ),

        AppTheme.verticalSpacing(mul: 0.5),

        // ✅ Shipping Charges
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Shipping charges',
              style: context.textTheme.labelLarge?.copyWith(color: Colors.grey),
            ),
            Text(
              '\u{20B9} ${provider.cartTotalShipCharge}',
              style: context.textTheme.labelLarge?.copyWith(color: Colors.grey),
            ),
          ],
        ),

        AppTheme.verticalSpacing(),
        Divider(
          color: Colors.grey.shade300,
        ),
        AppTheme.verticalSpacing(),

        // ✅ Total - Distributor के लिए DP और Customer के लिए MRP
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Total',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              '\u{20B9} ${isDistributor ? provider.cartTotalDPAmount + provider.cartTotalShipCharge : provider.cartTotalAmount}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }
}

class CheckoutButton extends StatelessWidget {
  CheckoutButton({super.key});

  final PaymentService paymentService = PaymentService();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: CustomElevatedBtn(
        onPressed: () async {
          context.pushNamed(AppPages.paymentScreens);
        },
        isBigSize: true,
        text: 'Checkout',
      ),
    );
  }
}
