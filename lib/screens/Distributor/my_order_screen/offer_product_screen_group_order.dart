import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../constants/api_urls.dart';
import '../../../constants/app_cache.dart';
import '../../../model/api_response.dart';
import '../../../model/cart_model.dart';
import '../../../model/order_list_model.dart';
import '../../../model/user_model.dart';
import '../../../routing/app_pages.dart';
import '../../../services/app_services.dart';
import '../../../widgets/button.dart';
import '../../../providers/shopping_provider.dart';

class OfferProductScreenGroupOrder extends StatefulWidget {
  @override
  _OfferProductScreenGroupOrderState createState() =>
      _OfferProductScreenGroupOrderState();
}

// Full updated version of OfferProductScreenGroupOrder with distno-wise offer logic
// class _OfferProductScreenGroupOrderState extends State<OfferProductScreenGroupOrder> {
//   List<OfferProductModelQuickBuy> products = [];
//   Set<double> selectedProductIds = {}; // ✅ using productid instead of offerCode
//
//   Map<String, List<OfferProductModelQuickBuy>> distnoProductMap = {}; // group by distno
//   Map<String, Set<double>> selectedProductIdsMap = {}; // distno -> selected productIds
//   Map<String, DistributorUserProfile> distnoProfileMap = {}; // distno -> profile
//
//   double totalOfferAmount = 0.0;
//   bool loading = true;
//   final _apiClient = APIService.ApiClient();
//   final AppCache cache = AppCache();
//
//   @override
//   void initState() {
//     super.initState();
//     totalOfferAmount = 0.0;
//     saveTotalOfferAmountToPrefs();
//     fetchOfferProducts();
//   }
//
//   Future<void> fetchOfferProducts() async {
//     setState(() => loading = true);
//
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     List<String> savedDistnos = prefs.getStringList('savedTeamDistnos') ?? [];
//
//     // ✅ Get userId
//     var userId = await cache.getUserId();
//
//     // ✅ Get saleType from SharedPreferences
//     String selectedSaleType = prefs.getString('saleTypeId') ?? '2';
//     int saleType = (selectedSaleType == 'JOINING') ? 1 : 2;
//
//     // 🚀 Fetch cart items
//     final response = await _apiClient.getRequestAPI(
//       path: ApiUrls.getCartItems,
//       params: {"distno": userId},
//     );
//
//     if (response.statusCode == 200 && response.data != null && response.data.isNotEmpty) {
//       // ✅ Parse cart data
//       List<CartModel> cartModel = List<CartModel>.from(
//           response.data.map((e) => CartModel.fromJson(e)));
//
//       // ✅ Get all unique teamids (for offer fetching)
//       List<double> uniqueTeamIds = cartModel
//           .map((item) => item.teamid) // teamid is double
//           .toSet()
//           .toList();
//
//       Map<String, List<OfferProductModelQuickBuy>> tempMap = {};
//       Map<String, Set<double>> tempSelectedMap = {};
//       Map<String, DistributorUserProfile> tempProfileMap = {};
//
//       for (double teamId in uniqueTeamIds) {
//         int distno = teamId.toInt();
//
//         final offerResponse = await ShoppingProvider().getOrderOfferSectionGroupOrder(distno: distno,);
//
//         if (offerResponse.statusCode == 200) {
//           final products = List<OfferProductModelQuickBuy>.from(
//             offerResponse.data.map((e) => OfferProductModelQuickBuy.fromJson(e)),
//           );
//
//           Set<double> defaultSelected = {}; // ✅ Define defaultSelected here
//           for (var product in products) {
//             if (product.itemSelectionoption == 'N' || product.isFixed == 'Y') {
//               defaultSelected.add(product.productid);
//             }
//           }
//
//           tempMap[distno.toString()] = products;
//           tempSelectedMap[distno.toString()] = defaultSelected;
//         }
//         final profileResponse = await getDisUserProfile(distno.toString());
//
//         if (profileResponse.statusCode == 200) {
//           final profile = DistributorUserProfile.fromJson(profileResponse.data);
//           tempProfileMap[distno.toString()] = profile;
//         }
//       }
//
//       setState(() {
//         distnoProductMap = tempMap;
//         selectedProductIdsMap = tempSelectedMap;
//         distnoProfileMap = tempProfileMap;
//         products = products;
//         selectedProductIds = tempSelectedMap.values.expand((x) => x).toSet(); // This merges all selected product ids
//       });
//     }
//
//     updateTotalOfferAmount();
//     await saveSelectedOfferProductMapToPrefs();
//     setState(() => loading = false);
//   }
//
//   Future<ApiResponse> getDisUserProfile(String distno) async {
//     final response = await _apiClient.getRequestAPI(
//       path: ApiUrls.getDisProfile,
//       params: {"distno": distno},
//     );
//     return response;
//   }
//
//   void updateTotalOfferAmount() {
//     double total = 0.0;
//     distnoProductMap.forEach((distno, products) {
//       for (var product in products) {
//         if (selectedProductIdsMap[distno]?.contains(product.productid) ?? false) {
//           total += product.dp * product.itemQty;
//         }
//       }
//     });
//     totalOfferAmount = total;
//     saveTotalOfferAmountToPrefs();
//     setState(() {});
//   }
//
//   Future<void> saveTotalOfferAmountToPrefs() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setDouble('totalOfferAmount', totalOfferAmount);
//   }
//
//   Future<void> saveSelectedOfferProductMapToPrefs() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     Map<String, String> selectedMap = {};
//
//     distnoProductMap.forEach((distno, products) {
//       for (var product in products) {
//         if (selectedProductIdsMap[distno]?.contains(product.productid) ?? false) {
//           selectedMap[product.productid.toInt().toString()] = product.offerCode.toString();
//         }
//       }
//     });
//
//     await prefs.setString('selectedOfferProductMap', selectedMap.toString());
//   }
//
//   Future<void> clearOfferSelectionOnBack(Function recalculateCartAmount) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setDouble('totalOfferAmount', 0.0);
//     await prefs.setString('selectedOfferProductMap', '{}');
//     await recalculateCartAmount();
//   }
//
//   bool allDistnosHaveRequiredSelection() {
//     for (var distno in distnoProductMap.keys) {
//       final products = distnoProductMap[distno] ?? [];
//       final yItems = products.where((p) => p.itemSelectionoption == 'Y' && p.isFixed != 'Y');
//       if (yItems.isNotEmpty) {
//         final selectedIds = selectedProductIdsMap[distno] ?? {};
//         if (!selectedIds.any((id) => yItems.any((p) => p.productid == id))) {
//           return false;
//         }
//       }
//     }
//     return true;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         await clearOfferSelectionOnBack(() async {
//           final cartProvider = Provider.of<ShoppingProvider>(context, listen: false);
//           await cartProvider.calculateCartTotalAmountGroupOrder();
//         });
//         return true;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text('Offer Products'),
//           leading: IconButton(
//             icon: Icon(Icons.arrow_back),
//             onPressed: () async {
//               await clearOfferSelectionOnBack(() async {
//                 final cartProvider = Provider.of<ShoppingProvider>(context, listen: false);
//                 await cartProvider.calculateCartTotalAmount();
//               });
//               Navigator.pop(context);
//             },
//           ),
//         ),
//         body: loading
//             ? Center(child: CircularProgressIndicator())
//             : distnoProductMap.isEmpty
//             ? Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 'Offers not available, please proceed.',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 10),
//               // ElevatedButton(
//               //   onPressed: () => context.pushNamed(AppPages.paymentScreensGroupOrder),
//               //   child: Text('PROCEED'),
//               // ),
//
//               CustomElevatedBtn(
//                 onPressed: () => context.pushNamed(AppPages.paymentScreensGroupOrder),
//                 isBigSize: true,
//                 text: 'PROCEED',
//               ),
//             ],
//           ),
//         )
//             : Column(
//           children: [
//             Expanded(
//               child: ListView(
//                 children: distnoProductMap.entries.map((entry) {
//                   final distno = entry.key;
//                   final products = entry.value;
//                   final selectedIds = selectedProductIdsMap[distno] ?? {};
//                   final profile = distnoProfileMap['$distno']; // Use string key
//
//                   return Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       if (profile != null)
//                         Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Text(
//                             '${profile.distname} | (${profile.username})',
//                             style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                                 color: Colors.blueAccent),
//                           ),
//                         ),
//                       ...products.map((product) {
//                         final isSelectable = product.itemSelectionoption == 'Y';
//                         final isFixed = product.isFixed == 'Y';
//                         final isSelected = selectedIds.contains(product.productid);
//
//                         return Card(
//                           margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                           child: Padding(
//                             padding: EdgeInsets.all(10),
//                             child: Row(
//                               children: [
//                                 isSelectable && !isFixed
//                                     ? Checkbox(
//                                   value: isSelected,
//                                   onChanged: (bool? value) async {
//                                     setState(() {
//                                       if (value == true) {
//                                         selectedIds.removeWhere((id) =>
//                                             products.any((p) =>
//                                             p.productid == id &&
//                                                 p.itemSelectionoption == 'Y' &&
//                                                 p.isFixed != 'Y'));
//                                         selectedIds.add(product.productid);
//                                       } else {
//                                         selectedIds.remove(product.productid);
//                                       }
//                                       selectedProductIdsMap[distno] = selectedIds;
//                                     });
//                                     updateTotalOfferAmount();
//                                     await saveSelectedOfferProductMapToPrefs();
//                                   },
//                                 )
//                                     : isFixed || product.itemSelectionoption == 'N'
//                                     ? Icon(Icons.check_circle, color: Colors.green)
//                                     : SizedBox.shrink(),
//                                 SizedBox(width: 10),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text(product.productName,
//                                           style: TextStyle(
//                                               fontWeight: FontWeight.bold, fontSize: 16)),
//                                       SizedBox(height: 5),
//                                       Row(
//                                         children: [
//                                           Text('Offer Price: ',
//                                               style: TextStyle(
//                                                   fontWeight: FontWeight.bold)),
//                                           Text('DP ${product.dp}',
//                                               style: TextStyle(
//                                                   color: Colors.green,
//                                                   fontWeight: FontWeight.bold)),
//                                           SizedBox(width: 5),
//                                           Text('₹ ${product.mrp}',
//                                               style: TextStyle(
//                                                   decoration: TextDecoration.lineThrough,
//                                                   color: Colors.grey)),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ],
//                   );
//                 }).toList(),
//               ),
//             ),
//             Container(
//               padding: EdgeInsets.all(10),
//               color: Colors.white,
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text('Total Offer Amount:',
//                           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                       Text('₹ ${totalOfferAmount.toStringAsFixed(2)}',
//                           style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.green)),
//                     ],
//                   ),
//                   SizedBox(height: 10),
//                   CustomElevatedBtn(
//                     onPressed: () async {
//                       if (!allDistnosHaveRequiredSelection()) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text('⚠️ Please select an offer before proceeding.'),
//                             backgroundColor: Colors.red,
//                           ),
//                         );
//                         return;
//                       }
//
//                       // ✅ Save total offer amount to prefs
//                       await saveTotalOfferAmountToPrefs();
//
//                       // ✅ Collect all selected products
//                       List<OfferProductModelQuickBuy> selectedItems = [];
//
//                       distnoProductMap.forEach((distno, productList) {
//                         final selectedIds = selectedProductIdsMap[distno] ?? {};
//                         selectedItems.addAll(
//                             productList.where((p) => selectedIds.contains(p.productid))
//                         );
//                       });
//
//                       // ✅ Save selected offer products in provider
//                       final cartProvider = Provider.of<ShoppingProvider>(context, listen: false);
//                       cartProvider.setSelectedOfferProductsGroupOrder(selectedItems);
//
//                       // ✅ Navigate to payment screen
//                       context.pushNamed(AppPages.paymentScreensGroupOrder);
//                     },
//
//                     isBigSize: true,
//                     text: 'PROCEED',
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// ✅ Final Version of Group Order Offer Product Flow

class _OfferProductScreenGroupOrderState
    extends State<OfferProductScreenGroupOrder> {
  Map<String, List<OfferProductModelQuickBuy>> productsGroupedByTeamId = {};
  Map<String, Set<double>> selectedProductIdsMap = {};
  Map<String, DistributorUserProfile> teamidProfileMap = {};

  double totalOfferAmount = 0.0;
  bool loading = true;
  final AppCache cache = AppCache();

  @override
  void initState() {
    super.initState();
    fetchOfferProducts();
  }

  Future<void> fetchOfferProducts() async {
    setState(() => loading = true);

    SharedPreferences prefs = await SharedPreferences.getInstance();
    var userId = await cache.getUserId();
    var saleType = prefs.getString("selectedSaleType") ?? "1";

    final response = await APIService.ApiClient().getRequestAPI(
      path: ApiUrls.getCartItems,
      params: {"distno": userId},
    );

    if (response.statusCode == 200 && response.data != null) {
      List<CartModel> cartModel = List<CartModel>.from(
        response.data.map((e) => CartModel.fromJson(e)),
      );

      Map<String, Map<String, dynamic>> uniqueTeamDistCombinations = {};
      for (var item in cartModel) {
        final key = "${item.teamid.toInt()}|${item.distno.toInt()}";
        uniqueTeamDistCombinations[key] = {
          "teamid": item.teamid.toInt(),
          "distno": item.distno.toInt(),
        };
      }

      Map<String, List<OfferProductModelQuickBuy>> tempProductsGroupedByTeamId = {};
      Map<String, Set<double>> tempSelectedMap = {};
      Map<String, DistributorUserProfile> tempTeamidProfileMap = {};

      for (var entry in uniqueTeamDistCombinations.entries) {
        final teamId = entry.value["teamid"] as int;
        final distno = entry.value["distno"] as int;
        final teamIdString = teamId.toString();

        print("🔎 Fetching offer for distno: $distno teamId: $teamId saleType: $saleType");

        final offerResponse = await ShoppingProvider().getOrderOfferSectionGroupOrder(
          distno: distno,
          teamid: teamId,
          orderType: "GRP",
          saleType: saleType,
        );

        if (offerResponse.statusCode == 200 && offerResponse.data != null) {
          final products = List<OfferProductModelQuickBuy>.from(
            offerResponse.data.map((e) => OfferProductModelQuickBuy.fromJson(e)),
          );

          tempProductsGroupedByTeamId.putIfAbsent(teamIdString, () => []).addAll(products);

          Set<double> defaultSelected = {};
          for (var product in products) {
            if (product.itemSelectionoption == 'N' || product.isFixed == 'Y') {
              defaultSelected.add(product.productid);
            }
          }
          tempSelectedMap.putIfAbsent(teamIdString, () => {}).addAll(defaultSelected);
        }

        // --- Fetch profile by teamId, passing it as 'distno' parameter ---
        if (!tempTeamidProfileMap.containsKey(teamIdString)) {
          final profileResponse = await getDisUserProfile(teamIdString); // Pass teamIdString here
          if (profileResponse.statusCode == 200) {
            final profile = DistributorUserProfile.fromJson(profileResponse.data);
            tempTeamidProfileMap[teamIdString] = profile;
          }
        }
      }

      setState(() {
        productsGroupedByTeamId = tempProductsGroupedByTeamId;
        selectedProductIdsMap = tempSelectedMap;
        teamidProfileMap = tempTeamidProfileMap;
        updateTotalOfferAmount();
      });

      await saveSelectedOfferProductMapToPrefs();
    }

    setState(() => loading = false);
  }

  // --- The `getDisUserProfile` function modified as requested ---
  Future<ApiResponse> getDisUserProfile(String teamid) async {
    return await APIService.ApiClient().getRequestAPI(
      path: ApiUrls.getDisProfile,
      params: {"distno": teamid}, // Pass teamid as the value for the 'distno' parameter
    );
  }

  void updateTotalOfferAmount() {
    double total = 0.0;
    productsGroupedByTeamId.forEach((teamIdString, products) {
      for (var product in products) {
        if (selectedProductIdsMap[teamIdString]?.contains(product.productid) ?? false) {
          total += product.dp * product.itemQty;
        }
      }
    });
    totalOfferAmount = total;
    saveTotalOfferAmountToPrefs();
  }

  Future<void> saveTotalOfferAmountToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('totalOfferAmount', totalOfferAmount);
  }

  Future<void> saveSelectedOfferProductMapToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    Map<String, String> selectedMap = {};

    productsGroupedByTeamId.forEach((teamIdString, products) {
      final selectedIds = selectedProductIdsMap[teamIdString] ?? {};
      for (var product in products) {
        if (selectedIds.contains(product.productid)) {
          selectedMap[product.productid.toString()] = product.offerCode.toString();
        }
      }
    });

    await prefs.setString('selectedOfferProductMap', jsonEncode(selectedMap));
  }

  Future<void> clearOfferSelectionOnBack(Function recalculateCartAmount) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('totalOfferAmount', 0.0);
    await prefs.setString('selectedOfferProductMap', '{}');
    await recalculateCartAmount();
  }

  bool allDistnosHaveRequiredSelection() {
    for (var teamIdString in productsGroupedByTeamId.keys) {
      final productsForTeam = productsGroupedByTeamId[teamIdString] ?? [];
      final yItems = productsForTeam.where((p) => p.itemSelectionoption == 'Y' && p.isFixed != 'Y');

      if (yItems.isNotEmpty) {
        final selectedIds = selectedProductIdsMap[teamIdString] ?? {};
        if (!selectedIds.any((id) => yItems.any((p) => p.productid == id))) {
          return false;
        }
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        await clearOfferSelectionOnBack(() async {
          final cartProvider =
          Provider.of<ShoppingProvider>(context, listen: false);
          await cartProvider.calculateCartTotalAmountGroupOrder();
        });
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Offer Products'),
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () async {
              await clearOfferSelectionOnBack(() async {
                final cartProvider =
                Provider.of<ShoppingProvider>(context, listen: false);
                await cartProvider.calculateCartTotalAmount();
              });
              Navigator.pop(context);
            },
          ),
        ),
        body: loading
            ? Center(child: CircularProgressIndicator())
            : productsGroupedByTeamId.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Offers not available, please proceed.',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              CustomElevatedBtn(
                onPressed: () => context
                    .pushNamed(AppPages.paymentScreensGroupOrder),
                isBigSize: true,
                text: 'PROCEED',
              ),
            ],
          ),
        )
            : Column(
          children: [
            Expanded(
              child: ListView(
                children: productsGroupedByTeamId.entries.map((entry) {
                  final teamIdString = entry.key;
                  final productsForThisTeam = entry.value;
                  final profile = teamidProfileMap[teamIdString];
                  final selectedIds = selectedProductIdsMap[teamIdString] ?? {};

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Text(
                            //   'Team ID: ${teamIdString}',
                            //   style: TextStyle(
                            //       fontWeight: FontWeight.bold,
                            //       fontSize: 18,
                            //       color: Colors.deepPurple),
                            // ),
                            if (profile != null)
                              Text(
                                '${profile.distname} | (${profile.username})',
                                style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.blueAccent),
                              ),
                          ],
                        ),
                      ),
                      ...productsForThisTeam.map((product) {
                        final isSelectable = product.itemSelectionoption == 'Y';
                        final isFixed = product.isFixed == 'Y';
                        final isSelected = selectedIds.contains(product.productid);

                        return Card(
                          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Row(
                              children: [
                                isSelectable && !isFixed
                                    ? Checkbox(
                                  value: isSelected,
                                  onChanged: (bool? value) async {
                                    setState(() {
                                      final currentTeamProducts = productsForThisTeam.where((p) =>
                                      p.itemSelectionoption == 'Y' && p.isFixed != 'Y');

                                      if (value == true) {
                                        selectedIds.removeWhere((id) => currentTeamProducts.any((p) => p.productid == id));
                                        selectedIds.add(product.productid);
                                      } else {
                                        selectedIds.remove(product.productid);
                                      }
                                      selectedProductIdsMap[teamIdString] = selectedIds;
                                    });
                                    updateTotalOfferAmount();
                                    await saveSelectedOfferProductMapToPrefs();
                                  },
                                )
                                    : isFixed || product.itemSelectionoption == 'N'
                                    ? Icon(Icons.check_circle, color: Colors.green)
                                    : SizedBox.shrink(),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(product.productName,
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold, fontSize: 16)),
                                      SizedBox(height: 5),
                                      Row(
                                        children: [
                                          Text('Offer Price: ',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold)),
                                          Text('DP ${product.dp}',
                                              style: TextStyle(
                                                  color: Colors.green,
                                                  fontWeight: FontWeight.bold)),
                                          SizedBox(width: 5),
                                          Text('₹ ${product.mrp}',
                                              style: TextStyle(
                                                  decoration: TextDecoration.lineThrough,
                                                  color: Colors.grey)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                      // Divider(),
                    ],
                  );
                }).toList(),
              ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              color: Colors.white,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total Offer Amount:',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text('₹ ${totalOfferAmount.toStringAsFixed(2)}',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green)),
                    ],
                  ),
                  SizedBox(height: 10),
                  CustomElevatedBtn(
                    onPressed: () async {
                      if (!allDistnosHaveRequiredSelection()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('⚠️ Please select an offer for each required team before proceeding.'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      await saveTotalOfferAmountToPrefs();

                      List<OfferProductModelQuickBuy> selectedItems = [];
                      productsGroupedByTeamId.forEach((teamIdString, products) {
                        final selectedIds = selectedProductIdsMap[teamIdString] ?? {};
                        selectedItems.addAll(products.where((p) => selectedIds.contains(p.productid)));
                      });

                      final cartProvider = Provider.of<ShoppingProvider>(context, listen: false);
                      cartProvider.setSelectedOfferProductsGroupOrder(selectedItems);

                      context.pushNamed(AppPages.paymentScreensGroupOrder);
                    },
                    isBigSize: true,
                    text: 'PROCEED',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
