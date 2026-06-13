import 'dart:async';

import 'package:collection/collection.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../constants/app_cache.dart';
import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';

import '../../../providers/loginProvider.dart';
import '../../../routing/app_pages.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/textfield.dart';

class QuickBuyScreen extends StatefulWidget {
  const QuickBuyScreen({super.key});

  @override
  State<QuickBuyScreen> createState() => _QuickBuyScreenState();
}

class _QuickBuyScreenState extends State<QuickBuyScreen> {
  final formKey = GlobalKey<FormState>();
  bool isFranchiseSelected = false;
  List<QuickBuyFranchiseModel> franchiseList = [];
  bool isLoading = false;
  String selectedPurchaseFrom = 'COMPANY';
  String? selectedSaleType;
  String? selectedFranchise;
  String? selectedPackageName;
  String? selectedPackageType;
  int? selectedPackageQty; // Change from String? to int?
  String? statusMessage;
  Color? messageColor;
  final AppCache cache = AppCache();
  Timer? _cartTimer;
  Key _dropdownKey = UniqueKey(); // Add this at the top of your State class

  // @override
  // void initState() {
  //   super.initState();
  //
  //   Future.microtask(() async {
  //     final shoppingProvider = context.read<ShoppingProvider>();
  //
  //     // Restore cart from preferences and fetch updated data
  //     await shoppingProvider.restoreCartFromPrefs();
  //     await shoppingProvider.getCartItems();
  //     context.read<ShoppingProvider>().getCartItems();
  //     _cartTimer = Timer.periodic(Duration(seconds: 2), (_) {
  //       context.read<ShoppingProvider>().getCartItems();
  //     });
  //
  //     bool showCartDialog =
  //         shoppingProvider.cartModel.any((item) => item.ordertype != "SINGLE");
  //     if (showCartDialog) {
  //       Future.delayed(Duration.zero, () {
  //         showDialog(
  //           context: context,
  //           builder: (context) => AlertDialog(
  //             title: Text("Cart Not Empty"),
  //             content: Text(
  //                 "⚠ Please remove cart items first from the Group Order screen."),
  //             actions: [
  //               TextButton(
  //                 onPressed: () => Navigator.pop(context),
  //                 child: Text("OK"),
  //               ),
  //             ],
  //           ),
  //         );
  //       });
  //     }
  //   });
  //
  //   final distributorProvider =
  //       Provider.of<DistributorProvider>(context, listen: false);
  //   var shoppingProvider =
  //       Provider.of<ShoppingProvider>(context, listen: false);
  //
  //   distributorProvider.fetchOrderViewSaleType();
  //   distributorProvider.fetchPackageListQuickBuy();
  //   distributorProvider.fetchProductList();
  //   shoppingProvider.fetchCartStockCheck(context);
  //
  //   // Fetch preferences and other data
  //   loadSaleTypePreferenceQuickBuy();
  //   loadSavedPreferencesQuickBuy();
  //   loadSelectedPackageQuickBuy(); // Load selected package on start
  //   _loadSelectedFranchise();
  //
  //   context
  //       .read<DistributorProvider>()
  //       .fetchPackageListQuickBuy(); // Load package list
  //   loadSavedDropdownValues(context); // Pass context
  //   _initializeDropdown();
  //   fetchFranchiseList();
  //   _bodyRefreshTimer = Timer.periodic(const Duration(seconds: 2), (_) {
  //     if (mounted) {
  //       // Ensure widget is still in tree before calling setState
  //       setState(() {
  //         // This empty setState forces a rebuild of the widget tree
  //         // including the Consumer widget, every 2 seconds.
  //       });
  //     }
  //   });
  // }
  @override
  // void initState() {
  //   super.initState();
  //
  //   final shoppingProvider = Provider.of<ShoppingProvider>(context, listen: false);
  //   final distributorProvider = Provider.of<DistributorProvider>(context, listen: false);
  //
  //   // Using Future.microtask for async operations and context safety
  //   Future.microtask(() async {
  //     // --- Existing Cart and Dialog Logic (keep as is) ---
  //     await shoppingProvider.restoreCartFromPrefs();
  //     await shoppingProvider.getCartItems();
  //     _cartTimer = Timer.periodic(Duration(seconds: 2), (_) {
  //       if (mounted) { // Ensure widget is still mounted
  //         context.read<ShoppingProvider>().getCartItems();
  //       }
  //     });
  //
  //     bool showCartDialog = shoppingProvider.cartModel.any((item) => item.ordertype != "SINGLE");
  //     if (showCartDialog) {
  //       Future.delayed(Duration.zero, () {
  //         showDialog(
  //           context: context,
  //           builder: (dialogContext) => AlertDialog(
  //             title: const Text("Cart Not Empty"),
  //             content: const Text("⚠ Please remove cart items first from the Group Order screen."),
  //             actions: [
  //               TextButton(
  //                 onPressed: () => Navigator.pop(dialogContext),
  //                 child: const Text("OK"),
  //               ),
  //             ],
  //           ),
  //         );
  //       });
  //     }
  //
  //     // --- Core Logic for Sale Type Initialization (Revised) ---
  //
  //     // 1. Await the method that fetches and populates orderView
  //     // This is crucial: Wait for the data to be ready before accessing it.
  //     await distributorProvider.fetchOrderViewSaleType();
  //
  //     // 2. Now, safely access the orderView list from the provider
  //     // and try to set selectedSaleType from preferences or default to first item.
  //     final prefs = await SharedPreferences.getInstance();
  //     final userId = await shoppingProvider.cache.getUserId(); // Use shoppingProvider's cache
  //
  //     String? savedSaleTypeId = prefs.getString('saleTypeIdQuickBuy_$userId');
  //     String? savedSaleTypeName = prefs.getString('saleTypeName_$userId');
  //
  //     // Find the saved sale type in the fetched list
  //     GetOrderViewSaleTypeModel? preferredSaleType;
  //     if (savedSaleTypeId != null && savedSaleTypeName != null) {
  //       preferredSaleType = distributorProvider.orderView.firstWhereOrNull(
  //             (e) => e.saleType.toString() == savedSaleTypeId && e.name == savedSaleTypeName,
  //       );
  //     }
  //
  //     // Update local state and persist, ensuring the widget is still mounted
  //     if (mounted) {
  //       setState(() {
  //         if (preferredSaleType != null) {
  //           selectedSaleType = preferredSaleType.name;
  //         } else if (distributorProvider.orderView.isNotEmpty) {
  //           // If no preference or preference not found, default to the first available sale type
  //           selectedSaleType = distributorProvider.orderView.first.name;
  //           // Also save this default to preferences
  //           prefs.setString('saleTypeIdQuickBuy_$userId', distributorProvider.orderView.first.saleType.toString());
  //           prefs.setString('saleTypeName_$userId', distributorProvider.orderView.first.name);
  //         } else {
  //           // If orderView is empty, set a default placeholder
  //           selectedSaleType = 'Select Sale Type';
  //         }
  //       });
  //     }
  //
  //     // 3. Fetch packages based on the newly set selectedSaleType
  //     // Ensure selectedSaleType is not null before calling this
  //     if (selectedSaleType != null && selectedSaleType != 'Select Sale Type') {
  //       await distributorProvider.fetchPackageListQuickBuy();
  //     }
  //
  //
  //     // --- Remaining Initialization/Preference Loading ---
  //     // Ensure these are awaited if they perform async operations
  //     // and potentially affect UI that needs to be ready.
  //     await distributorProvider.fetchProductList(); // Await if it affects initial display
  //     await shoppingProvider.fetchCartStockCheck(context); // Await this
  //
  //     await loadSaleTypePreferenceQuickBuy(); // This might be redundant if handled above, review this function's content
  //     await loadSavedPreferencesQuickBuy();
  //     await loadSelectedPackageQuickBuy();
  //     await _loadSelectedFranchise();
  //
  //     await loadSavedDropdownValues(context);
  //     _initializeDropdown(); // Ensure this method also doesn't conflict
  //     await fetchFranchiseList();
  //   });
  //
  //   // Timer for periodic rebuilds (use with caution as it forces rebuilds often)
  //   _bodyRefreshTimer = Timer.periodic(const Duration(seconds: 2), (_) {
  //     if (mounted) {
  //       setState(() {
  //         // Empty setState to force a rebuild
  //       });
  //     }
  //   });
  // }



  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final shoppingProvider = context.read<ShoppingProvider>();
      final distributorProvider = context.read<DistributorProvider>();
      final prefs = await SharedPreferences.getInstance();
      final userId = await cache.getUserId();

