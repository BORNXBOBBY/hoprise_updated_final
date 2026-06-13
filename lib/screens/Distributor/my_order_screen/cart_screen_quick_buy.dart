import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/screens/SHOPPING/home_screen.dart';
import 'package:hoprise/screens/noData_screen.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../constants/assets.dart';
import '../../../constants/constant_variables.dart';
import '../../../model/cart_model.dart';
import '../../../providers/loginProvider.dart';
import '../../../services/app_services.dart';
import '../../SHOPPING/cart_screen.dart';

class CartScreenQuickBuy extends StatefulWidget {
  const CartScreenQuickBuy({super.key});

  @override
  State<CartScreenQuickBuy> createState() => _CartScreenQuickBuyState();
}

class _CartScreenQuickBuyState extends State<CartScreenQuickBuy> {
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
                    if (address.isNotEmpty) AddressSectionQuickBuy(),
                    AppTheme.verticalSpacing(mul: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${cartList.length} Item(s)',
                          style: context.textTheme.titleMedium,
                        ),
                        TextButton.icon(
                          onPressed: () async {
                            final confirm = await showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text("Clear All Cart"),
                                content: const Text(
                                    "Are you sure you want to clear your cart?"),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(context).pop(false),
                                    child: const Text("Cancel"),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(context).pop(true),
                                    child: const Text("Clear"),
                                  ),
                                ],
                              ),
                            );
                            if (confirm == true) {
                              await provider
                                  .removeCartItemsQuickBuyPackageItem();
                            }
                          },
                          icon: const Icon(Icons.delete_outline,
                              color: Colors.red, size: 18),
                          label: const Text(
                            'Clear All Cart',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),

                    AppTheme.verticalSpacing(),
                    Container(
                      width: context.screenWidth,
                      height: (180.0 * cartList.length),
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
                                                        return Text(
                                                          'DP: \u{20B9} ${cartList[index].dp} ',
                                                          style: context
                                                              .textTheme
                                                              .titleMedium
                                                              ?.copyWith(
                                                            fontWeight:
                                                                FontWeight.bold,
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
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Consumer<LoginProvider>(
                                                      builder: (context,
                                                          loginProvider,
                                                          child) {
                                                        return Text(
                                                          'PV: \u{20B9} ${cartList[index].pv} ',
                                                          style: context
                                                              .textTheme
                                                              .titleMedium
                                                              ?.copyWith(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: context
                                                                .colorScheme
                                                                .primary,
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                    // AppTheme
                                                    //     .horizontalSpacing(),
                                                    // Consumer<LoginProvider>(
                                                    //   builder: (context,
                                                    //       loginProvider,
                                                    //       child) {
                                                    //     return Text(
                                                    //       'RBV: \u{20B9} ${cartList[index].bv} ',
                                                    //       style: context
                                                    //           .textTheme
                                                    //           .titleMedium
                                                    //           ?.copyWith(
                                                    //         fontWeight:
                                                    //             FontWeight.bold,
                                                    //         color: context
                                                    //             .colorScheme
                                                    //             .primary,
                                                    //       ),
                                                    //     );
                                                    //   },
                                                    // ),
                                                  ],
                                                ),
                                                AppTheme.verticalSpacing(),


                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Container(
                                                    alignment: Alignment.center,
                                                    height: 30,
                                                    decoration: BoxDecoration(
                                                      border: Border.all(color: Colors.grey.shade200),
                                                      borderRadius: BorderRadius.circular(AppTheme.radius),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        // Decrease Button
                                                        GestureDetector(
                                                          onTap: () {
                                                            final item = cartList[index];

                                                            if (item.ispackageItem == "Y") {
                                                              _showPackageAlert(context);

                                                              return;
                                                            }

                                                            if (item.qty <= 1.0) return;

                                                            double val = item.qty - 1;
                                                            item.qty = val;

                                                            provider.updateCartItemQty(
                                                              currentProduct: item,
                                                              qty: val,
                                                            );

                                                            setState(() {});
                                                          },
                                                          child: Container(
                                                            height: 30,
                                                            width: 30,
                                                            decoration: BoxDecoration(
                                                              color: Colors.grey.shade200,
                                                              borderRadius: const BorderRadius.only(
                                                                topLeft: Radius.circular(AppTheme.radius),
                                                                bottomLeft: Radius.circular(AppTheme.radius),
                                                              ),
                                                            ),
                                                            child: const Icon(Icons.remove),
                                                          ),
                                                        ),

                                                        AppTheme.horizontalSpacing(mul: 0.5),

                                                        // Quantity Text
                                                        Text(
                                                          '${cartList[index].qty}',
                                                          style: context.textTheme.labelMedium,
                                                        ),

                                                        AppTheme.horizontalSpacing(mul: 0.5),

                                                        // Increase Button
                                                        GestureDetector(
                                                          onTap: () {
                                                            final item = cartList[index];

                                                            if (item.ispackageItem == "Y") {
                                                              _showPackageAlert(context);
                                                              return;
                                                            }

                                                            double val = item.qty + 1;
                                                            item.qty = val;

                                                            provider.updateCartItemQty(
                                                              currentProduct: item,
                                                              qty: val,
                                                            );

                                                            setState(() {});
                                                          },
                                                          child: Container(
                                                            height: 30,
                                                            width: 30,
                                                            decoration: BoxDecoration(
                                                              color: Colors.grey.shade200,
                                                              borderRadius: const BorderRadius.only(
                                                                topRight: Radius.circular(AppTheme.radius),
                                                                bottomRight: Radius.circular(AppTheme.radius),
                                                              ),
                                                            ),
                                                            child: const Icon(Icons.add),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                  AppTheme.horizontalSpacing(mul: 0.5),

                                                  // Delete Button
                                                  IconButton(
                                                    onPressed: () {
                                                      // Assuming 'item' is correctly defined and accessible in this scope,
                                                      // and represents the current cart item (e.g., cartList[index])
                                                      final item = cartList[index]; // Make sure 'item' refers to the correct object

                                                      if (item.ispackageItem == "Y") {
                                                        // Only call the specific alert for deleting package items.
                                                        // _showPackageAlert is for quantity changes, not deletion.
                                                        _showCannotDeletePackageAlert(context);
                                                        return; // Stop further execution for package items
                                                      }

                                                      // If it's not a package item, proceed with regular deletion.
                                                      provider.removeCartItems(
                                                        productId: item.productid, // Use item.productid for consistency
                                                      );
                                                    },
                                                    icon: const Icon(Icons.delete_outline),
                                                    color: Colors.red,
                                                  )                                                ],
                                              ),

                                              /// Alert dialog method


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
                    AppTheme.verticalSpacing(),
                    if (provider.homeDataModel!.bestSellerList.isNotEmpty)
                      ProductCardScreenQuickBuy(
                        isShowDetail: false,
                        productList:
                            provider.homeDataModel?.bestSellerList ?? [],
                        title: 'Best Seller',
                      ),
                    // TotalSection(),
                    const SizedBox(
                      height: 300,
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
                    height: 270,
                    child: Column(
                      children: [
                        const TotalSectionQuickBuy(),
                        AppTheme.verticalSpacing(mul: 2),
                        CheckoutButtonQuickBuy(),
                      ],
                    ));
              },
            )
          : const SizedBox(),
    );
  }
  void _showPackageAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Not Allowed'),
        content: const Text('Package item qty cannot be increased or decreased.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
  void _showCannotDeletePackageAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Cannot Delete Package Item'),
        content: const Text(
            'This is a package item and cannot be deleted individually. Please use the "Clear All Cart" button to remove all items.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}



class AddressSectionQuickBuy extends StatelessWidget {
  const AddressSectionQuickBuy({super.key});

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

class TotalSectionQuickBuy extends StatefulWidget {
  const TotalSectionQuickBuy({super.key});

  @override
  State<TotalSectionQuickBuy> createState() => _TotalSectionQuickBuyState();
}

class _TotalSectionQuickBuyState extends State<TotalSectionQuickBuy> {
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      _initializeCartTotal();
      _isInitialized = true;
    }
  }

  Future<void> _initializeCartTotal() async {
    final provider = Provider.of<ShoppingProvider>(context, listen: false);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int saleType =
        int.tryParse(prefs.getString('selectedSaleType') ?? '0') ?? 0;

    await provider.calculateCartTotalAmount();

    // 🟢 Force UI to rebuild after data is loaded
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ShoppingProvider>(context);
    final loginProvider = Provider.of<LoginProvider>(context);

    bool isDistributor = loginProvider.userType == UserType.distributor;

    double cartTotalFBV = provider.cartTotalFBV;
    double cartTotalRBV = provider.cartTotalRBV;
    double cartTotalDPAmount = provider.cartTotalDPAmount;
    double cartTotalProductAmount = provider.cartTotalProductAmount;
    double cartTotalShipCharge = provider.cartTotalShipCharge;
    double cartTotalAmount = provider.cartTotalAmount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Payment Summary', style: context.textTheme.titleMedium),
        AppTheme.verticalSpacing(),
        _buildRow(
            'Subtotal', isDistributor ? cartTotalDPAmount : cartTotalDPAmount),
        AppTheme.verticalSpacing(),
        _buildRow('Total PV', cartTotalFBV),
        // AppTheme.verticalSpacing(),
        // _buildRow('Total RBV', cartTotalRBV),
        AppTheme.verticalSpacing(mul: 0.5),
        _buildRow('Shipping charges', cartTotalShipCharge),
        AppTheme.verticalSpacing(),
        Divider(color: Colors.grey.shade300),
        AppTheme.verticalSpacing(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(
              '\u{20B9} ${isDistributor ? (cartTotalDPAmount + cartTotalShipCharge).toStringAsFixed(2) : cartTotalAmount.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRow(String label, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: context.textTheme.labelLarge?.copyWith(color: Colors.grey)),
        Text('\u{20B9} ${value.toStringAsFixed(2)}',
            style: context.textTheme.labelLarge?.copyWith(color: Colors.grey)),
      ],
    );
  }
}

class CheckoutButtonQuickBuy extends StatelessWidget {
  CheckoutButtonQuickBuy({super.key});

  final PaymentService paymentService = PaymentService();

  @override
  Widget build(BuildContext context) {
    final shoppingProvider =
        Provider.of<ShoppingProvider>(context, listen: false);

    return SizedBox(
      width: double.infinity,
      child: CustomElevatedBtn(
        onPressed: () async {
          bool showCartDialog = shoppingProvider.cartModel.any(
            (item) => item.qty > 0 && item.ordertype != "SINGLE",
          );

          // if (showCartDialog) {
          //   Future.delayed(Duration.zero, () {
          //     showDialog(
          //       context: context,
          //       builder: (context) => AlertDialog(
          //         title: Text("Cart Not Empty"),
          //         content: Text(
          //             "⚠ Please remove cart items first from the Group Order screen."),
          //         actions: [
          //           TextButton(
          //             onPressed: () => Navigator.pop(context),
          //             child: Text("OK"),
          //           ),
          //         ],
          //       ),
          //     );
          //   });
          //   return;
          // }

          context.pushNamed(AppPages.productOfferSectionQuickBuy);
        },
        isBigSize: true,
        text: 'Checkout',
      ),
    );
  }
}
