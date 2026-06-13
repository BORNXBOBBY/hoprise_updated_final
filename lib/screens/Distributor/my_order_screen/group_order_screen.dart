import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../constants/api_urls.dart';
import '../../../constants/app_cache.dart';
import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../providers/shopping_provider.dart';
import '../../../routing/app_pages.dart';
import '../../../services/app_services.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/date_picker.dart';
import '../../../widgets/textfield.dart';

class GroupOrderScreen extends StatefulWidget {
  const GroupOrderScreen({super.key});

  @override
  State<GroupOrderScreen> createState() => _GroupOrderScreenState();
}

class _GroupOrderScreenState extends State<GroupOrderScreen> {
  final formKey = GlobalKey<FormState>();
  TextEditingController teamIdController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  bool isLoading = false;
  String? selectedPurchaseFrom;
  String? selectedSaleType;
  String? selectedPackageName;
  String? selectedPackageType;
  bool shouldShowPopup = false;
  final _apiClient = APIService.ApiClient();
  Timer? _cartTimer;
  bool allowSave = true;
  Timer? _saleTypeRefreshTimer;
  bool _isRefreshingSaleType = false;
  final AppCache cache = AppCache();



  // @override
  // void initState() {
  //   super.initState();
  //
  //   Future.microtask(() async {
  //     if (!mounted) return;
  //
  //     final shoppingProvider =
  //     Provider.of<ShoppingProvider>(context, listen: false);
  //     final distributorProvider =
  //     Provider.of<DistributorProvider>(context, listen: false);
  //     final userId = await cache.getUserId();
  //     final prefs = await SharedPreferences.getInstance();
  //
  //     await distributorProvider.fetchMySelfDetails();
  //     await shoppingProvider.restoreCartFromPrefs();
  //     await shoppingProvider.getCartItemsGroupOrder();
  //     bool isCartEmpty = shoppingProvider.cartTotalQty == 0;
  //     if (isCartEmpty) {
  //       await prefs.remove('saleTypeId_$userId');
  //       await prefs.remove('saleTypeName_$userId');
  //       setState(() {
  //         selectedSaleType = null;
  //       });
  //     } else {
  //       // 🟢 Restore saved saleType
  //       selectedSaleType = prefs.getString('saleTypeName_$userId');
  //     }
  //     // Safe periodic timer with context access
  //     _cartTimer = Timer.periodic(Duration(seconds: 2), (_) {
  //       if (mounted) {
  //         context.read<ShoppingProvider>().getCartItemsGroupOrder();
  //       }
  //     });
  //
  //     // SetState timer
  //     _cartTimer = Timer.periodic(Duration(seconds: 1), (_) {
  //       if (mounted) setState(() {});
  //     });
  //
  //     // Show dialog if non-GRP items exist
  //     bool showCartDialog =
  //     shoppingProvider.cartModel.any((item) => item.ordertype != "GRP");
  //     if (showCartDialog && mounted) {
  //       Future.delayed(Duration.zero, () {
  //         if (!mounted) return;
  //         showDialog(
  //           context: context,
  //           builder: (context) => AlertDialog(
  //             title: Text("Cart Not Empty"),
  //             content: Text(
  //                 "⚠ Please remove cart items first from the Quick Buy screen."),
  //             actions: [
  //               TextButton(
  //                   onPressed: () => Navigator.pop(context), child: Text("OK")),
  //             ],
  //           ),
  //         );
  //       });
  //     }
  //   });
  //
  //   final distributorProvider =
  //   Provider.of<DistributorProvider>(context, listen: false);
  //   distributorProvider.fetchOrderViewSaleTypeGroupOrder();
  //   distributorProvider.fetchPackageList();
  //   distributorProvider.fetchProductList();
  //
  //   Provider.of<ShoppingProvider>(context, listen: false)
  //       .fetchCartStockCheck(context);
  //
  //   loadSaleTypePreference();
  //   loadSavedPreferences();
  //   loadSelectedPackage();
  //   // _loadSelectedPackage();
  //   loadSavedDropdownValues(context);
  //   selectedSaleType = 'Repurchase Sale';
  //   _loadSavedTeamData();
  //
  //   // SaleType refresh timer
  //   _saleTypeRefreshTimer = Timer.periodic(Duration(seconds: 2), (_) async {
  //     if (!mounted || _isRefreshingSaleType) return;
  //
  //     final shoppingProvider =
  //     Provider.of<ShoppingProvider>(context, listen: false);
  //     final distributorProvider =
  //     Provider.of<DistributorProvider>(context, listen: false);
  //
  //     if (shoppingProvider.cartTotalQty > 0) return;
  //
  //     _isRefreshingSaleType = true;
  //
  //     await distributorProvider.fetchOrderViewSaleTypeGroupOrder();
  //     if (mounted) {
  //       setState(() {
  //         orderView = distributorProvider.getOrderViewSaleTypeModel;
  //       });
  //     }
  //
  //     _isRefreshingSaleType = false;
  //   });
  // }
  @override
  void initState() {
    super.initState();

    // ⚙️ Step 1: Preload data after first build
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      final distributorProvider = Provider.of<DistributorProvider>(context, listen: false);
      final shoppingProvider = Provider.of<ShoppingProvider>(context, listen: false);
      final userId = await cache.getUserId();
      final prefs = await SharedPreferences.getInstance();

      await distributorProvider.fetchMySelfDetails();
      await distributorProvider.fetchPackageList();
      await distributorProvider.fetchProductList();

      await shoppingProvider.restoreCartFromPrefs();
      await shoppingProvider.getCartItemsGroupOrder();
      shoppingProvider.fetchCartStockCheck(context);
      bool isCartEmpty = shoppingProvider.cartTotalQty == 0;
      if (isCartEmpty) {
        await prefs.remove('saleTypeId_$userId');
        await prefs.remove('saleTypeName_$userId');
        setState(() {
          selectedSaleType = null;
        });
      } else {
        // 🟢 Restore saved saleType
        selectedSaleType = prefs.getString('saleTypeName_$userId');
      }
      final hasQuickBuyItems = shoppingProvider.cartModel.any((item) => item.ordertype != "GRP");

      // 🔁 Load sale types and saved selection
      await shoppingProvider.fetchOrderViewSaleTypeGroupOrder(context);
      final fetchedOrderView = distributorProvider.getOrderViewSaleTypeModel;

      final saleTypeId = prefs.getString('saleTypeId_$userId');
      final saleTypeName = prefs.getString('saleTypeName_$userId');

      String? finalSaleTypeName = saleTypeName;

      if ((saleTypeName == null || saleTypeName.isEmpty) && saleTypeId != null) {
        final match = fetchedOrderView.firstWhere(
              (e) => e.saleType.toString() == saleTypeId,
          orElse: () => GetOrderViewSaleTypeModel(name: '', saleType: 0),
        );
        finalSaleTypeName = match.name.isNotEmpty ? match.name : null;

        if (finalSaleTypeName != null) {
          await prefs.setString('saleTypeName_$userId', finalSaleTypeName);
        }
      }

      if (!mounted) return;

      setState(() {
        orderView = fetchedOrderView;
        selectedSaleType = finalSaleTypeName ?? 'Select Sale Type';
      });

      // if (hasQuickBuyItems) {
      //   showDialog(
      //     context: context,
      //     builder: (_) => AlertDialog(
      //       title: Text("Cart Alert"),
      //       content: Text("⚠ Please clear your Quick Buy cart before proceeding."),
      //       actions: [
      //         TextButton(
      //           onPressed: () => Navigator.pop(context),
      //           child: Text("OK"),
      //         ),
      //       ],
      //     ),
      //   );
      // }
      bool showCartDialog = shoppingProvider.cartModel
          .any((item) => item.ordertype != "GRP");
      if (showCartDialog) {
        Future.delayed(Duration.zero, () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text("Cart Not Empty"),
              content: Text("⚠ Please remove cart items first from the Quick Buy screen."),
              actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text("OK"))],
            ),
          );
        });
      }
      // 🔁 Cart refresh every 2 seconds
      _cartTimer = Timer.periodic(Duration(seconds: 2), (_) {
        if (!mounted) return;
        context.read<ShoppingProvider>().getCartItemsGroupOrder();
      });
    });

    // 🔄 Load other values
    loadSavedPreferences();
    loadSelectedPackage();
    loadSavedDropdownValues(context);
    _loadSavedTeamData();

    // 🔄 Sale type auto-refresh
    _saleTypeRefreshTimer = Timer.periodic(Duration(seconds: 2), (_) async {
      if (!mounted || _isRefreshingSaleType) return;

      final distributorProvider = Provider.of<DistributorProvider>(context, listen: false);
      final shoppingProvider = Provider.of<ShoppingProvider>(context, listen: false);

      if (shoppingProvider.cartTotalQty > 0) return;

      _isRefreshingSaleType = true;

      await distributorProvider.fetchOrderViewSaleTypeGroupOrder();

      if (!mounted) return;

      setState(() {
        orderView = distributorProvider.getOrderViewSaleTypeModel;
      });

      _isRefreshingSaleType = false;
    });
  }





  List<GetOrderViewSaleTypeModel> orderView = [];

  Future<void> _loadSelectedPackage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedPackage = prefs.getString('selectedPackageName');

    if (savedPackage != null && mounted) {
      setState(() {
        selectedPackageName = savedPackage;
      });
    }
  }

  Future<void> loadSavedPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    String? storedPurchaseFrom = prefs.getString('purchaseFromDropdown');

    setState(() {
      selectedPurchaseFrom = storedPurchaseFrom ?? 'COMPANY';

      selectedSaleType = prefs.getString('saleTypeName') ??
          prefs.getString('saleTypeId') ??
          'Select Sale Type';

      selectedPackageName =
          prefs.getString('selectedPackageName') ?? 'Select Package';

      selectedPackageType = prefs.getInt('selectedPackageType')?.toString() ??
          prefs.getString('packageId') ??
          'Select Package Type';
    });

    print("🔹 Restored Values - "
        "PurchaseFrom: $selectedPurchaseFrom, "
        "SaleType: $selectedSaleType, "
        "PackageName: $selectedPackageName, "
        "PackageType: $selectedPackageType");
  }


  Future<void> savePreference(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<void> saveIntPreference(String key, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(key, value);
  }

  Future<void> savePurchaseFromPreference(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('purchaseFrom', value);
    print("✅ Saved Purchase From: $value");
  }

  Future<void> loadSaleTypePreference() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // selectedSaleType = prefs.getString('saleTypeName') ?? 'Select Sale Type';
      selectedSaleType = prefs.getString('saleTypeId') ?? 'Select Sale Type';
    });
    print("🔹 Loaded Sale Type: $selectedSaleType");
  }

  // Future<void> saveSaleTypePreference(String saleTypeId) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString('saleTypeId', saleTypeId);
  //   print("✅ Saved Sale Type ID: $saleTypeId");
  // }
  Future<void> saveSaleTypePreference(
      String saleTypeId, String saleTypeName) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId(); // ✅ Get userId

    // 🔐 Save with user-specific keys
    await prefs.setString('saleTypeId_$userId', saleTypeId);
    await prefs.setString('saleTypeName_$userId', saleTypeName);

    // 🗃️ Also save with generic keys
    await prefs.setString('saleTypeId', saleTypeId);
    await prefs.setString('saleTypeName', saleTypeName);

    print("✅ Saved Sale Type:");
    print("   ➤ For userId ($userId): $saleTypeId - $saleTypeName");
    print(
        "   ➤ Generic keys        : ${prefs.getString('saleTypeId')} - ${prefs.getString('saleTypeName')}");
  }

  Future<String?> getPurchaseFromPreference() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('purchaseFrom');
  }

  Future<void> _savePreference(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<void> saveSelectedPackage(
      int packageId, String packageName, int quantity) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId(); // ✅ Get userId

    // 🔐 Save with userId-specific keys
    await prefs.setInt('selectedPackageType_$userId', packageId);
    await prefs.setString('selectedPackageName_$userId', packageName);
    await prefs.setInt('selectedPackageQty_$userId', quantity); // ✅ Ensure quantity is saved here too!


    print(
        "✅ Saved Package for $userId: $packageName (ID: $packageId, Qty: $quantity)");
  }
  // Future<void> saveSelectedPackage(int packageId, String packageName) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setInt('selectedPackageType', packageId); // ✅ Storing as int
  //   await prefs.setString('selectedPackageName', packageName);
  //   print("✅ Saved Package: $packageName (ID: $packageId)");
  // }
  ///