      // 🛒 Restore cart first
      await shoppingProvider.restoreCartFromPrefs();
      await shoppingProvider.getCartItems();

      // ✅ Check if cart is empty before clearing saleType
      bool isCartEmpty = shoppingProvider.cartTotalQty == 0;
      if (isCartEmpty) {
        await prefs.remove('saleTypeIdQuickBuy_$userId');
        await prefs.remove('saleTypeName_$userId');
        setState(() {
          selectedSaleType = null;
        });
      } else {
        // 🟢 Restore saved saleType
        selectedSaleType = prefs.getString('saleTypeName_$userId');
      }

      _cartTimer = Timer.periodic(Duration(seconds: 2), (_) {
        if (mounted) {
          context.read<ShoppingProvider>().getCartItems();
        }
      });

      // 🚨 Group cart warning
      bool showCartDialog = shoppingProvider.cartModel
          .any((item) => item.ordertype != "SINGLE");
      if (showCartDialog) {
        Future.delayed(Duration.zero, () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text("Cart Not Empty"),
              content: Text("⚠ Please remove cart items first from the Group Order screen."),
              actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text("OK"))],
            ),
          );
        });
      }
      initQuickBuyData();
      // 🔃 Load dropdowns and setup
      await distributorProvider.fetchOrderViewSaleType();
      await distributorProvider.fetchPackageListQuickBuy();
      await distributorProvider.fetchProductList();
      await shoppingProvider.fetchCartStockCheck(context);
      await fetchFranchiseList();
      await _loadSelectedFranchise();
      await loadSelectedPackageQuickBuy();
      await loadSavedPreferencesQuickBuy();

      loadSavedDropdownValues(context); // No await needed
      _initializeDropdown();            // No await needed

      _bodyRefreshTimer = Timer.periodic(const Duration(seconds: 2), (_) {
        if (mounted) {
          setState(() {});
        }
      });
    });
  }


  Timer? _bodyRefreshTimer;

  // Future<void> _loadSelectedPackageQuickBuy() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final savedPackage = prefs.getString('selectedPackageName');
  //
  //   if (savedPackage != null && mounted) {
  //     setState(() {
  //       selectedPackageName = savedPackage;
  //     });
  //   }
  // }
  Future<void> _loadInitialSaleType() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId();
    setState(() {
      selectedSaleType = prefs.getString('saleTypeName_$userId');
    });
    // If you need to trigger form validation on load, you might do:
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   formKey.currentState?.validate();
    // });
  }
  Future<void> loadSavedPreferencesQuickBuy() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId(); // ✅ Get current user ID

    String? storedPurchaseFrom = prefs.getString('purchaseFromDropdown');

    setState(() {
      selectedPurchaseFrom = storedPurchaseFrom ?? 'COMPANY';
      isFranchiseSelected = (selectedPurchaseFrom == 'FRANCHISE');

      selectedSaleType = prefs.getString('saleTypeName_$userId') ??
          prefs.getString('saleTypeIdQuickBuy_$userId') ??
          'Select Sale Type';

      selectedPackageName =
          prefs.getString('selectedPackageName') ?? 'Select Package';

      selectedPackageType = prefs.getInt('selectedPackageType')?.toString() ??
          prefs.getString('packageId') ??
          'Select Package Type';

      selectedFranchise = prefs.getString('selectedFranchise') ?? '';
    });

    if (selectedPurchaseFrom == 'FRANCHISE') {
      isFranchiseSelected = true;
      await fetchFranchiseList();
    }

    print("🔹 Restored Preferences for $userId - "
        "SaleType: $selectedSaleType");
  }

  Future<void> savePreference(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<void> saveIntPreference(String key, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(key, value);
  }

  Future<void> _initializeFranchiseData() async {
    await fetchFranchiseList();
    await _loadSelectedFranchise();

    // Agar saved franchise hai, to turant uska ID save kar do
    if (selectedFranchise != null && selectedFranchise!.isNotEmpty) {
      await _saveFranchiseId(selectedFranchise!);
    }
  }

  // Future<void> _loadSelectedFranchise() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final savedFranchise = prefs.getString('selectedFranchise');
  //
  //   if (savedFranchise != null && mounted) {
  //     setState(() {
  //       selectedFranchise = savedFranchise;
  //     });
  //   }
  // }
  Future<void> _loadSelectedFranchise() async {
    final prefs = await SharedPreferences.getInstance();
    final savedFranchise = prefs.getString('selectedFranchise');

    if (savedFranchise != null && mounted) {
      setState(() {
        selectedFranchise = savedFranchise;
      });
    }
  }

  Future<void> fetchFranchiseList() async {
    setState(() => isLoading = true);

    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);
    final loginProvider = Provider.of<LoginProvider>(context, listen: false);

    String stateCode = loginProvider.distributorUserProfile?.stateCode ?? "";

    if (stateCode.isNotEmpty) {
      try {
        await distributorProvider.fetchFranchiseListType(stateCode: stateCode);

        if (!mounted) return;

        setState(() {
          franchiseList = List.from(distributorProvider.quickBuyFranchiseModel);
          isLoading = false;
        });
      } catch (e) {
        print("Error fetching franchise list: $e");
        if (!mounted) return;
        setState(() => isLoading = false);
      }
    } else {
      if (!mounted) return;
      setState(() => isLoading = false);
    }
  }

  Future<void> _saveFranchiseId(String franchiseName) async {
    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);

    final franchiseModel = franchiseList.firstWhere(
      (e) => e.iloName == franchiseName,
      orElse: () => QuickBuyFranchiseModel(
        iloCode: 0,
        pucName: "",
        iloName: "",
        address: "",
        mobile1: "",
        stateCode: 0,
      ),
    );

    if (franchiseModel.iloName.isNotEmpty) {
      String iloCode = franchiseModel.iloCode.toString();

      await savePurchaseFromPreferenceFranchise(iloCode);

      await _savePreference('selectedFranchise', franchiseName);

      distributorProvider.currentFranchiseType = franchiseName;
    }
  }

  // Your existing method - replace with actual implementation
  Future<void> savePurchaseFromPreferenceFranchise(String iloCode) async {
    print("Saved Purchase Preference for iloCode: $iloCode");
    // Your logic here
  }

  Future<void> savePurchaseFromPreference(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('purchaseFrom', value);
    print("✅ Saved Purchase From: $value");
  }

  Future<void> loadSaleTypePreferenceQuickBuy() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedSaleType =
          prefs.getString('saleTypeIdQuickBuy') ?? 'Select Sale Type';
    });
    print("🔹 Loaded Sale Type: $selectedSaleType");
  }

  // Future<void> saveSaleTypePreferenceQuickBuy(String saleTypeIdQuickBuy) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString('saleTypeIdQuickBuy', saleTypeIdQuickBuy);
  //   print("✅ Saved Sale Type ID: $saleTypeIdQuickBuy");
  // }
  Future<void> saveSaleTypePreferenceQuickBuy(String saleTypeId) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId();
    // This now consistently saves the saleTypeId with the userId
    await prefs.setString('saleTypeIdQuickBuy_$userId', saleTypeId);
    print("Saved saleTypeIdQuickBuy_$userId: $saleTypeId");
  }
  // Future<void> savePackageQuantityPreference(String selectedPackageQty) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString('selectedPackageQty', selectedPackageQty);
  //   print("✅ Saved package qty: $selectedPackageQty");
  // }
  Future<void> savePackageQuantityPreference(int quantity) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId(); // Get userId for consistent key

    // ✅ Save quantity using setInt and the user-specific key
    await prefs.setInt('selectedPackageQty_$userId', quantity);
    print("✅ Saved package qty for $userId: $quantity");
  }
  Future<String?> getPurchaseFromPreference() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('purchaseFrom');
  }

  Future<void> _savePreference(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }
  //
  // Future<void> saveSelectedPackage(
  //     int packageId, String packageName, int quantity) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final userId = await cache.getUserId(); // ✅ Get userId
  //
  //   // 🔐 Save with userId-specific keys
  //   await prefs.setInt('selectedPackageType_$userId', packageId);
  //   await prefs.setString('selectedPackageName_$userId', packageName);
  //   await prefs.setInt('selectedPackageQty_$userId', quantity);
  //
  //   // 🗃️ Also save with generic keys
  //   // await prefs.setInt('selectedPackageType', packageId);
  //   // await prefs.setString('selectedPackageName', packageName);
  //   // await prefs.setInt('selectedPackageQty', quantity);
  //
  //   print(
  //       "✅ Saved Package for $userId: $packageName (ID: $packageId, Qty: $quantity)");
  // }
  Future<void> saveSelectedPackage(
      int packageId, String packageName, int quantity) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId(); // ✅ Get userId

    // 🔐 Save with userId-specific keys
    await prefs.setInt('selectedPackageType_$userId', packageId);
    await prefs.setString('selectedPackageName_$userId', packageName);
    await prefs.setInt('selectedPackageQty_$userId', quantity); // Use setInt for quantity

    print(
        "✅ Saved Package for $userId: $packageName (ID: $packageId, Qty: $quantity)");
  }
  // Future<Map<String, String>> getSelectedPackage() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   final userId = await cache.getUserId();
  //
  //   return {
  //     'packageId':
  //         prefs.getInt('selectedPackageType_$userId')?.toString() ?? '',
  //     'packageName': prefs.getString('selectedPackageName_$userId') ?? '',
  //   };
  // }
  Future<Map<String, String>> getSelectedPackage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId();

    return {
      'packageId':
      prefs.getInt('selectedPackageType_$userId')?.toString() ?? '',
      'packageName': prefs.getString('selectedPackageName_$userId') ?? '',
      // Optionally include quantity here if needed
      'packageQty': prefs.getInt('selectedPackageQty_$userId')?.toString() ?? '0',
    };
  }
  Future<void> loadSelectedPackageQuickBuy() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId();

    setState(() {
      selectedPackageType = prefs.getString('selectedPackageType_$userId'); // ✅ FIXED HERE
      selectedPackageName = prefs.getString('selectedPackageName_$userId');
      selectedPackageQty = prefs.getInt('selectedPackageQty_$userId');
    });

    print(
      "🔹 Loaded Package for $userId: $selectedPackageName (ID: $selectedPackageType, Qty: $selectedPackageQty)",
    );
  }
  Future<void> initQuickBuyData() async {
    await context.read<DistributorProvider>().fetchPackageListQuickBuy();
    await loadSelectedPackageQuickBuy(); // Ensure prefs load after packageList is ready
  }

  // Future<void> loadSelectedPackageQuickBuy() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final userId = await cache.getUserId();
  //
  //   if (!mounted) return;
  //
  //   setState(() {
  //     // 🔄 Since you saved this as String, use getString and convert if needed
  //     selectedPackageType = prefs.getString('selectedPackageType_$userId');
  //     selectedPackageName = prefs.getString('selectedPackageName_$userId');
  //     selectedPackageQty = prefs.getInt('selectedPackageQty_$userId'); // this is correct
  //   });
  //
  //   print(
  //       "🔹 Loaded Package for $userId: $selectedPackageName (ID: $selectedPackageType, Qty: $selectedPackageQty)");
  // }

  Future<void> loadSavedDropdownValues(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final savedPurchaseFrom = prefs.getString('purchaseFromDropdown');
    final savedFranchise = prefs.getString('selectedFranchise');

    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);

    if (savedPurchaseFrom != null) {
      setState(() {
        selectedPurchaseFrom = savedPurchaseFrom;
        isFranchiseSelected = (savedPurchaseFrom == 'FRANCHISE');
      });

      if (savedPurchaseFrom == 'FRANCHISE') {
        await fetchFranchiseList();

        if (savedFranchise != null) {
          setState(() => selectedFranchise = savedFranchise);

          distributorProvider.currentFranchiseType = savedFranchise;

          String iloCode = distributorProvider.getQuickBuyFranchiseModel
              .firstWhere((e) => e.iloName == savedFranchise)
              .iloCode
              .toInt()
              .toString();

          await savePurchaseFromPreference(iloCode);
        }
      } else {
        await _savePreference('purchaseFrom', '10001');
      }
    }
  }

  void _initializeDropdown() async {
    final prefs = await SharedPreferences.getInstance();
    final purchaseFrom = prefs.getString('purchaseFrom');

    if (purchaseFrom == null || purchaseFrom.isEmpty) {
      // Save default COMPANY selection as 10001
      await prefs.setString('purchaseFromDropdown', 'COMPANY');
      await prefs.setString('purchaseFrom', '10001');
      await _savePreference('purchaseFrom', '10001');
    }

    // Also restore the dropdown value
    final dropdownValue = prefs.getString('purchaseFromDropdown') ?? 'COMPANY';
    selectedPurchaseFrom = dropdownValue;
    isFranchiseSelected = (dropdownValue == 'FRANCHISE');

    setState(() {});
  }

  bool _hasClearedPackage = false; // flag to avoid repetitive clearing

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var profile = provider.distributorUserProfile;
    var distributorProvider = Provider.of<DistributorProvider>(context);
    var orderView = distributorProvider.getOrderViewSaleTypeModel;
    var packageView = distributorProvider.getPackageListModel;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "PLACE YOUR ORDER",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          AppTheme.horizontalSpacing(),

          // ✅ Cart Icon with Badge using Consumer
          Consumer<ShoppingProvider>(
            builder: (context, shoppingProvider, child) {
              int cartCount = shoppingProvider.cartTotalQty.toInt();

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  GestureDetector(
                    onTap: () async {
                      bool showCartDialog = shoppingProvider.cartModel.any(
                            (item) => item.qty > 0 && item.ordertype != "SINGLE",
                      );

                      if (showCartDialog) {
                        Future.delayed(Duration.zero, () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text("Cart Not Empty"),
                              content: Text(
                                "⚠ Please remove cart items first from the Group Order screen.",
                              ),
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

                      // Navigate to cart and refresh when back
                      await context.pushNamed(AppPages.cartScreenQuickBuy);
                      context.read<ShoppingProvider>().getCartItems();
                    },
                    child: Container(
                      padding: AppTheme.boxPadding / 2,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Icon(
                        Icons.shopping_cart,
                        color: context.colorScheme.secondary,
                        size: 24,
                      ),
                    ),
                  ),

                  // 🔴 Badge
                  if (cartCount > 0)
                    Positioned(
                      right: -2,
                      top: -5,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: context.colorScheme.secondary,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 22,
                          minHeight: 22,
                        ),
                        child: Text(
                          '$cartCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),

          AppTheme.horizontalSpacing(),
        ],
      ),
      body: Padding(
        padding: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: Consumer<ShoppingProvider>(
            builder: (context, shoppingProvider, child) {
              int cartCount = shoppingProvider.cartTotalQty.toInt();
              bool isButtonDisabled = cartCount > 0;
              print("Cart Quantity: $cartCount");
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                if (cartCount == 0 && selectedPackageName != null) {
                  final prefs = await SharedPreferences.getInstance();
                  final userId = await cache.getUserId();

                  // Clear local state
                  setState(() {
                    selectedPackageName = null;
                    selectedPackageType = null;
                    selectedPackageQty = null;
                  });

                  // Clear SharedPreferences
                  await prefs.remove('selectedPackageType_$userId');
                  await prefs.remove('selectedPackageName_$userId');
                  await prefs.remove('selectedPackageQty_$userId');

                  print("🔄 Package selection cleared as cart quantity is zero.");
                }
              });


              return Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextFormField(
                      hintText: 'Date',
                      enabled: false,
                      value: profile?.dob ?? "",
                    ),
                    AppTheme.verticalSpacing(),
                    CustomTextFormField(
                      hintText: 'Distributor ID',
                      enabled: false,
                      value: profile?.username ?? "",
                    ),
                    AppTheme.verticalSpacing(),
                    CustomTextFormField(
                      hintText: 'Distributor Name',
                      enabled: false,
                      value: profile?.distname ?? "",
                    ),
                    AppTheme.verticalSpacing(),
                    CustomDropDownButton(
                      items: ['COMPANY', 'FRANCHISE'],
                      label: 'Purchase From',
                      initialSelection: selectedPurchaseFrom,
                      enabled: !isButtonDisabled,
                      onSelect: (val) async {
                        setState(() {
                          isFranchiseSelected = (val == 'FRANCHISE');
                          selectedPurchaseFrom = val;
                        });

                        final prefs = await SharedPreferences.getInstance();
                        if (val == 'COMPANY') {
                          await _savePreference('purchaseFrom', '10001'); // Use the consistent key
                          // Clear franchise selection if switching from FRANCHISE to COMPANY
                          if (selectedFranchise != null) {
                            setState(() {
                              selectedFranchise = null;
                            });
                            // Also clear from prefs if needed
                            final userId = await cache.getUserId();
                            await prefs.remove('selectedFranchise_$userId'); // Assuming franchise is user-specific
                          }
                        } else {
                          await _savePreference('purchaseFrom', val); // Use the consistent key
                          await fetchFranchiseList();
                        }
                      },
                    ),
                    AppTheme.verticalSpacing(),
                    if (isFranchiseSelected)
                      FormField<String>(
                        validator: (value) {
                          if (selectedFranchise == null ||
                              selectedFranchise!.isEmpty) {
                            return 'Please select a Franchise';
                          }
                          return null;
                        },
                        builder: (FormFieldState<String> state) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomDropDownButton(
                                items: distributorProvider
                                    .getQuickBuyFranchiseModel
                                    .map((e) => e.iloName)
                                    .toList(),
                                label: "Select Franchise",
                                initialSelection: distributorProvider
                                    .getQuickBuyFranchiseModel
                                    .any((e) =>
                                e.iloName == selectedFranchise)
                                    ? selectedFranchise
                                    : null,
                                enabled: !isButtonDisabled,
                                onSelect: (val) async {
                                  setState(() => selectedFranchise = val);
                                  // Assuming _savePreference handles userId implicitly or you pass it
                                  await _savePreference(
                                      'selectedFranchise', val); // Use a user-specific key for franchise if applicable

                                  distributorProvider.currentFranchiseType =
                                      val;

                                  String iloCode = distributorProvider
                                      .getQuickBuyFranchiseModel
                                      .firstWhere((e) => e.iloName == val)
                                      .iloCode
                                      .toInt()
                                      .toString();

                                  // savePurchaseFromPreference likely handles the 'purchaseFrom' key
                                  await savePurchaseFromPreference(iloCode);

                                  final prefs =
                                  await SharedPreferences.getInstance();
                                  final userId = await cache.getUserId();
                                  await prefs.setString('selectedFranchise_$userId', val); // Corrected key

                                  state.didChange(
                                      val); // ✅ Very important for validation
                                },
                              ),
                              if (state.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Text(
                                    state.errorText!,
                                    style: TextStyle(
                                        color: Colors.red, fontSize: 12),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    AppTheme.verticalSpacing(),


                    FormField<String>(
                      key: ValueKey(selectedSaleType),
                      validator: (value) {
                        if (selectedSaleType == null || selectedSaleType == 'Select Sale Type') {
                          return 'Please select a Sale Type';
                        }
                        return null;
                      },
                      builder: (FormFieldState<String> state) {
                        final dropdownItems = [
                          'Select Sale Type',
                          ...orderView.map((e) => e.name),
                        ];

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomDropDownButton(
                              key: ValueKey(orderView.length.toString() + (selectedSaleType ?? '')),
                              items: dropdownItems,
                              label: "Sale Type",
                              initialSelection: selectedSaleType ?? 'Select Sale Type', // ✅ Fix: use saved value
                              enabled: !isButtonDisabled,
                              onSelect: (val) async {
                                final prefs = await SharedPreferences.getInstance();
                                final userId = await cache.getUserId();

                                // Clear package selection if cart is empty
                                if (shoppingProvider.cartTotalQty == 0) {
                                  setState(() {
                                    selectedPackageName = null;
                                    selectedPackageType = null;
                                    selectedPackageQty = null;
                                  });

                                  await prefs.remove('selectedPackageType_$userId');
                                  await prefs.remove('selectedPackageName_$userId');
                                  await prefs.remove('selectedPackageQty_$userId');
                                }

                                await Future.delayed(const Duration(milliseconds: 200));

                                final selectedSale = orderView.firstWhere(
                                      (e) => e.name == val,
                                  orElse: () => GetOrderViewSaleTypeModel(name: '', saleType: 0),
                                );

                                await prefs.setString('saleTypeIdQuickBuy_$userId', selectedSale.saleType.toString());
                                await prefs.setString('saleTypeName_$userId', selectedSale.name);
                                await saveSaleTypePreferenceQuickBuy(selectedSale.saleType.toString());
                                await context.read<DistributorProvider>().fetchPackageListQuickBuy();

                                setState(() {
                                  selectedSaleType = val;
                                });

                                state.didChange(val);
                              },
                            ),
                            if (state.hasError)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  state.errorText!,
                                  style: const TextStyle(color: Colors.red, fontSize: 12),
                                ),
                              ),
                          ],
                        );
                      },
                    ),

                    AppTheme.verticalSpacing(),

                    FormField<String>(
                      key: ValueKey(selectedPackageName ??
                          ''), // 🔁 Force FormField rebuild when package changes
                      builder: (FormFieldState<String> state) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomDropDownButton(
                              key: ValueKey(packageView.length.toString() +
                                  (selectedPackageName ??
                                      '')), // ✅ Rebuilds when package list or selection changes
                              items: packageView.isNotEmpty
                                  ? packageView
                                  .map((e) => e.packageName)
                                  .toList()
                                  : ['Select Package'],
                              label: "Package",

                              initialSelection: packageView.any((e) =>
                              e.packageName == selectedPackageName)
                                  ? selectedPackageName
                                  : null,
                              enabled: selectedSaleType != null &&
                                  selectedSaleType != 'Select Sale Type' &&
                                  !isButtonDisabled, // `isButtonDisabled` correctly controls enabled state
                              onSelect: (val) async {
                                final parentContext = context;

                                if (shoppingProvider.cartTotalQty > 0) {
                                  print("Attempted to select package when cart has items. Selection ignored.");
                                  return; // Prevent selection if cart has items
                                }

                                // If cart is empty, update the local state for immediate UI feedback.
                                setState(() => selectedPackageName = val);


                                final selectedPackage = packageView.firstWhere((e) => e.packageName == val);
                                final quantityController = TextEditingController(text: "1");

                                await showDialog(
                                  context: parentContext,
                                  builder: (dialogContext) {
                                    return AlertDialog(
                                      title: const Text("ADD PACKAGE QTY"),
                                      content: Row(
                                        children: [
                                          const Text("Enter Quantity: "),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: TextField(
                                              controller: quantityController,
                                              keyboardType: TextInputType.number,
                                              decoration: const InputDecoration(
                                                border: OutlineInputBorder(),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {

                                            if (mounted) { // Ensure the main screen widget is still active
                                              if (shoppingProvider.cartTotalQty == 0) {
                                                setState(() {
                                                  selectedPackageName = null;
                                                  selectedPackageType = null;
                                                  selectedPackageQty = null;
                                                });
                                                if (state.context.mounted) {
                                                  state.didChange(null);
                                                }
                                              }
                                            }
                                            Navigator.pop(dialogContext);
                                          },
                                          child: const Text("Cancel"),
                                        ),
                                        ElevatedButton(
                                          onPressed: () async {
                                            int quantity = int.tryParse(quantityController.text) ?? 1;
                                            Navigator.pop(dialogContext);

                                            final shoppingProvider = parentContext.read<ShoppingProvider>();
                                            final response = await shoppingProvider.updateCartItemPackageQuickBuyQty(
                                              parentContext,
                                              selectedPackageType: selectedPackage.packageId.toString(),
                                              selectedPackageQty: quantity,
                                            );

                                            final prefs = await SharedPreferences.getInstance();
                                            final userId = await cache.getUserId();

                                            if (response.statusCode == 200) {
                                              await prefs.setString(
                                                  'selectedPackageType_$userId',
                                                  selectedPackage.packageId.toString());
                                              await prefs.setString(
                                                  'selectedPackageName_$userId',
                                                  selectedPackage.packageName);
                                              await prefs.setInt(
                                                  'selectedPackageQty_$userId',
                                                  quantity);
                                              await shoppingProvider.getCartItems();


                                              await parentContext
                                                  .read<DistributorProvider>()
                                                  .fetchPackageListQuickBuy();

                                              setState(() {
                                                selectedPackageName = selectedPackage.packageName;
                                                selectedPackageType = selectedPackage.packageId.toString();
                                                selectedPackageQty = quantity;
                                              });
                                              state.didChange(selectedPackage.packageName);

                                            } else {
                                              print("Package add failed ❌");
                                              // If adding fails, remove from prefs and clear local state
                                              await prefs.remove('selectedPackageType_$userId');
                                              await prefs.remove('selectedPackageName_$userId');
                                              await prefs.remove('selectedPackageQty_$userId');

                                              setState(() {
                                                selectedPackageName = null;
                                                selectedPackageType = null;
                                                selectedPackageQty = null;
                                              });
                                              state.didChange(null);
                                            }
                                            // Always re-validate the form field after an action that might change its state
                                            // _formKey.currentState?.validate();
                                          },
                                          child: const Text("Add"),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                    AppTheme.verticalSpacing(mul: 3),
                    CustomElevatedBtn(
                      onPressed: () async {
                        bool showCartDialog = shoppingProvider.cartModel.any(
                                (item) =>
                            item.qty > 0 && item.ordertype != "SINGLE");
                        if (showCartDialog) {
                          Future.delayed(Duration.zero, () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text("Cart Not Empty"),
                                content: Text(
                                    "⚠ Please remove cart items first from the Group Order screen."),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text("OK"),
                                  ),
                                ],
                              ),
                            );
                          });
                          return; // 🛑 Stop further execution
                        }
                        if (formKey.currentState!.validate()) {
                          await shoppingProvider.getCartItems();
                          await shoppingProvider.fetchCartStockCheck(context);

                          // 🔁 Update cart quantity from fetched data
                          int totalQty = shoppingProvider.cartProducts
                              .fold(0, (sum, item) => sum + item.quantity);
                          shoppingProvider
                              .updateCartQty(totalQty); // <-- ✅ Important call

                          bool isStockValid = true;
                          for (var item in shoppingProvider.cartProducts) {
                            if (!shoppingProvider.isStockAvailable(
                                item.productId, item.quantity)) {
                              isStockValid = false;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        "❌ Insufficient stock for ${item.productId}!")),
                              );
                              break;
                            }
                          }

                          if (!isStockValid) return;

                          final prefs = await SharedPreferences.getInstance();
                          final userId = await cache.getUserId(); // ✅ Get userId here!

                          String? purchaseFrom =
                          prefs.getString('purchaseFrom'); // Assuming this might not be user-specific
                          String? saleTypeIdQuickBuy =
                          prefs.getString('saleTypeIdQuickBuy_$userId'); // ✅ Use userId key
                          String? packageId =
                          prefs.getString('selectedPackageType_$userId'); // ✅ Use userId key

                          context.push(
                            AppPages.searchSectionsQuickBuy,
                            extra: {
                              'purchaseFrom': purchaseFrom ?? "Not Set",
                              'saleTypeIdQuickBuy':
                              saleTypeIdQuickBuy ?? "Not Set",
                              'packageId': packageId ?? "Not Set",
                            },
                          );
                        }
                      },
                      text: 'Next',
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );  }
}
