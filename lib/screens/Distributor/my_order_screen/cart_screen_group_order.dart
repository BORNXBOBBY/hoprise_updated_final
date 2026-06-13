import 'dart:collection';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../constants/api_urls.dart';
import '../../../constants/assets.dart';
import '../../../constants/constant_variables.dart';
import '../../../model/cart_model.dart';
import '../../../model/user_model.dart';
import '../../../providers/loginProvider.dart';
import '../../../providers/shopping_provider.dart';
import '../../../routing/app_pages.dart';
import '../../../services/app_services.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../SHOPPING/home_screen.dart';
import '../../noData_screen.dart';
import 'cart_screen_group_order.dart';

class CartScreenGroupOrder extends StatefulWidget {
  const CartScreenGroupOrder({super.key});

  @override
  State<CartScreenGroupOrder> createState() => _CartScreenGroupOrderState();
}


// class _CartScreenGroupOrderState extends State<CartScreenGroupOrder> {
//   final _apiClient = APIService.ApiClient();
//   Map<String, DistributorUserProfile> distnoProfileMap = {};
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       final provider = context.read<ShoppingProvider>();
//       await provider.getCartItems();
//       await provider.getAllAddress();
//
//       final cartList = provider.cartModel;
//
//       final uniqueKeys = cartList
//           .map((item) =>
//       item.teamid == 0 ? item.distno.toString() : item.teamid.toString())
//           .toSet()
//           .toList();
//
//       final Map<String, DistributorUserProfile> tempProfileMap = {};
//
//       for (String key in uniqueKeys) {
//         final profile = await getDisUserProfile(key);
//         if (profile != null) {
//           tempProfileMap[key] = profile;
//         }
//       }
//
//       setState(() {
//         distnoProfileMap = tempProfileMap;
//       });
//     });
//   }
//
//   Future<DistributorUserProfile?> getDisUserProfile(String distno) async {
//     try {
//       final response = await _apiClient.getRequestAPI(
//         path: ApiUrls.getDisProfile,
//         params: {"distno": distno},
//       );
//       if (response.statusCode == 200 && response.data != null) {
//         return DistributorUserProfile.fromJson(response.data);
//       }
//     } catch (e) {
//       debugPrint("Failed to fetch profile for distno $distno: $e");
//     }
//     return null;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<ShoppingProvider>(context);
//     var cartList = provider.cartModel;
//     var address = provider.addressModel;
//
//     final Map<String, List<CartModel>> groupedCartItems = {};
//     // for (var item in cartList) {
//     //   final key = item.teamid == 0 ? item.distno.toString() : item.teamid.toString();
//     //   groupedCartItems.putIfAbsent(key, () => []).add(item);
//     // }
//     for (var item in cartList) {
//       final teamId = item.teamid.toString();
//       final copiedItem = item.copy(); // 🔐 avoid shared references
//       groupedCartItems.putIfAbsent(teamId, () => []).add(copiedItem);
//     }
//     return Scaffold(
//       appBar: AppBar(title: const Text('Shopping Cart')),
//       body: cartList.isNotEmpty
//           ? SingleChildScrollView(
//         child: Container(
//           margin: AppTheme.boxPadding,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               if (address.isNotEmpty) AddressSectionGroupOrder(),
//               AppTheme.verticalSpacing(mul: 2),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     '${cartList.length} Item(s)',
//                     style: context.textTheme.titleMedium,
//                   ),
//                   TextButton.icon(
//                     onPressed: () async {
//                       final confirm = await showDialog(
//                         context: context,
//                         builder: (context) => AlertDialog(
//                           title: const Text("Clear All Cart"),
//                           content: const Text("Are you sure you want to clear your cart?"),
//                           actions: [
//                             TextButton(
//                               onPressed: () => Navigator.of(context).pop(false),
//                               child: const Text("Cancel"),
//                             ),
//                             TextButton(
//                               onPressed: () => Navigator.of(context).pop(true),
//                               child: const Text("Clear"),
//                             ),
//                           ],
//                         ),
//                       );
//                       if (confirm == true) {
//                         await provider.removeCartItemsGroupOrderPackageItem();
//                       }
//                     },
//                     icon: const Icon(Icons.delete_outline, color: Colors.red, size: 18),
//                     label: const Text('Clear All Cart', style: TextStyle(color: Colors.red)),
//                   ),
//                 ],
//               ),
//               AppTheme.verticalSpacing(),
//
//               ...groupedCartItems.entries.map((entry) {
//                 final key = entry.key;
//                 final teamCartItems = entry.value;
//
//                 final profile = distnoProfileMap[key];
//                 final teamLabel = profile != null
//                     ? '${profile.distname} | (${profile.username})'
//                     : 'Unknown Team ($key)';
//
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       teamLabel,
//                       style: context.textTheme.bodyMedium?.copyWith(
//                         fontWeight: FontWeight.w600,
//                         color: Colors.blueAccent,
//                       ),
//                     ),
//                     AppTheme.verticalSpacing(),
//
//                     ...teamCartItems.map((item) {
//                       return Container(
//                         margin: AppTheme.boxPadding / 2,
//                         padding: AppTheme.boxPadding,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(AppTheme.radius),
//                           color: Colors.white,
//                           boxShadow: [
//                             BoxShadow(
//                               spreadRadius: 0.1,
//                               blurRadius: 2,
//                               color: context.colorScheme.shadow.withOpacity(0.4),
//                             )
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 CachedNetworkImage(
//                                   height: 100,
//                                   width: 100,
//                                   imageUrl: item.imagePath,
//                                   errorWidget: (context, url, error) =>
//                                   const Icon(Icons.error),
//                                 ),
//                                 AppTheme.horizontalSpacing(),
//                                 Expanded(
//                                   flex: 8,
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         item.productName,
//                                         overflow: TextOverflow.ellipsis,
//                                         maxLines: 1,
//                                         style: context.textTheme.titleSmall?.copyWith(
//                                           color: context.colorScheme.primary,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       AppTheme.verticalSpacing(),
//                                       Text('DP: ₹${item.dp}',
//                                           style: context.textTheme.titleMedium),
//                                       AppTheme.verticalSpacing(),
//                                       Text('FBV: ₹${item.pv}   RBV: ₹${item.bv}',
//                                           style: context.textTheme.titleMedium),
//                                       AppTheme.verticalSpacing(),
//                                       Row(
//                                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           Container(
//                                             alignment: Alignment.center,
//                                             height: 30,
//                                             decoration: BoxDecoration(
//                                               border: Border.all(color: Colors.grey.shade200),
//                                               borderRadius:
//                                               BorderRadius.circular(AppTheme.radius),
//                                             ),
//                                             child: Row(
//                                               children: [
//                                                 GestureDetector(
//                                                   // onTap: () {
//                                                   //   if (item.ispackageItem == "Y") {
//                                                   //     _showPackageAlert(context);
//                                                   //     return;
//                                                   //   }
//                                                   //   if (item.qty <= 1.0) return;
//                                                   //   item.qty -= 1;
//                                                   //   provider.updateCartItemQtyGroupOrder(
//                                                   //     currentProduct: item,
//                                                   //     qty: item.qty,
//                                                   //   );
//                                                   //   setState(() {});
//                                                   // },
//                                                   onTap: () {
//                                                     if (item.ispackageItem == "Y") {
//                                                       _showPackageAlert(context);
//                                                       return;
//                                                     }
//                                                     if (item.qty <= 1.0) return;
//                                                     provider.updateCartItemQtyGroupOrder(
//                                                       currentProduct: item,
//                                                       qty: item.qty - 1,
//                                                     );
//                                                   },
//                                                   child: Container(
//                                                     height: 30,
//                                                     width: 30,
//                                                     decoration: BoxDecoration(
//                                                       color: Colors.grey.shade200,
//                                                       borderRadius: const BorderRadius.only(
//                                                         topLeft:
//                                                         Radius.circular(AppTheme.radius),
//                                                         bottomLeft:
//                                                         Radius.circular(AppTheme.radius),
//                                                       ),
//                                                     ),
//                                                     child: const Icon(Icons.remove),
//                                                   ),
//                                                 ),
//                                                 AppTheme.horizontalSpacing(mul: 0.5),
//                                                 Text('${item.qty}',
//                                                     style: context.textTheme.labelMedium),
//                                                 AppTheme.horizontalSpacing(mul: 0.5),
//                                                 GestureDetector(
//                                                   // onTap: () {
//                                                   //   if (item.ispackageItem == "Y") {
//                                                   //     _showPackageAlert(context);
//                                                   //     return;
//                                                   //   }
//                                                   //   item.qty += 1;
//                                                   //   provider.updateCartItemQtyGroupOrder(
//                                                   //     currentProduct: item,
//                                                   //     qty: item.qty,
//                                                   //   );
//                                                   //   setState(() {});
//                                                   // },
//                                                   onTap: () {
//                                                     if (item.ispackageItem == "Y") {
//                                                       _showPackageAlert(context);
//                                                       return;
//                                                     }
//                                                     provider.updateCartItemQtyGroupOrder(
//                                                       currentProduct: item,
//                                                       qty: item.qty + 1,
//                                                     );
//                                                   },
//                                                   child: Container(
//                                                     height: 30,
//                                                     width: 30,
//                                                     decoration: BoxDecoration(
//                                                       color: Colors.grey.shade200,
//                                                       borderRadius: const BorderRadius.only(
//                                                         topRight:
//                                                         Radius.circular(AppTheme.radius),
//                                                         bottomRight:
//                                                         Radius.circular(AppTheme.radius),
//                                                       ),
//                                                     ),
//                                                     child: const Icon(Icons.add),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                           IconButton(
//                                             onPressed: () {
//                                               provider.removeCartItemsGroupOrder(
//                                                 productId: item.productid,
//                                                 teamid: (double.parse(item.teamid.toString()))
//                                                     .toInt(),
//                                               );
//                                             },
//                                             icon: const Icon(Icons.delete_outline),
//                                             color: Colors.red,
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       );
//                     }).toList(),
//
//                     AppTheme.verticalSpacing(mul: 2),
//                     Divider(thickness: 0, color: Colors.grey[300]),
//                   ],
//                 );
//               }).toList(),
//
//               AppTheme.verticalSpacing(),
//               if (provider.homeDataModel!.bestSellerList.isNotEmpty)
//                 ProductCardScreenQuickBuy(
//                   isShowDetail: false,
//                   productList: provider.homeDataModel?.bestSellerList ?? [],
//                   title: 'Best Seller',
//                 ),
//               const SizedBox(height: 300),
//             ],
//           ),
//         ),
//       )
//           : NoDataScreen(
//         image: 'assets/noCart.png',
//         subtitle:
//         'Ohh... your cart is empty but it doesn\'t have to be...',
//         title: 'Empty Cart',
//         buttonText: 'Browse',
//         onPressed: () {
//           context.pushNamed(AppPages.CustomBottomNavBar);
//         },
//       ),
//       bottomSheet: cartList.isNotEmpty
//           ? BottomSheet(
//         onClosing: () {},
//         builder: (context) {
//           return Container(
//             decoration: BoxDecoration(
//               color: context.colorScheme.secondary.withOpacity(0.05),
//             ),
//             padding: AppTheme.boxPadding * 1.5,
//             height: 300,
//             child: Column(
//               children: [
//                 const TotalSectionGroupOrder(),
//                 AppTheme.verticalSpacing(mul: 2),
//                 CheckoutButtonGroupOrder(),
//               ],
//             ),
//           );
//         },
//       )
//           : const SizedBox(),
//     );
//   }
//
//   void _showPackageAlert(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text('Not Allowed'),
//         content: const Text('Package item qty cannot be increased or decreased.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
// }
class _CartScreenGroupOrderState extends State<CartScreenGroupOrder> {
  final _apiClient = APIService.ApiClient();
  Map<String, DistributorUserProfile> distnoProfileMap = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = context.read<ShoppingProvider>();
      await provider.getCartItems();
      await provider.getAllAddress();

