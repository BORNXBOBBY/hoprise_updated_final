import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../model/order_list_model.dart';
import '../../../routing/app_pages.dart';
import '../../../widgets/button.dart';
import '../../../providers/shopping_provider.dart';

class OfferProductsScreen extends StatefulWidget {
  @override
  _OfferProductsScreenState createState() => _OfferProductsScreenState();
}

class _OfferProductsScreenState extends State<OfferProductsScreen> {
  List<OfferProductModelQuickBuy> products = [];
  Set<double> selectedProductIds = {}; // ✅ using productid instead of offerCode
  bool loading = true;
  double totalOfferAmount = 0.0;

  @override
  void initState() {
    super.initState();
    totalOfferAmount = 0.0;
    saveTotalOfferAmountToPrefs(); // Clear old values
    fetchOfferProducts();
  }

  Future<void> fetchOfferProducts() async {
    setState(() => loading = true);
    final response = await ShoppingProvider().getOrderOfferSectionQuickBuy();
    if (response.statusCode == 200) {
      final allProducts = List<OfferProductModelQuickBuy>.from(
        response.data.map((e) => OfferProductModelQuickBuy.fromJson(e)),
      );

      Set<double> defaultSelected = {};

      for (var product in allProducts) {
        if (product.itemSelectionoption == 'N') {
          defaultSelected.add(product.productid);
        } else if (product.itemSelectionoption == 'Y') {
          if (product.isFixed == 'Y') {
            defaultSelected.add(product.productid);
          }
        }
      }

      setState(() {
        products = allProducts;
        selectedProductIds = defaultSelected;
      });

      updateTotalOfferAmount();
      await saveSelectedOfferProductMapToPrefs();
    } else if (response.statusCode == 401) {
      // Clear dropdown data immediately on 401
      setState(() {
        products = [];
        selectedProductIds.clear();
        totalOfferAmount = 0.0;
      });
      saveTotalOfferAmountToPrefs();
      saveSelectedOfferProductMapToPrefs();
    }
    setState(() => loading = false);
  }

  void updateTotalOfferAmount() {
    totalOfferAmount = 0.0;
    for (var product in products) {
      if (selectedProductIds.contains(product.productid)) {
        totalOfferAmount += product.dp * product.itemQty;
      }
    }
    saveTotalOfferAmountToPrefs();
    setState(() {});
  }

  Future<void> saveTotalOfferAmountToPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('totalOfferAmount', totalOfferAmount);
  }

  Future<void> saveSelectedOfferProductMapToPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Map<String, String> selectedMap = {
      for (var product in products)
        if (selectedProductIds.contains(product.productid))
          product.productid.toInt().toString(): product.offerCode.toString()
    };
    await prefs.setString('selectedOfferProductMap', selectedMap.toString());
  }

  Future<void> clearOfferSelectionOnBack(Function recalculateCartAmount) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('totalOfferAmount', 0.0);
    await prefs.setString('selectedOfferProductMap', '{}');
    await recalculateCartAmount();
  }

  bool hasRequiredSelection() {
    final yItems = products.where((p) => p.itemSelectionoption == 'Y' && p.isFixed != 'Y');
    return yItems.isEmpty ||
        selectedProductIds.any((id) => yItems.any((p) => p.productid == id));
  }
  // Future<void> saveSelectedOfferItemsToPrefs() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   final offerListJson = jsonEncode(selectedOfferItems);
  //   await prefs.setString('ItemList_offer', offerListJson);
  // }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        await clearOfferSelectionOnBack(() async {
          final cartProvider = Provider.of<ShoppingProvider>(context, listen: false);
          await cartProvider.calculateCartTotalAmount();
        });
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Offer Products', style: TextStyle(color: Colors.black)),
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () async {
              await clearOfferSelectionOnBack(() async {
                final cartProvider = Provider.of<ShoppingProvider>(context, listen: false);
                await cartProvider.calculateCartTotalAmount();
              });
              Navigator.pop(context);
            },
          ),
        ),
        body: loading
            ? Center(child: CircularProgressIndicator())
            : products.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Offers not available, please proceed.',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              CustomElevatedBtn(
                onPressed: () => context.pushNamed(AppPages.paymentScreensQuickBuy),
                isBigSize: true,
                text: 'PROCEED',
              ),
            ],
          ),
        )
            : Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  var product = products[index];
                  bool isSelectable = product.itemSelectionoption == 'Y';
                  bool isFixed = product.isFixed == 'Y';
                  bool isSelected = selectedProductIds.contains(product.productid);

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
                              if (value == true) {
                                setState(() {
                                  // Remove other selected products if they are from 'Y' and not 'Fixed'
                                  selectedProductIds.removeWhere((id) =>
                                  products.firstWhere((p) => p.productid == id).itemSelectionoption == 'Y' &&
                                      products.firstWhere((p) => p.productid == id).isFixed != 'Y');
                                  // Add the selected product to selectedProductIds
                                  selectedProductIds.add(product.productid);
                                });
                              } else {
                                setState(() {
                                  selectedProductIds.remove(product.productid);
                                });
                              }

                              // Update the total offer amount and save the selected products to SharedPreferences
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
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                SizedBox(height: 5),
                                Row(
                                  children: [
                                    Text('Offer Price: ', style: TextStyle(fontWeight: FontWeight.bold)),
                                    Text('DP ${product.dp}',
                                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                                    SizedBox(width: 5),
                                    Text('₹ ${product.mrp}',
                                        style: TextStyle(
                                            decoration: TextDecoration.lineThrough, color: Colors.grey)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              color: Colors.white,
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total Offer Amount:',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Text('₹ ${totalOfferAmount.toStringAsFixed(2)}',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
                      ],
                    ),
                  ),
                  CustomElevatedBtn(
                    onPressed: () async {
                      if (!hasRequiredSelection()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('⚠️ Please select an offer before proceeding.'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      // ✅ Save total offer amount to prefs
                      await saveTotalOfferAmountToPrefs();

                      // ✅ Save selected offer items into Provider
                      final selectedItems = products
                          .where((product) => selectedProductIds.contains(product.productid))
                          .toList();

                      final cartProvider = Provider.of<ShoppingProvider>(context, listen: false);
                      cartProvider.setSelectedOfferProducts(selectedItems); // define this method

                      // ✅ Navigate to payment screen
                      context.pushNamed(AppPages.paymentScreensQuickBuy);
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