//   Future<Map<String, String>> getSelectedPackage() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     final userId = await cache.getUserId();
//
//     return {
//       'packageId': prefs.getInt('selectedPackageType_$userId')?.toString() ?? '',
//       'packageName': prefs.getString('selectedPackageName_$userId') ?? '',
//     };
//   }

// ✅ RECOMMENDED UPDATE for getSelectedPackage if it needs to match saved data
  Future<Map<String, String>> getSelectedPackage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId(); // Get userId here as well

    return {
      'packageId': prefs.getString('selectedPackageType_$userId')?.toString() ?? '',
      'packageName': prefs.getString('selectedPackageName_$userId') ?? '',
    };
  }
  int? selectedPackageQty; // Change from String? to int?

  ///
  Future<void> loadSelectedPackage() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = await cache.getUserId();

    if (!mounted) return; // Ensure widget is still mounted before calling setState

    setState(() {
      selectedPackageType = prefs.getInt('selectedPackageType_$userId')?.toString();
      selectedPackageName = prefs.getString('selectedPackageName_$userId');
      // FIX: Assign int? directly to an int? variable
      selectedPackageQty = prefs.getInt('selectedPackageQty_$userId'); // Load quantity as int?
    });

    print(
        "🔹 Loaded Package for Group order $userId: $selectedPackageName (ID: $selectedPackageType, Qty: $selectedPackageQty)");
  }
  // Future<void> loadSelectedPackage() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   setState(() {
  //     selectedPackageType = prefs
  //         .getInt('selectedPackageType')
  //         ?.toString(); // ✅ Correcting retrieval
  //     selectedPackageName = prefs.getString('selectedPackageName');
  //   });
  //   print("🔹 Loaded Package: $selectedPackageName (ID: $selectedPackageType)");
  // }

  // Future<void> loadSavedDropdownValues(BuildContext context) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final savedPurchaseFrom = prefs.getString('purchaseFromDropdown');
  //
  //   if (savedPurchaseFrom != null) {
  //     setState(() {
  //       selectedPurchaseFrom = savedPurchaseFrom;
  //     });
  //
  //     // Always save default depo_code for COMPANY
  //     await _savePreference('purchaseFrom', '10001');
  //   }
  // }
  Future<void> loadSavedDropdownValues(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final savedPurchaseFrom = prefs.getString('purchaseFromDropdown');

    if (savedPurchaseFrom != null) {
      setState(() {
        selectedPurchaseFrom = savedPurchaseFrom;
      });

      // Always save default depo_code for COMPANY
      await _savePreference('purchaseFrom', '10001');
    }

    // ✅ Load selectedSaleType from SharedPreferences
    final userId = await cache.getUserId();
    final savedSaleTypeName = prefs.getString('saleTypeName_$userId');

    if (savedSaleTypeName != null && savedSaleTypeName.isNotEmpty) {
      setState(() {
        selectedSaleType = savedSaleTypeName;
      });
    }
  }


  // Future<void> fetchAndSetName(String username) async {
  //   final distributorProvider = Provider.of<DistributorProvider>(context, listen: false);
  //   final prefs = await SharedPreferences.getInstance();
  //
  //   // 🔁 Fetch for the entered username first
  //   await distributorProvider.fetchDistnodata(userId: username);
  //
  //   if (distributorProvider.getdistno.isNotEmpty) {
  //     String distname = distributorProvider.getdistno.first.distname ?? '';
  //     String distno = distributorProvider.getdistno.first.distno ?? '';
  //
  //     nameController.text = distname;
  //
  //     // ✅ Load saved lists
  //     List<String> teamIdList = prefs.getStringList('savedTeamIds') ?? [];
  //     List<String> teamNameList = prefs.getStringList('savedTeamNames') ?? [];
  //     List<String> teamDistnoList = prefs.getStringList('savedTeamDistnos') ?? [];
  //
  //     print("👥 Saved team IDs: $teamIdList");
  //
  //     // ✅ Add new user if not already saved
  //     if (!teamIdList.contains(username)) {
  //       teamIdList.add(username);
  //       teamNameList.add(distname);
  //       teamDistnoList.add(distno);
  //
  //       await prefs.setStringList('savedTeamIds', teamIdList);
  //       await prefs.setStringList('savedTeamNames', teamNameList);
  //       await prefs.setStringList('savedTeamDistnos', teamDistnoList);
  //
  //       print("✅ New user saved: $username, distno: $distno");
  //     }
  //
  //     // ✅ Overwrite latest temp values
  //     await prefs.setString('savedTeamId', username);
  //     await prefs.setString('savedTeamName', distname);
  //     await prefs.setString('savedDistno', distno);
  //   } else {
  //     nameController.text = '';
  //     await prefs.remove('savedTeamId');
  //     await prefs.remove('savedTeamName');
  //     await prefs.remove('savedDistno');
  //   }
  //
  //   // 🔁 After handling current user, update all distnos again
  //   List<String> updatedDistnos = [];
  //
  //   for (String teamId in prefs.getStringList('savedTeamIds') ?? []) {
  //     await distributorProvider.fetchDistnodata(userId: teamId);
  //
  //     if (distributorProvider.getdistno.isNotEmpty) {
  //       String fetchedDistno = distributorProvider.getdistno.first.distno ?? '';
  //       updatedDistnos.add(fetchedDistno);
  //       print("🔄 Updated distno for $teamId: $fetchedDistno");
  //     } else {
  //       updatedDistnos.add('');
  //       print("⚠️ No distno found for $teamId");
  //     }
  //   }
  //
  //   // ✅ Save final updated distnos list
  //   await prefs.setStringList('savedTeamDistnos', updatedDistnos);
  //   print("✅ Final Distnos List Saved: $updatedDistnos");
  // }

  Future<void> fetchAndSetName(BuildContext context, String username) async {
    final distributorProvider =
    Provider.of<DistributorProvider>(context, listen: false);
    final prefs = await SharedPreferences.getInstance();

    await distributorProvider.fetchDistnodata(userId: username);

    if (distributorProvider.getdistno.isNotEmpty) {
      String distname = distributorProvider.getdistno.first.distname ?? '';
      String distno = distributorProvider.getdistno.first.distno ?? '';

      nameController.text = distname;

      List<String> teamIdList = prefs.getStringList('savedTeamIds') ?? [];
      List<String> teamNameList = prefs.getStringList('savedTeamNames') ?? [];
      List<String> teamDistnoList =
          prefs.getStringList('savedTeamDistnos') ?? [];

      if (!teamIdList.contains(username)) {
        teamIdList.add(username);
        teamNameList.add(distname);
        teamDistnoList.add(distno);

        await prefs.setStringList('savedTeamIds', teamIdList);
        await prefs.setStringList('savedTeamNames', teamNameList);
        await prefs.setStringList('savedTeamDistnos', teamDistnoList);
      }

      // ✅ Save latest selected user info
      await prefs.setString('savedTeamId', username);
      await prefs.setString('savedTeamName', distname);
      await prefs.setString('currentTeamDistno', distno); // << this is critical
    } else {
      nameController.text = '';
      await prefs.remove('savedTeamId');
      await prefs.remove('savedTeamName');
      await prefs.remove('currentTeamDistno');
    }
  }

  void _loadSavedTeamData() async {
    final prefs = await SharedPreferences.getInstance();
    String? savedTeamId = prefs.getString('savedTeamId');
    String? savedName = prefs.getString('savedTeamName');

    if (savedTeamId != null) teamIdController.text = savedTeamId;
    if (savedName != null) nameController.text = savedName;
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
          "PLACE GROUP ORDER",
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
                            (item) => item.qty > 0 && item.ordertype != "GRP",
                      );

                      if (showCartDialog) {
                        Future.delayed(Duration.zero, () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text("Cart Not Empty"),
                              content: Text(
                                "⚠ Please remove cart items first from the Quick Buy screen.",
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
                      await context.pushNamed(AppPages.cartScreenGroupOrder);
                      context.read<ShoppingProvider>().getCartItemsGroupOrder();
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

                    selectedSaleType = null;

                    selectedPackageType = null;

                    selectedPackageQty = null;

                  });



// Clear SharedPreferences

                  await prefs.remove('saleTypeId_$userId');

                  await prefs.remove('saleTypeName_$userId');

                  await prefs.remove('selectedPackageQty_$userId');



                  print("🔄 Package selection cleared as cart quantity is zero.");

                }

              });              return Form(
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

                    // Purchase From Dropdown
                    CustomDropDownButton(
                      items: ['COMPANY'],
                      label: 'Purchase From',
                      initialSelection: selectedPurchaseFrom,
                      enabled: !isButtonDisabled,
                      onSelect: (val) async {
                        setState(() {
                          selectedPurchaseFrom = val;
                        });

                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setString('purchaseFromDropdown', val);

                        if (val == 'COMPANY') {
                          await prefs.setString('purchaseFrom', '10001');
                          await _savePreference('purchaseFrom', '10001');
                        } else {
                          await prefs.setString('purchaseFrom', val);
                          await _savePreference('purchaseFrom', val);
                        }
                      },
                    ),
                    AppTheme.verticalSpacing(),
                    CustomTextFormField(
                      hintText: 'Enter Self/Team ID',
                      controller: teamIdController,

                      onChanged: (val) async {
                        if (val.length >= 4) {
                          await fetchAndSetName(context, val);

                          await shoppingProvider.fetchOrderViewSaleTypeGroupOrder(context, currentlySelectedSaleTypeName: selectedSaleType);
                          final updatedSaleTypes = shoppingProvider.getOrderViewSaleTypeModel;

                          setState(() {
                            orderView = updatedSaleTypes;
                          });

                          bool hasJoiningForNewTeam = updatedSaleTypes.any((e) => e.name.toLowerCase().contains('joining'));

                          if (selectedSaleType?.toLowerCase().contains('joining') == true && !hasJoiningForNewTeam) {

                          } else {
                            final prefs = await SharedPreferences.getInstance();
                            final userId = await cache.getUserId();
                            final cartQty = context.read<ShoppingProvider>().cartTotalQty;

                            if (cartQty == 0) {
                              if (selectedSaleType == null && updatedSaleTypes.length == 1) {
                                final autoSale = updatedSaleTypes.first;

                                setState(() {
                                  selectedSaleType = autoSale.name;
                                });

                                await prefs.setString('saleTypeId_$userId', autoSale.saleType.toString());
                                await prefs.setString('saleTypeName_$userId', autoSale.name);
                                await saveSaleTypePreference(autoSale.saleType.toString(), autoSale.name);

                                print("✅ Auto-selected Sale Type: ${autoSale.name}");
                              }
                            }
                          }
                        } else {
                          nameController.text = '';
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.remove('savedTeamId');
                          await prefs.remove('savedTeamName');
                          await prefs.remove('currentTeamDistno');

                          setState(() {
                            orderView = [];
                            // selectedPackageName = null; // ❌ removed
                          });

                          await shoppingProvider.fetchOrderViewSaleTypeGroupOrder(context);
                        }
                      },

                      validator: (val) => val!.isEmpty ? 'Enter value' : null,
                    ),
                    AppTheme.verticalSpacing(),
                    CustomTextFormField(
                      hintText: 'Name',
                      controller: nameController,
                      enabled: false,
                      validator: (val) {
                        if (val!.isEmpty) return 'Name not found';
                        return null;
                      },
                    ),
                    AppTheme.verticalSpacing(),
                    FormField<String>(
                      key: const ValueKey('saleTypeField'),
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
                              key: const ValueKey('saleTypeDropdown'),
                              items: dropdownItems,
                              label: "Sale Type",
                              initialSelection: selectedSaleType ?? 'Select Sale Type',
                              enabled: !isButtonDisabled,
                              onSelect: (val) async {
                                final userId = await cache.getUserId();
                                final selectedSale = orderView.firstWhere(
                                      (e) => e.name == val,
                                  orElse: () => GetOrderViewSaleTypeModel(name: val, saleType: 0),
                                );

                                final prefs = await SharedPreferences.getInstance();
                                await prefs.setString('saleTypeId_$userId', selectedSale.saleType.toString());
                                await prefs.setString('saleTypeName_$userId', selectedSale.name);

                                await saveSaleTypePreference(
                                  selectedSale.saleType.toString(),
                                  selectedSale.name,
                                );

                                if (mounted) {
                                  setState(() {
                                    selectedSaleType = selectedSale.name;
                                  });
                                }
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
                    AppTheme.verticalSpacing(mul: 3),
                    CustomElevatedBtn(
                      onPressed: () async {
                        final prefs = await SharedPreferences.getInstance();

                        bool showCartDialog = shoppingProvider.cartModel.any(
                              (item) => item.qty > 0 && item.ordertype != "GRP",
                        );

                        if (showCartDialog) {
                          await showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text("Cart Not Empty"),
                              content: Text("⚠ Please remove cart items first from the Quick Buy screen."),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text("OK"),
                                ),
                              ],
                            ),
                          );
                          return;
                        }

                        if (!formKey.currentState!.validate()) return;

                        await shoppingProvider.fetchOrderViewSaleTypeGroupOrder(context);
                        final updatedSaleTypes = shoppingProvider.getOrderViewSaleTypeModel;

                        bool hasJoiningForCurrentTeam = updatedSaleTypes.any((e) => e.name.toLowerCase().contains('joining'));

                        // if (selectedSaleType?.toLowerCase().contains('joining') == true && !hasJoiningForCurrentTeam) {
                        //   await showDialog(
                        //     context: context,
                        //     builder: (ctx) => AlertDialog(
                        //       title: Text('Invalid Sale Type'),
                        //       content: Text(
                        //         'Selected sale type is "Joining", but this Team ID does not support it. Please select another Team ID or change the sale type.',
                        //       ),
                        //       actions: [
                        //         TextButton(
                        //           onPressed: () => Navigator.pop(ctx),
                        //           child: Text('OK'),
                        //         ),
                        //       ],
                        //     ),
                        //   );
                        //   return;
                        // }
                        if (selectedSaleType?.toLowerCase().contains('joining') == true && !hasJoiningForCurrentTeam) {
                          await showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: Text('Invalid Sale Type'),
                              content: Text(
                                'Selected sale type is "Joining", but this Team ID does not support it. Please select another Team ID or change the sale type.',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  child: Text('OK'),
                                ),
                              ],
                            ),
                          );
                          return; // ❌ Don't clear selectedSaleType
                        }
                        // ✅ Proceed with navigation
                        String currentId = teamIdController.text.trim();
                        String currentName = nameController.text.trim();
                        String currentDistno = prefs.getString('currentTeamDistno') ?? '';

                        List<String> teamIdList = prefs.getStringList('savedTeamIds') ?? [];
                        List<String> teamNameList = prefs.getStringList('savedTeamNames') ?? [];
                        List<String> teamDistnoList = prefs.getStringList('savedTeamDistnos') ?? [];

                        if (!teamIdList.contains(currentId)) {
                          teamIdList.add(currentId);
                          teamNameList.add(currentName);
                          teamDistnoList.add(currentDistno);
                        }

                        await prefs.setStringList('savedTeamIds', teamIdList);
                        await prefs.setStringList('savedTeamNames', teamNameList);
                        await prefs.setStringList('savedTeamDistnos', teamDistnoList);

                        String? saleTypeId = prefs.getString('saleTypeId');
                        String? purchaseFrom = prefs.getString('purchaseFrom');

                        context.push(
                          AppPages.searchSectionsGroupOrder,
                          extra: {
                            'purchaseFrom': purchaseFrom ?? "Not Set",
                            'saleTypeId': saleTypeId ?? "Not Set",
                          },
                        );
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
    );
  }
}