      final cartList = provider.cartModel;

      // --- MODIFIED: Determine unique keys based on the new grouping logic ---
      final Set<String> uniqueKeys = {};
      for (var item in cartList) {
        if (item.teamid == 0) {
          uniqueKeys.add(item.distno.toString()); // Group by distno if teamid is 0
        } else {
          uniqueKeys.add(item.teamid.toString()); // Group by teamid otherwise
        }
      }
      final List<String> uniqueKeysList = uniqueKeys.toList(); // Convert to list to iterate

      final Map<String, DistributorUserProfile> tempProfileMap = {};

      for (String key in uniqueKeysList) { // Iterate over the new uniqueKeysList
        final profile = await getDisUserProfile(key);
        if (profile != null) {
          tempProfileMap[key] = profile;
        }
      }

      setState(() {
        distnoProfileMap = tempProfileMap;
      });
    });
  }

  Future<DistributorUserProfile?> getDisUserProfile(String distno) async {
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getDisProfile,
        params: {"distno": distno},
      );
      if (response.statusCode == 200 && response.data != null) {
        return DistributorUserProfile.fromJson(response.data);
      }
    } catch (e) {
      debugPrint("Failed to fetch profile for distno $distno: $e");
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var cartList = provider.cartModel;
    var address = provider.addressModel;

    // --- MODIFIED: Group items based on the new logic ---
    // Use LinkedHashMap to maintain the order of insertion if desired
    final Map<String, List<CartModel>> groupedCartItems = LinkedHashMap();
    for (var item in cartList) {
      final String key;
      if (item.teamid == 0) {
        key = item.distno.toString(); // Group by distno if teamid is 0
      } else {
        key = item.teamid.toString(); // Group by teamid otherwise
      }
      final copiedItem = item.copy(); // 🔐 always avoid shared references
      groupedCartItems.putIfAbsent(key, () => []).add(copiedItem);
    }
    // --- END MODIFICATION ---

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: cartList.isNotEmpty
          ? SingleChildScrollView(
        child: Container(
          margin: AppTheme.boxPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (address.isNotEmpty) AddressSectionGroupOrder(),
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
                          content: const Text("Are you sure you want to clear your cart?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(false),
                              child: const Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(true),
                              child: const Text("Clear"),
                            ),
                          ],
                        ),
                      );
                      if (confirm == true) {
                        await provider.removeCartItemsGroupOrderPackageItem();
                      }
                    },
                    icon: const Icon(Icons.delete_outline, color: Colors.red, size: 18),
                    label: const Text('Clear All Cart', style: TextStyle(color: Colors.red)),
                  ),
                ],
              ),
              AppTheme.verticalSpacing(),

              // Iterate through the grouped items
              ...groupedCartItems.entries.map((entry) {
                final key = entry.key; // This key is either distno or teamid
                final teamCartItems = entry.value;

                final profile = distnoProfileMap[key];
                // --- MODIFIED: teamLabel display ---
                final teamLabel = profile != null
                    ? '${profile.distname} | (${profile.username})'
                    : 'Loading Info for $key...'; // Show a loading message
                // --- END MODIFICATION ---

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      teamLabel,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.blueAccent,
                      ),
                    ),
                    AppTheme.verticalSpacing(),

                    ...teamCartItems.map((item) {
                      return Container(
                        margin: AppTheme.boxPadding / 2,
                        padding: AppTheme.boxPadding,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppTheme.radius),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              spreadRadius: 0.1,
                              blurRadius: 2,
                              color: context.colorScheme.shadow.withOpacity(0.4),
                            )
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CachedNetworkImage(
                                  height: 100,
                                  width: 100,
                                  imageUrl: item.imagePath,
                                  errorWidget: (context, url, error) =>
                                  const Icon(Icons.error),
                                ),
                                AppTheme.horizontalSpacing(),
                                Expanded(
                                  flex: 8,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.productName,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        style: context.textTheme.titleSmall?.copyWith(
                                          color: context.colorScheme.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      AppTheme.verticalSpacing(),
                                      Text('DP: ₹${item.dp}',
                                          style: context.textTheme.titleMedium),
                                      AppTheme.verticalSpacing(),
                                      Text('FBV: ₹${item.pv}   RBV: ₹${item.bv}',
                                          style: context.textTheme.titleMedium),
                                      AppTheme.verticalSpacing(),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            alignment: Alignment.center,
                                            height: 30,
                                            decoration: BoxDecoration(
                                              border: Border.all(color: Colors.grey.shade200),
                                              borderRadius:
                                              BorderRadius.circular(AppTheme.radius),
                                            ),
                                            child: Row(
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    if (item.ispackageItem == "Y") {
                                                      _showPackageAlert(context);
                                                      return;
                                                    }
                                                    if (item.qty <= 1.0) return;
                                                    provider.updateCartItemQtyGroupOrder(
                                                      currentProduct: item,
                                                      qty: item.qty - 1,
                                                    );
                                                  },
                                                  child: Container(
                                                    height: 30,
                                                    width: 30,
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey.shade200,
                                                      borderRadius: const BorderRadius.only(
                                                        topLeft:
                                                        Radius.circular(AppTheme.radius),
                                                        bottomLeft:
                                                        Radius.circular(AppTheme.radius),
                                                      ),
                                                    ),
                                                    child: const Icon(Icons.remove),
                                                  ),
                                                ),
                                                AppTheme.horizontalSpacing(mul: 0.5),
                                                Text('${item.qty}',
                                                    style: context.textTheme.labelMedium),
                                                AppTheme.horizontalSpacing(mul: 0.5),
                                                GestureDetector(
                                                  onTap: () {
                                                    if (item.ispackageItem == "Y") {
                                                      _showPackageAlert(context);
                                                      return;
                                                    }
                                                    provider.updateCartItemQtyGroupOrder(
                                                      currentProduct: item,
                                                      qty: item.qty + 1,
                                                    );
                                                  },
                                                  child: Container(
                                                    height: 30,
                                                    width: 30,
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey.shade200,
                                                      borderRadius: const BorderRadius.only(
                                                        topRight:
                                                        Radius.circular(AppTheme.radius),
                                                        bottomRight:
                                                        Radius.circular(AppTheme.radius),
                                                      ),
                                                    ),
                                                    child: const Icon(Icons.add),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () {
                                              provider.removeCartItemsGroupOrder(
                                                productId: item.productid,
                                                // Ensure teamid is passed correctly as int
                                                teamid: (double.tryParse(item.teamid.toString()) ?? 0).toInt(),
                                              );
                                            },
                                            icon: const Icon(Icons.delete_outline),
                                            color: Colors.red,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),

                    AppTheme.verticalSpacing(mul: 2),
                    Divider(thickness: 0, color: Colors.grey[300]),
                  ],
                );
              }).toList(),

              AppTheme.verticalSpacing(),
              // if (provider.homeDataModel!.bestSellerList.isNotEmpty)
              //   ProductCardScreenGroupOrder(
              //     isShowDetail: false,
              //     productList: provider.homeDataModel?.bestSellerList ?? [],
              //     title: 'Best Seller',
              //   ),
              const SizedBox(height: 300),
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
          // Use context.pushNamed for GoRouter if applicable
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
            ),
            padding: AppTheme.boxPadding * 1.5,
            height: 300,
            child: Column(
              children: [
                const TotalSectionGroupOrder(),
                AppTheme.verticalSpacing(mul: 2),
                CheckoutButtonGroupOrder(),
              ],
            ),
          );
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
}
class AddressSectionGroupOrder extends StatelessWidget {
  const AddressSectionGroupOrder({super.key});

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

class TotalSectionGroupOrder extends StatefulWidget {
  const TotalSectionGroupOrder({super.key});

  @override
  State<TotalSectionGroupOrder> createState() => _TotalSectionGroupOrderState();
}

class _TotalSectionGroupOrderState extends State<TotalSectionGroupOrder> {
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

    await provider.calculateCartTotalAmountGroupOrder;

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

class CheckoutButtonGroupOrder extends StatelessWidget {
  CheckoutButtonGroupOrder({super.key});

  final PaymentService paymentService = PaymentService();

  @override
  Widget build(BuildContext context) {
    final shoppingProvider = Provider.of<ShoppingProvider>(context, listen: false);

    return SizedBox(
      width: double.infinity,
      child: CustomElevatedBtn(
        onPressed: () async {
          bool showCartDialog = shoppingProvider.cartModel.any(
                (item) => item.qty > 0 && item.ordertype != "GRP",
          );

          if (showCartDialog) {
            Future.delayed(Duration.zero, () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text("Cart Not Empty"),
                  content: Text("⚠ Please remove cart items first from the  Quick Buy screen."),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("OK"),
                    ),
                  ],
                ),
              );
            });
            return;
          }

          context.pushNamed(AppPages.productOfferSectionGroupOrder);
        },
        isBigSize: true,
        text: 'Checkout',
      ),
    );
  }

}
