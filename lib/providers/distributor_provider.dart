import 'dart:convert';
import 'package:hoprise/constants/api_urls.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:typed_data';
import '../constants/api_config_distributor.dart';
import '../constants/app_cache.dart';
import '../model/api_response.dart';
import '../model/order_list_model.dart';
import '../constants/api_services_distributor.dart';
import '../model/user_model.dart';
import '../services/app_services.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import '../widgets/error_utils.dart';

class DistributorProvider with ChangeNotifier {
  String _data = "Initial Data";

  Map<String, int> packageQuantities = {}; // Store package quantities

  void setPackageQuantity(String packageName, int quantity) {
    packageQuantities[packageName] = quantity;
    notifyListeners(); // Notify UI of changes
  }

  int getPackageQuantity(String packageName) {
    return packageQuantities[packageName] ?? 1; // Default to 1
  }

  String get data => _data;

  Future<void> fetchData() async {
    await Future.delayed(Duration(seconds: 2));
    _data = "Updated Data";
    notifyListeners();
  }

  Future<void> refreshData() async {
    await fetchData();
  }

  final DistributorApiService _apiService = DistributorApiService();
  final _apiClient = APIService.ApiClient();
  final AppCache cache = AppCache();
  bool loading = false;
  Map<String, dynamic> idCardData = {};
  DashboardMyDetails? _dashboardMyDetails;

  DashboardMyDetails? get dashboardMyDetails => _dashboardMyDetails;
  String currentBank = "";
  String currentCompanyBank = "";

  String currentpaymentMode = "";
  String currentSaleType = "";
  String currentFranchiseType = "";
  String currentPackageList = "";
  String currentProductList = "";
  String currentNewTicketGrievance = "";
  String currentNewTicketRelated = "";
  bool _isDataFetchedorder = false;

  bool get isDataFetchedorder => _isDataFetchedorder;

  set isDataFetchedorder(bool value) {
    _isDataFetchedorder = value;
    notifyListeners();
  }

  bool _isPurchaseDataFetched = false;

  bool get isPurchaseDataFetched => _isPurchaseDataFetched;

  set isPurchaseDataFetched(bool value) {
    _isPurchaseDataFetched = value;
    notifyListeners();
  }

  bool _isMatchingIncomeDataFetched = false;

  bool get isMatchingIncomeDataFetched => _isMatchingIncomeDataFetched;

  set isMatchingIncomeDataFetched(bool value) {
    _isMatchingIncomeDataFetched = value;
    notifyListeners();
  }

  bool _isSponsorTeamReportFetched = false;

  bool get isSponsorTeamReportFetched => _isSponsorTeamReportFetched;

  set isSponsorTeamReportFetched(bool value) {
    _isSponsorTeamReportFetched = value;
    notifyListeners();
  }

  bool _isMatchingTeamReportFetched = false;

  bool get isMatchingTeamReportFetched => _isMatchingTeamReportFetched;

  set isMatchingTeamReportFetched(bool value) {
    _isMatchingTeamReportFetched = value;
    notifyListeners();
  }

  List<AllBankData> bankList = List.empty(growable: true);

  List<CompanyBankName> companyBankList = List.empty(growable: true);

  List<PaymentMode> _paymentModeList = [];

  List<PaymentMode> get paymentModeList => _paymentModeList;
  List<BankDepositViewModel> bankDepositViewTable = List.empty(growable: true);
  List<AccountSummaryViewTableModel> accountSummaryViewTableModel =
  List.empty(growable: true);
  List<GetOrderViewSaleTypeModel> getOrderViewSaleTypeModel =
  List.empty(growable: true);
  List<QuickBuyFranchiseModel> quickBuyFranchiseModel =
  List.empty(growable: true);
  List<GetPackageListModel> getPackageListModel = List.empty(growable: true);
  List<QuickBuyTableListModel> quickBuyTableListModel =
  List.empty(growable: true);
  List<GetProductListModel> getProductListModel = List.empty(growable: true);
  List<ViewOrderTableModel> viewOrderTableModel = List.empty(growable: true);
  List<GetPayoutModel> getPayoutModel = List.empty(growable: true);
  List<GetPriceUrlModel> getPriceUrlModel = [];
  List<GetPurchaseListTableModel> getPurchaseListTableModel =
  List.empty(growable: true);
  List<GetMatchingIncomeReportlModel> getMatchingIncomeReportlModel =
  List.empty(growable: true);
  List<MatchingIncomePrintShowModel> matchingIncomePrintShowModel =
  List.empty(growable: true);
  List<MentorShipIncentiveShowModel> mentorShipIncentiveShowModel =
  List.empty(growable: true);
  List<MonthlyBusinessPrintShowModel> monthlyBusinessPrintShowModel =
  List.empty(growable: true);
  List<CombinedIncomeStatementPrintModel> combinedIncomeStatementPrintModel =
  List.empty(growable: true);
  List<GetMonthlyCombinedIncomeModel> getMonthlyCombinedIncomeModel =
  List.empty(growable: true);
  List<RepurchaseIncomeModel> repurchaseIncomeModel =
  List.empty(growable: true);
  List<GetRewardIncomeModel> getRewardIncomeModel = List.empty(growable: true);
  List<GetDirectSponsorIdModel> getDirectSponsorIdModel =
  List.empty(growable: true);
  List<DirectIntroducerIdModel> directIntroducerIdModel =
  List.empty(growable: true);
  List<DivaClubMemberModel> divaClubMemberModel = List.empty(growable: true);
  List<GetKycDocumentModel> getKycDocumentModel = List.empty(growable: true);
  List<GrievanceType> grievanceType = List.empty(growable: true);
  List<InfoDetails> infoDetails = List.empty(growable: true);
  List<GstRegistrationModel> gstRegistrationModel = List.empty(growable: true);
  // List<MsgListNotification> msgListNotification = List.empty(growable: true);
  CurrentMonthBusinessStatusModel? currentMonthBusinessStatusModel;
  List<GetUpiFundModel> getUpiFundModel = List.empty(growable: true);
  bool isLoading = false;

  List<RelatedTo> relatedTo = List.empty(growable: true);

  List<GetSponsorTeamReportModel> getSponsorTeamReportModel =
  List.empty(growable: true);
  List<ShoppingVoucherModel> shoppingVoucherModel = List.empty(growable: true);
  List<MeetingViewModel> meetingViewModel = List.empty(growable: true);
  List<MyOffersModel> myOffersModel = List.empty(growable: true);
  List<DownLineAllModel> downLineAllModel = List.empty(growable: true);
  List<IntroducerTeamModel> getintroducerteammodel = List.empty(growable: true);

  List<GetRankCertificateModel> getrankcertificatemodel =
  List.empty(growable: true);

  List<AccountSummaryDetails> accountSummaryDetails = [];
  List<LoyaltyProgramStatus> loyaltyProgramStatus = [];

  set dashboardMyDetails(DashboardMyDetails? value) {
    _dashboardMyDetails = value;
    notifyListeners();
  }

  DateTime? _startingDate;
  DateTime? _endingDate;
  String? _selectedStatus;
  String? _filterBy;

  DateTime? get startingDate => _startingDate;

  DateTime? get endingDate => _endingDate;
  String? get filterBy => _filterBy;

  String? get selectedStatus => _selectedStatus;

  void setStartingDate(DateTime date) {
    _startingDate = date;
    notifyListeners();
  }

  void setEndingDate(DateTime date) {
    _endingDate = date;
    notifyListeners();
  }

  void setSelectedStatus(String status) {
    _selectedStatus = status;
    notifyListeners();
  }

  List<Map<String, dynamic>> accountSummary = [];
  List<Map<String, dynamic>> payoutSummary = [];
  List<Map<String, dynamic>> orderHistory = [];
  Future<void> fetchMySelfDetailsByDistno(String distno) async {
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getMyDetails,
        params: {"distno": distno},
      );

      if (response.statusCode == 200) {
        dashboardMyDetails = DashboardMyDetails.fromJson(response.data);
      }
      notifyListeners();
    } catch (e) {
      print('Failed to fetch self details: $e');
    }
  }

  Future<void> fetchMySelfDetails() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getMyDetails,
        params: {"distno": '$userId'},
      );
      if (response.statusCode == 200) {
        print("✅ API Response (Raw): ${response.data}");

        try {
          final prettyJson = const JsonEncoder.withIndent('  ').convert(response.data);
          print("✅ API Response (Pretty): \n$prettyJson");
        } catch (e) {
          print("⚠️ Failed to pretty print JSON: $e");
        }

        dashboardMyDetails = DashboardMyDetails.fromJson(response.data);
      } else {
        print("❌ API Failed with status code: ${response.statusCode}");
      }

      notifyListeners();
    } catch (e) {
      print('❌ Failed to fetch self details: $e');
    }
  }

  // Future<void> fetchMySelfDetails() async {
  //   var userId = await cache.getUserId();
  //   final url = Uri.parse(
  //       "https://hoperiseapi.hoprise.com/Dashboard/get_distributor_dashboard_info?distno=$userId");
  //
  //   final response = await http.get(
  //     url,
  //     headers: {
  //       "Authorization": "Basic ${base64Encode(utf8.encode('hoperise_apibhl: hoperise$forapibhl'))}",
  //     },
  //   );
  //
  //   if (response.statusCode == 200) {
  //     final data = json.decode(response.body);
  //
  //     // 👇 Console me print karne ke liye
  //     print("🔹 Raw Response: ${response.body}");
  //     print("🔹 Parsed Data: $data");
  //
  //     dashboardMyDetails = DashboardMyDetails.fromJson(data);
  //     notifyListeners();
  //   } else {
  //     print("❌ API Error: ${response.statusCode}, Body: ${response.body}");
  //     throw Exception("Failed to load dashboard details");
  //   }
  // }

  List<PlacementTreeModel> placementTreeModel = [];
  List<DirectTreeModel> directTreeModel  = [];

  String? errorMessage;
  final List<String> _treeNavigationStack = [];
  String? _currentDetailDistno;
  final List<String> _directTreeNavigationStack = [];
  String? get currentDetailDistno => _currentDetailDistno;
  List<String> get treeNavigationStack => _treeNavigationStack;

  Future<void> fetchPlacementTreeData({
    String? userId,
    bool isDetailView = false,
    bool clearStackOnNewRoot = false,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    String? idToFetch;
    if (userId != null && userId.isNotEmpty) {
      idToFetch = userId;
    } else {
      idToFetch = await cache.getUserId();
    }

    if (idToFetch == null || idToFetch.isEmpty) {
      errorMessage = 'User ID is null or empty. Cannot fetch placement tree data.';
      isLoading = false;
      notifyListeners();
      print(errorMessage);
      return;
    }
    if (!isDetailView) { // We are fetching a tree view
      if (clearStackOnNewRoot) {
        _treeNavigationStack.clear(); // Clear existing history
        _treeNavigationStack.add(idToFetch); // Add new root
        print('Stack cleared and new root $idToFetch pushed. Stack: $_treeNavigationStack');
      } else {
        // If not clearing, add to stack only if it's a new ID or stack is empty
        if (_treeNavigationStack.isEmpty || _treeNavigationStack.last != idToFetch) {
          _treeNavigationStack.add(idToFetch);
          print('Pushed $idToFetch to history (Tree View). Stack: $_treeNavigationStack');
        } else {
          print('ID $idToFetch is already on top of stack (Tree View). Not pushing again. Stack: $_treeNavigationStack');
        }
      }
    } else { // We are fetching a detail view
      print('Detail View requested for $idToFetch. NOT pushing to history. Stack remains: $_treeNavigationStack');
    }
    _currentDetailDistno = isDetailView ? idToFetch : null;
    print('Current Detail Distno set to: $_currentDetailDistno (isDetailView: $isDetailView)');

    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.placementTree, // Your API endpoint for placement tree data
        params: {"distno_main": idToFetch},
      );

      if (response.statusCode == 200 && response.data != null) {
        print("API Response for $idToFetch: ${response.data}");
        if (response.data is Map<String, dynamic>) {
          placementTreeModel = [PlacementTreeModel.fromJson(response.data)];
        } else {
          errorMessage = 'Unexpected API response format for placement tree data.';
          placementTreeModel = [];
        }
      } else {
        errorMessage = 'Failed to fetch PlacementTree: ${response.statusCode} - ${response.data}';
        print(errorMessage);
        placementTreeModel = [];
        _currentDetailDistno = null; // Exit detail view on API error
        if (!isDetailView && _treeNavigationStack.isNotEmpty && _treeNavigationStack.last == idToFetch) {
          _treeNavigationStack.removeLast();
          print('Popped $idToFetch from history due to API error (Tree View). Stack: $_treeNavigationStack');
        }
      }
    } catch (e) {
      errorMessage = 'Error fetching PlacementTree: $e';
      print(errorMessage);
      placementTreeModel = [];
      _currentDetailDistno = null; // Exit detail view on error
      if (!isDetailView && _treeNavigationStack.isNotEmpty && _treeNavigationStack.last == idToFetch) {
        _treeNavigationStack.removeLast();
        print('Popped $idToFetch from history due to error (Tree View). Stack: $_treeNavigationStack');
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  bool canGoBack() {
    if (_currentDetailDistno != null) {
      return true;
    }
    return _treeNavigationStack.length > 1;
  }
  Future<void> goBack() async {
    if (_currentDetailDistno != null) {
      _currentDetailDistno = null;
      notifyListeners();

      print('Exited detail view. Stack remains: $_treeNavigationStack');
      if (_treeNavigationStack.isNotEmpty) {
        await fetchPlacementTreeData(
          userId: _treeNavigationStack.last, // Fetch the data for the last tree view root
          isDetailView: false, // Ensure we load a tree view
          clearStackOnNewRoot: false, // Do NOT clear the main tree navigation stack
        );
      } else {
        print('Warning: _treeNavigationStack was empty after exiting detail view. Loading initial data.');
        await fetchPlacementTreeData(isDetailView: false, clearStackOnNewRoot: true);
      }
    } else if (_treeNavigationStack.length > 1) {
      _treeNavigationStack.removeLast();
      final previousDistno = _treeNavigationStack.last;

      print('Going back one level. Popped. Fetching $previousDistno. Stack: $_treeNavigationStack');
      await fetchPlacementTreeData(
        userId: previousDistno,
        isDetailView: false,
        clearStackOnNewRoot: false, // Do NOT clear the stack
      );
    } else {
      if (_treeNavigationStack.isNotEmpty) {
        _treeNavigationStack.clear(); // Clear for a clean state if the screen is popped
      }

    }
  }

  Future<String?> searchPlacementDistno(String searchId) async {
    isLoading = true;
    errorMessage = null; // Clear previous errors
    notifyListeners();

    try {
      final currentUserId = await cache.getUserId(); // Get current user's ID for search context
      if (currentUserId == null || currentUserId.isEmpty) {
        errorMessage = 'Current user ID not available. Cannot perform search.';
        return null;
      }

      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.searchPlacementTreeId, // Your API endpoint for searching IDs
        params: {
          "distno": currentUserId, // Context of the search
          "search_id": searchId,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        if (response.data is Map && response.data.containsKey('Message') &&
            response.data['Message'] == 'Userid not exists') {
          errorMessage = 'User ID "$searchId" does not exist.';
          return null;
        }
        final searchResult = SearchDistnoModel.fromJson(response.data); // Deserialize search result
        print('Search API Response: ${response.data}');
        if (searchResult.searchDistno != 0.0) {
          return searchResult.searchDistno.toString(); // Return the found distno
        } else {
          errorMessage = 'User ID "$searchId" not found.';
          return null;
        }
      } else {
        errorMessage = 'Failed to search ID: ${response.statusCode} - ${response.data}';
        return null;
      }
    } catch (e) {
      errorMessage = 'Error searching ID: $e';
      return null;
    } finally {
      isLoading = false;
      notifyListeners(); // Notify UI after search completion (success or failure)
    }
  }
  void clearNavigationStack() {
    _treeNavigationStack.clear();
    print('Navigation stack cleared. Stack: $_treeNavigationStack');
    _currentDetailDistno = null;
    notifyListeners();
  }

  Future<void> goBackDirect() async {
    // If currently in a detail view, exit the detail view first
    if (_currentDetailDistno != null) {
      _currentDetailDistno = null;
      notifyListeners();
      print('Exited Direct Tree detail view. Stack: $_directTreeNavigationStack');

      // After exiting detail view, load the last item on the stack
      // which corresponds to the tree view you were on before entering detail.
      if (_directTreeNavigationStack.isNotEmpty) {
        await fetchDirectTreeData(
          userId: _directTreeNavigationStack.last,
          isDetailView: false, // Ensure it's treated as a tree view
          clearStackOnNewRoot: false,
        );
      } else {
        // If stack is empty after exiting detail, go back to the very root/initial view
        print('Direct Tree: Stack is empty after exiting detail. Going to initial root.');
        await fetchDirectTreeData(isDetailView: false, clearStackOnNewRoot: true);
      }
    }
    // If not in a detail view, navigate back in the tree history
    else if (_directTreeNavigationStack.length > 1) {
      _directTreeNavigationStack.removeLast(); // Remove the current view
      final previousDistno = _directTreeNavigationStack.last; // Get the previous view
      print('Going back one level. Popped. Fetching $previousDistno. Stack: $_directTreeNavigationStack');

      await fetchDirectTreeData(
        userId: previousDistno,
        isDetailView: false,
        clearStackOnNewRoot: false,
      );
    }
    // If only one item (the root) is left in the stack, clear it to effectively go "beyond"
    // the root, implying there's nothing further to navigate back to in the tree.
    else if (_directTreeNavigationStack.length == 1) {
      _directTreeNavigationStack.clear();
      _currentDetailDistno = null; // Ensure detail view is off
      directTreeModel = []; // Clear data to show "no data" message
      notifyListeners();
      print('Direct Tree: At the root, clearing stack. Stack: $_directTreeNavigationStack');
    }
    // If stack is already empty, nothing to do.
    else {
      print('Direct Tree: Navigation stack is already empty. Cannot go back further.');
    }
  }
// In DistributorProvider.dart

  Future<void> fetchDirectTreeData({
    String? userId,
    bool isDetailView = false, // This flag indicates if we are going to a detail card
    bool clearStackOnNewRoot = false,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    String? idToFetch;

    if (userId != null && userId.isNotEmpty) {
      idToFetch = userId;
    } else {
      idToFetch = await cache.getUserId();
    }

    if (idToFetch == null || idToFetch.isEmpty) {
      errorMessage = 'User ID is null or empty. Cannot fetch direct tree data.';
      isLoading = false;
      notifyListeners();
      print(errorMessage);
      return;
    }

    // --- DIRECT TREE NAVIGATION STACK MANAGEMENT ---
    // The stack is only managed for tree views, not detail views.
    if (!isDetailView) {
      if (clearStackOnNewRoot) {
        _directTreeNavigationStack.clear();
        _directTreeNavigationStack.add(idToFetch);
        print('Direct Tree: Stack cleared and new root $idToFetch pushed. Stack: $_directTreeNavigationStack');
      } else {
        if (_directTreeNavigationStack.isEmpty || _directTreeNavigationStack.last != idToFetch) {
          _directTreeNavigationStack.add(idToFetch);
          print('Direct Tree: Pushed $idToFetch to history. Stack: $_directTreeNavigationStack');
        } else {
          print('Direct Tree: ID $idToFetch is already on top of stack. Not pushing again. Stack: $_directTreeNavigationStack');
        }
      }
    } else {
      print('Direct Tree: Detail View requested for $idToFetch. NOT pushing to history. Stack remains: $_directTreeNavigationStack');
    }

    // Set the _currentDetailDistno flag. This is the ONLY thing that signals
    // whether the UI should show the detail card or the tree.
    _currentDetailDistno = isDetailView ? idToFetch : null;
    print('Direct Tree: Current Detail Distno set to: $_currentDetailDistno (isDetailView: $isDetailView)');

    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.directTree,
        params: {"distno": idToFetch},
      );

      if (response.statusCode == 200 && response.data != null) {
        print("Direct Tree API Response for $idToFetch: ${response.data}");
        if (response.data is Map<String, dynamic>) {
          DirectTreeModel model = DirectTreeModel.fromJson(response.data);

          // ✅ REMOVE THIS BLOCK:
          // if (isDetailView) {
          //   model.directTreeDetails = []; // <-- THIS IS THE PROBLEM LINE
          //   print('Direct Tree: Filtered out directTreeDetails for detail view.');
          // }

          // Always assign the full model, regardless of isDetailView.
          // The UI will handle displaying details vs. tree based on _currentDetailDistno.
          directTreeModel = [model];

        } else {
          errorMessage = 'Direct Tree: Unexpected API response format.';
          directTreeModel = [];
        }
      } else {
        errorMessage = 'Direct Tree: Failed to fetch: ${response.statusCode} - ${response.data}';
        print(errorMessage);
        directTreeModel = [];
        _currentDetailDistno = null; // Reset detail view on error

        if (!isDetailView && _directTreeNavigationStack.isNotEmpty && _directTreeNavigationStack.last == idToFetch) {
          _directTreeNavigationStack.removeLast();
          print('Direct Tree: Popped $idToFetch from history due to API error. Stack: $_directTreeNavigationStack');
        }
      }
    } catch (e) {
      errorMessage = 'Direct Tree: Error fetching: $e';
      print(errorMessage);
      directTreeModel = [];
      _currentDetailDistno = null; // Reset detail view on error

      if (!isDetailView && _directTreeNavigationStack.isNotEmpty && _directTreeNavigationStack.last == idToFetch) {
        _directTreeNavigationStack.removeLast();
        print('Direct Tree: Popped $idToFetch from history due to error. Stack: $_directTreeNavigationStack');
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  Future<String?> searchDirectDistno(String query) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final currentUserId = await cache.getUserId(); // Get the current user's distno
      if (currentUserId == null || currentUserId.isEmpty) {
        errorMessage = 'Current user ID not available. Cannot perform search.';
        return null;
      }

      // Calls your search API: /MyTeam/search_placement_tree_id?distno=<currentUserId>&search_id=<searchId>
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.searchDirectDistno,
        params: {
          "distno": currentUserId,
          "search_id": query,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final searchResult = SearchDistnoModel.fromJson(response.data); // Parses {"search_distno": 2.0}
        print('Search API Response: ${response.data}');
        if (searchResult.searchDistno != 0.0) {
          return searchResult.searchDistno.toString(); // Returns "2.0"
        } else {
          errorMessage = 'User ID "$query" not found.';
          return null;
        }
      } else {
        errorMessage = 'Failed to search ID: ${response.statusCode} - ${response.data}';
        return null;
      }
    } catch (e) {
      errorMessage = 'Error searching ID: $e';
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  bool canGoBackDirect() {
    // If we are in a detail view, we can always go back to the parent tree view.
    if (_currentDetailDistno != null) {
      return true;
    }
    // Otherwise, we can go back if there's more than one item in the navigation stack (i.e., we're not at the root).
    return _directTreeNavigationStack.length > 1;
  }

  Future<void> fetchMyCarrierDetails() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getMyDetails,
        params: {"distno": '$userId'},
      );

      if (response.statusCode == 200) {
        print(response.data);
        dashboardMyDetails = DashboardMyDetails.fromJson(response.data);
      }
      notifyListeners();
    } catch (e) {
      print('Failed to load carrier details: $e');
    }
  }
  void _clearDirectTreeNavigationStack() {
    _directTreeNavigationStack.clear();
    print('Direct Tree navigation stack cleared. Stack: $_directTreeNavigationStack');
    _currentDetailDistno = null;
    notifyListeners();
  }
  // Fetch Wallet Account Summary
  Future<void> fetchWalletAccountSummary() async {
    try {
      accountSummary = await _apiService.fetchWalletAccountSummary();
      notifyListeners();
    } catch (e) {
      print('Failed to load account summary: $e');
    }
  }

  Future<void> fetchPayoutAccountSummary() async {
    try {
      payoutSummary = await _apiService.fetchPayoutAccountSummary();
      notifyListeners();
    } catch (e) {
      print('Failed to load payout summary: $e');
    }
  }

  Future<void> fetchOrderHistory() async {
    try {
      orderHistory = await _apiService.fetchOrderHistory();
      notifyListeners();
    } catch (e) {
      print('Failed to load order history: $e');
    }
  }

  double purchaseBalance = 0.0; // Add this at the top of your provider class
  Future<void> fetchAccountSummaryQuickBuy() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
          path: ApiUrls.getAccountSummary, params: {"distno": '$userId'});

      if (response.statusCode == 200) {
        accountSummaryDetails = List<AccountSummaryDetails>.from(
            response.data.map((e) => AccountSummaryDetails.fromJson(e)));

        // ✅ Find balance of acct_id: 2
        var purchaseAccount = accountSummaryDetails.firstWhere(
              (account) => account.acctId == 2,
          orElse: () =>
              AccountSummaryDetails(acctId: 0, acctName: "", balance: 0.0),
        );

        purchaseBalance = purchaseAccount.balance; // ✅ Store balance
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load account summary details: $e');
    }
  }

  // Fetch Account Summary
  Future<void> fetchAccountSummary() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
          path: ApiUrls.getAccountSummary, params: {"distno": '$userId'});
      if (response.statusCode == 200) {
        print(response.data);
        accountSummaryDetails = List<AccountSummaryDetails>.from(
            response.data.map((e) => AccountSummaryDetails.fromJson(e)));
      }
      notifyListeners();
    } catch (e) {
      print('Failed to load account summary details: $e');
    }
  }

  Future<void> fetchPayoutsSummary() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
          path: ApiUrls.getPayoutDetails, params: {"distno": '$userId'});
      if (response.statusCode == 200) {
        print(response.data);
        getPayoutModel = List<GetPayoutModel>.from(
            response.data.map((e) => GetPayoutModel.fromJson(e)));
      }
      notifyListeners();
    } catch (e) {
      print('Failed to load Payout details: $e');
    }
  }

  // Fetch Loyalty Program Status
  Future<void> fetchLoyaltyProgramStatus() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
          path: ApiUrls.getLoyaltyProgramStatus, params: {"distno": '$userId'});
      if (response.statusCode == 200) {
        print(response.data);
        loyaltyProgramStatus = List<LoyaltyProgramStatus>.from(
            response.data.map((e) => LoyaltyProgramStatus.fromJson(e)));
      }
      notifyListeners();
    } catch (e) {
      print('Failed to load loyalty program details: $e');
    }
  }

  // Fetch Bank List
  Future<void> fetchBankName({required String userType}) async {
    try {
      String bankType = userType == 'company' ? 'CO' : 'BA';

      final response = await _apiClient.getRequestAPI(
          path: ApiUrls.getBankName, params: {"bank_type": bankType});

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (userType == 'company') {
          companyBankList = List<CompanyBankName>.from(
              response.data.map((e) => CompanyBankName.fromJson(e)));
        } else {
          bankList = List<AllBankData>.from(
              response.data.map((e) => AllBankData.fromJson(e)));
        }
      }
      notifyListeners();
    } catch (e) {
      print('Failed to load bank details: $e');
    }
  }

  // Future<void> fetchPaymentMode({String modeId = ''}) async {
  //   try {
  //     final response =
  //         await _apiClient.getRequestAPI(path: ApiUrls.getPaymentMode);
  //     if (response.statusCode == 200) {
  //       print(response.data);
  //       _paymentModeList = List<PaymentMode>.from(
  //           response.data.map((e) => PaymentMode.fromJson(e)));
  //     }
  //     notifyListeners();
  //   } catch (e) {
  //     print('Failed to payment mode details: $e');
  //   }
  // }

  // Future<void> fetchBankDepositViewTable({required String type}) async {
  //   var userId = await cache.getUserId();
  //   try {
  //     final response = await _apiClient.getRequestAPI(
  //         path: ApiUrls.getBaankDepositView,
  //         params: {"distno": '$userId', "mode_type": type});
  //
  //     if (response.statusCode == 200) {
  //       print('Response Data: ${response.data}');
  //
  //       if (response.data is Map<String, dynamic> && response.data["Message"] == "No data found") {
  //         bankDepositViewTable = []; // Clear old data if no new data found
  //         print('No data available for this user.');
  //       } else {
  //         bankDepositViewTable =
  //         List<BankDepositViewModel>.from(response.data.map((e) {
  //           print('Bank Deposit Entry: $e');
  //           return BankDepositViewModel.fromJson(e);
  //         }));
  //       }
  //     }
  //     _isDataFetchedorder = true;
  //     notifyListeners();
  //   } catch (e) {
  //     print('Failed to load bank deposit view details: $e');
  //     bankDepositViewTable = []; // Clear data in case of an error
  //     notifyListeners();
  //   }
  // }

  Future<void> fetchPaymentMode({String modeId = ''}) async {
    try {
      final response =
      await _apiClient.getRequestAPI(path: ApiUrls.getPaymentMode);
      if (response.statusCode == 200) {
        print(response.data);
        _paymentModeList = List<PaymentMode>.from(
          response.data.map((e) => PaymentMode.fromJson(e)),
        );

        // Load from SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        final savedModeId = prefs.getString('selectedPaymentMode');

        if (savedModeId != null &&
            _paymentModeList.any((e) => e.modeId == savedModeId)) {
          currentpaymentMode = savedModeId;
        } else if (_paymentModeList.isNotEmpty) {
          currentpaymentMode = _paymentModeList.first.modeId;
          await prefs.setString('selectedPaymentMode', currentpaymentMode!);
        }
      }

      notifyListeners();
    } catch (e) {
      print('Failed to payment mode details: $e');
    }
  }

  Future<void> setPaymentMode(String val) async {
    currentpaymentMode = val;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedPaymentMode', val);
    notifyListeners();
  }

  Future<void> fetchBankDepositViewTable({required String type}) async {
    var userId = await cache.getUserId();

    // Always clear old data before fetching new
    bankDepositViewTable = [];
    notifyListeners(); // 👈 Ensure UI updates

    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getBaankDepositView,
        params: {"distno": '$userId', "mode_type": type},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is Map<String, dynamic> &&
            response.data["Message"] == "No data found") {
          bankDepositViewTable = [];
          print('No data available for this user.');
        } else {
          bankDepositViewTable = List<BankDepositViewModel>.from(
            response.data.map((e) => BankDepositViewModel.fromJson(e)),
          );
        }
      }
      _isDataFetchedorder = true;
      notifyListeners();
    } catch (e) {
      print('Failed to load bank deposit view details: $e');
      bankDepositViewTable = [];
      notifyListeners();
    }
  }

  Future<void> fetchAccountSummaryViewTable(id) async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
          path: ApiUrls.getAccountSummaryView,
          params: {"distno": '$userId', "acct_id": id});
      accountSummaryViewTableModel.clear();
      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        accountSummaryViewTableModel =
        List<AccountSummaryViewTableModel>.from(response.data.map((e) {
          print('Account Summary Table data: $e');
          return AccountSummaryViewTableModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load account summary table: $e');
    }
  }

  void clearData() {
    viewOrderTableModel.clear();
    notifyListeners();
  }

  Future<void> fetchViewOrderTable(
      {required String strDate, required String endDate}) async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getViewOrderTable,
        params: {
          "distno": '$userId',
          "str_date": strDate,
          "end_date": endDate,
        },
      );

      if (response.statusCode == 200) {
        var data = response.data;
        print('API Response: ${response.data}');
        if (data != null && data is List) {
          List<ViewOrderTableModel> orderList = [];

          for (var item in data) {
            if (item['ItemList'] != null && item['ItemList'] is List) {
              orderList.add(ViewOrderTableModel.fromJson(item));
            }
          }

          viewOrderTableModel = orderList;
        }
      } else {
        print("API Response Status: ${response.statusCode}");
        viewOrderTableModel = [];
      }
    } catch (e) {
      print('Failed to load View Order table: $e');
      viewOrderTableModel = [];
    }

    notifyListeners();
  }

  void updateAccountBalance(int acctId, double newBalance) {
    for (var acc in accountSummaryDetails) {
      if (acc.acctId == acctId) {
        acc.balance = newBalance;
        break;
      }
    }
    notifyListeners(); // ✅ Notify UI to refresh
  }

  Future<void> fetchPurchaseListTable(
      {required String strDate, required String endDate}) async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getPurchaseListTable,
        params: {"distno": '$userId', "str_date": strDate, "end_date": endDate},
      );
      if (response.statusCode == 200) {
        var data = response.data;
        print('API Response: ${response.data}');
        if (data != null && data is List) {
          List<GetPurchaseListTableModel> PurchaseList = [];

          for (var item in data) {
            if (item['ItemList'] != null && item['ItemList'] is List) {
              PurchaseList.add(GetPurchaseListTableModel.fromJson(item));
            }
          }

          getPurchaseListTableModel = PurchaseList;
        }
      } else {
        print("API Response Status: ${response.statusCode}");
        getPurchaseListTableModel = [];
      }
    } catch (e) {
      print('Failed to load View Order table: $e');
      getPurchaseListTableModel = [];
    }

    notifyListeners();
  }
  List<GetOrderViewSaleTypeModel> orderView = [];

  // ✅ Public getter for orderView
  // List<GetOrderViewSaleTypeModel> get orderView => _orderView;
  Future<void> fetchOrderViewSaleType() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
          path: ApiUrls.getOrderViewSaleType,
          params: {"distno": '$userId'});

      if (response.statusCode == 200) {
        getOrderViewSaleTypeModel = List<GetOrderViewSaleTypeModel>.from(
          response.data.map((e) => GetOrderViewSaleTypeModel.fromJson(e)),
        );
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load sale Type data: $e');
    }
  }
// Inside your DistributorProvider class

  // Future<void> fetchOrderViewSaleType() async {
  //   // You might want a loading state here too if this provider is directly observed
  //   // loadingOrderView = true;
  //   // notifyListeners();
  //
  //   var userId = await cache.getUserId(); // Assuming `cache` is accessible here
  //   try {
  //     final response = await _apiClient.getRequestAPI(
  //         path: ApiUrls.getOrderViewSaleType, params: {"distno": '$userId'});
  //
  //     if (response.statusCode == 200 && response.data is List) { // Ensure response.data is a List
  //       print('Response Data (OrderViewSaleType): ${response.data}');
  //
  //       // Assuming `orderView` is the List<GetOrderViewSaleTypeModel> in DistributorProvider
  //       orderView = List<GetOrderViewSaleTypeModel>.from(response.data.map((e) {
  //         print('Sale Type data item: $e');
  //         return GetOrderViewSaleTypeModel.fromJson(e);
  //       }));
  //       // Show success message if needed, though usually not for background fetches
  //       // ErrorUtils.showSuccessSnackBar('Sale types loaded successfully!');
  //     } else {
  //       // Handle non-200 status codes or unexpected data format
  //       String errorMessage = response.message ?? 'Failed to load sale types. Please try again.';
  //       ErrorUtils.showErrorSnackBar(errorMessage);
  //       print('🔴 Failed to load sale Type data: ${response.statusCode} - ${response.message}');
  //       orderView = []; // Clear previous data on failure
  //     }
  //   } catch (e, stacktrace) {
  //     // Catch any exceptions during the API call
  //     ErrorUtils.showErrorSnackBar('Error fetching sale types: $e');
  //     print('🔴 Exception in fetchOrderViewSaleType: $e');
  //     print(stacktrace);
  //     orderView = []; // Clear data on exception
  //   } finally {
  //     // loadingOrderView = false;
  //     notifyListeners(); // Notify listeners whether success or failure
  //   }
  // }
  Future<void> fetchOrderViewSaleTypeGroupOrder() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // 1. Try to get 'currentTeamDistno' from SharedPreferences
      String? distno = prefs.getString('currentTeamDistno');

      // 2. If not available, fallback to userId from cache
      if (distno == null || distno.isEmpty) {
        distno = await cache.getUserId();
      }

      // 3. Call API with the selected distno
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getOrderViewSaleType,
        params: {"distno": distno},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        getOrderViewSaleTypeModel =
        List<GetOrderViewSaleTypeModel>.from(response.data.map((e) {
          print('sale Type data: $e');
          return GetOrderViewSaleTypeModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load sale Type data: $e');
    }
  }

  List<QuickBuyFranchiseModel> _quickBuyFranchiseModel = [];

  // ✅ Getter for quickBuyFranchiseModel
  List<QuickBuyFranchiseModel> get getQuickBuyFranchiseModel =>
      _quickBuyFranchiseModel;

  Future<void> fetchFranchiseListType({required String stateCode}) async {
    if (stateCode.isEmpty) {
      print("⚠️ Error: State Code Missing!");
      return;
    }

    try {
      print("📌 Fetching Franchise List for State Code: $stateCode");

      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getFranchiseListTable,
        params: {"state_code": stateCode},
      );

      print("🟢 Full API Response: ${response.data}"); // Debugging

      if (response.statusCode == 200) {
        var fetchedData = response.data;

        if (fetchedData == null || fetchedData.isEmpty) {
          print("⚠️ API Response Empty!");
          _quickBuyFranchiseModel = [];
          notifyListeners();
          return;
        }

        // ✅ Directly parse response into List<QuickBuyFranchiseModel>
        _quickBuyFranchiseModel =
            fetchedData.map<QuickBuyFranchiseModel>((item) {
              return QuickBuyFranchiseModel.fromJson(item);
            }).toList();

        print(
            "✅ Final Franchise List: ${_quickBuyFranchiseModel.map((e) => e.iloName).toList()}");

        notifyListeners();
      } else {
        print("❌ API Error: ${response.statusCode}");
        _quickBuyFranchiseModel = [];
        notifyListeners();
      }
    } catch (e) {
      print('🚨 Exception: Failed to fetch Franchise List → $e');
      _quickBuyFranchiseModel = [];
      notifyListeners();
    }
  }

  Future<void> fetchIntroducerTeamReportTableShow({
    String strDate = '',
    String endDate = '',
    String distno = "",
  }) async {
    try {
      int distnoInt = 0;

      if (distno.isNotEmpty) {
        try {
          distno = distno.split('.').first;

          distnoInt = int.parse(distno);
        } catch (e) {
          print('Error parsing distno: $e');

          distnoInt = 0;
        }
      }

      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getintroducerteamUrl,
        params: {
          "distno": '$distnoInt',
          "str_date": strDate,
          "end_date": endDate,
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is Map<String, dynamic>) {
          final teamDetails = response.data['team_details'] as List<dynamic>?;

          if (teamDetails != null && teamDetails.isNotEmpty) {
            getintroducerteammodel = teamDetails
                .map((e) => IntroducerTeamModel.fromJson(e))
                .toList();
            print(
                'Sponsor team report List Table data: $getintroducerteammodel');
          } else {
            print('No team details found in the response.');
            getintroducerteammodel = [];
          }
        } else {
          print('Unexpected data format: ${response.data}');
          getintroducerteammodel = [];
        }
      }
    } catch (e) {
      print('Failed to load sponsor team report List table: $e');
      getintroducerteammodel = [];
    }
    notifyListeners();
  }
  Future<void> fetchPackageList() async {
    final prefs = await SharedPreferences.getInstance();
    // Ensure you're getting the correct sale type from prefs,
    // typically 'saleTypeId_$userId' if saved user-specifically.
    final userId = await cache.getUserId();
    String? selectedSaleTypePref = prefs.getString('saleTypeId_$userId');

    int saleType = int.tryParse(selectedSaleTypePref ?? '2') ?? 2;
    print('🔄 Fetching package list with saleType: $saleType');

    final requestBody = {
      "tag": 'IBO',
      "sale_type": saleType.toString(),
    };

    try {
      final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
      print("🟠 Final Request Body for Package List:\n$pretty");
    } catch (e) {
      print("🔴 Error while pretty printing request body: $e");
    }

    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getPackageList,
        params: requestBody,
      );

      print('✅ Response Status Code: ${response.statusCode}');
      print('📦 Raw Response Body: ${response.data}');

      if (response.statusCode == 200 && response.data != null) {
        // Assuming response.data is a List and not null
        getPackageListModel = List<GetPackageListModel>.from(
          response.data.map((e) {
            print('➡️ Individual Package Item: $e');
            return GetPackageListModel.fromJson(e);
          }),
        );
        // ✅ After successfully fetching, check and potentially clear invalid selections
        await _validateAndClearStoredPackage(prefs, userId);

      } else {
        print('⚠️ Failed or unexpected status code (${response.statusCode}) or null data for package list.');
        // ❌ Clear package list and also clear any previously selected package from prefs
        getPackageListModel = []; // Clear the list in case of failure
        await _clearStoredPackage(prefs, userId); // Clear stored package if API fails
      }

      notifyListeners(); // Notify listeners after packageView might have changed
    } catch (e) {
      print('❌ Failed to fetch package list: $e');
      // ❌ Clear package list and also clear any previously selected package from prefs
      getPackageListModel = []; // Clear the list on error
      await _clearStoredPackage(prefs, userId); // Clear stored package on error
      notifyListeners(); // Notify listeners even on error to update UI
    }
  }
  Future<void> _validateAndClearStoredPackage(SharedPreferences prefs, String userId) async {
    final storedPackageName = prefs.getString('selectedPackageName_$userId');

    if (storedPackageName != null) {
      // Check if the stored package name exists in the newly fetched list
      bool isValid = getPackageListModel.any((pkg) => pkg.packageName == storedPackageName);

      if (!isValid) {
        print("⚠️ Stored package '$storedPackageName' is no longer valid. Clearing.");
        await _clearStoredPackage(prefs, userId);
      } else {
        print("✅ Stored package '$storedPackageName' is still valid.");
      }
    }
  }

  Future<void> _clearStoredPackage(SharedPreferences prefs, String userId) async {
    await prefs.remove('selectedPackageType_$userId');
    await prefs.remove('selectedPackageName_$userId');
    await prefs.remove('selectedPackageQty_$userId');
    print("🗑️ Cleared stored package for user $userId.");
  }
  // Future<void> fetchPackageList() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   String? selectedSaleType = prefs.getString('saleTypeId');
  //
  //   int saleType = int.tryParse(selectedSaleType ?? '2') ?? 2;
  //   print('🔄 Fetching package list with saleType: $saleType');
  //
  //   final requestBody = {
  //     "tag": 'IBO',
  //     "sale_type": saleType.toString(),
  //   };
  //
  //   try {
  //     final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
  //     print("🟠 Final Request Body for Package List:\n$pretty");
  //   } catch (e) {
  //     print("🔴 Error while pretty printing request body: $e");
  //   }
  //
  //   try {
  //     final response = await _apiClient.getRequestAPI(
  //       path: ApiUrls.getPackageList,
  //       params: requestBody,
  //     );
  //
  //     print('✅ Response Status Code: ${response.statusCode}');
  //     print('📦 Raw Response Body: ${response.data}');
  //
  //     if (response.statusCode == 200) {
  //       getPackageListModel = List<GetPackageListModel>.from(
  //         response.data.map((e) {
  //           print('➡️ Individual Package Item: $e');
  //           return GetPackageListModel.fromJson(e);
  //         }),
  //       );
  //     } else {
  //       print('⚠️ Unexpected status code: ${response.statusCode}');
  //     }
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print('❌ Failed to fetch package list: $e');
  //   }
  // }

  ///
  // Future<void> fetchPackageListQuickBuy() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   // String? selectedSaleType = prefs.getString('saleTypeIdQuickBuy');
  //   String? selectedSaleType = prefs.getString('saleTypeIdQuickBuy_$userId');
  //
  //   int saleType = int.tryParse(selectedSaleType ?? '2') ?? 2;
  //   print('🔄 Fetching package list with saleType: $saleType');
  //
  //   final requestBody = {
  //     "tag": 'IBO',
  //     "sale_type": saleType.toString(),
  //   };
  //
  //   try {
  //     final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
  //     print("🟠 Final Request Body for Package List:\n$pretty");
  //   } catch (e) {
  //     print("🔴 Error while pretty printing request body: $e");
  //   }
  //
  //   try {
  //     final response = await _apiClient.getRequestAPI(
  //       path: ApiUrls.getPackageList,
  //       params: requestBody,
  //     );
  //
  //     print('✅ Response Status Code: ${response.statusCode}');
  //     print('📦 Raw Response Body: ${response.data}');
  //
  //     if (response.statusCode == 200) {
  //       getPackageListModel = List<GetPackageListModel>.from(
  //         response.data.map((e) {
  //           print('➡️ Individual Package Item: $e');
  //           return GetPackageListModel.fromJson(e);
  //         }),
  //       );
  //     } else {
  //       print('⚠️ Unexpected status code: ${response.statusCode}');
  //     }
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print('❌ Failed to fetch package list: $e');
  //   }
  // }
  Future<void> fetchPackageListQuickBuy() async {
    final prefs = await SharedPreferences.getInstance();
    // ✅ Get userId here to make it accessible
    final userId = await cache.getUserId();

    String? selectedSaleType = prefs.getString('saleTypeIdQuickBuy_$userId');

    // Using a fallback of '2' (RETAIL) if selectedSaleType is null or cannot be parsed.
    // It's good to have a default to prevent API errors.
    int saleType = int.tryParse(selectedSaleType ?? '2') ?? 2;
    print('🔄 Fetching package list with saleType: $saleType');

    final requestBody = {
      "tag": 'IBO',
      "sale_type": saleType.toString(),
    };

    try {
      final pretty = const JsonEncoder.withIndent('  ').convert(requestBody);
      print("🟠 Final Request Body for Package List:\n$pretty");
    } catch (e) {
      print("🔴 Error while pretty printing request body: $e");
    }

    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getPackageList,
        params: requestBody,
      );

      print('✅ Response Status Code: ${response.statusCode}');
      print('📦 Raw Response Body: ${response.data}');

      if (response.statusCode == 200) {
        getPackageListModel = List<GetPackageListModel>.from(
          response.data.map((e) {
            print('➡️ Individual Package Item: $e');
            return GetPackageListModel.fromJson(e);
          }),
        );
      } else {
        print('⚠️ Unexpected status code: ${response.statusCode}');
        // Optionally clear package list or show an error message
        getPackageListModel = [];
      }

      notifyListeners();
    } catch (e) {
      print('❌ Failed to fetch package list: $e');
      // Optionally clear package list or show an error message
      getPackageListModel = [];
    }
  }
  Future<void> fetchQuickBuyTable() async {
    // var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
          path: ApiUrls.getQuickBuyShowListTable, params: {"tag": 'IBO'});

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        quickBuyTableListModel =
        List<QuickBuyTableListModel>.from(response.data.map((e) {
          print('QuickBuy List data: $e');
          return QuickBuyTableListModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to QuickBuy List data: $e');
    }
  }

  Future<void> fetchProductList() async {
    // var userId = await cache.getUserId();
    try {
      final response = await _apiClient
          .getRequestAPI(path: ApiUrls.getProductList, params: {"tag": 'IBO'});

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        getProductListModel =
        List<GetProductListModel>.from(response.data.map((e) {
          print('Product List data: $e');
          return GetProductListModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to product List data: $e');
    }
  }

  Future<void> fetchPriceList() async {
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getPriceList,
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is Map && response.data.containsKey('url')) {
          getPriceUrlModel = [GetPriceUrlModel.fromJson(response.data)];
        } else {
          print(
              'Error: Expected a Map with key "url" but received ${response.data.runtimeType}');
        }
      } else {
        print(
            'Error: Failed to fetch data with status code ${response.statusCode}');
      }

      notifyListeners();
    } catch (e) {
      print('Failed to fetch price url data: $e');
    }
  }

  Future<void> fetchMatchingIncomeListTable(
      {required String strDate, required String endDate}) async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getMatchingIncomeReportTable,
        params: {"distno": '$userId', "str_date": strDate, "end_date": endDate},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        print('Response Type: ${response.data.runtimeType}');
        print('List Length: ${response.data.length}');
        if (response.data is List) {
          getMatchingIncomeReportlModel =
              response.data.map<GetMatchingIncomeReportlModel>((e) {
                print('matching income List Table data: $e');
                return GetMatchingIncomeReportlModel.fromJson(e);
              }).toList();
        } else {
          getMatchingIncomeReportlModel = [];
        }
      } else {
        getMatchingIncomeReportlModel = [];
      }
    } catch (e) {
      print('Failed to load matching income List table: $e');
      getMatchingIncomeReportlModel = [];
    }
    notifyListeners();
  }

  List<MentorShipIncentiveShowModel> getmentorshipincentivemodel =
  List.empty(growable: true);
  Future<MentorShipIncentiveShowModel?> fetchMentorshipData(
      int payoutId) async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getIncentiveTable,
        params: {"distno": '$userId', "payout_id": '$payoutId'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        getmentorshipincentivemodel =
        List<MentorShipIncentiveShowModel>.from(response.data.map((e) {
          return MentorShipIncentiveShowModel.fromJson(e);
        }));
      }
    } catch (e) {
      print('Failed to load mentorship data: $e');
    }
    return null;
  }

  Future<void> fetchMatchingIncomePrintTable(int payoutId) async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getMatchingIncomePrint,
        params: {"distno": '$userId', "payoutid": '$payoutId'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        matchingIncomePrintShowModel =
        List<MatchingIncomePrintShowModel>.from(response.data.map((e) {
          print('matching income print  Table data: $e');
          return MatchingIncomePrintShowModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load matching income print table: $e');
    }
  }

  Future<void> fetchMonthlytBusinessPrintTable(int srNo) async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getMonthlyBusinessIncomePrint,
        params: {"distno": '$userId', "payout_id": '$srNo'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        monthlyBusinessPrintShowModel =
        List<MonthlyBusinessPrintShowModel>.from(response.data.map((e) {
          print('matching income print  Table data: $e');
          return MonthlyBusinessPrintShowModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load matching income print table: $e');
    }
  }

  Future<void> fetchCombinedIncomePrintTable(int payout_id) async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getCombinedIncomePrint,
        params: {"distno": '$userId', "payoutid": '$payout_id'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        combinedIncomeStatementPrintModel =
        List<CombinedIncomeStatementPrintModel>.from(response.data.map((e) {
          print('matching combined print   data: $e');
          return CombinedIncomeStatementPrintModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load combined income print : $e');
    }
  }

  Future<void> fetchMonthlyCombinedListTable() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getMonthlyCombinedIncomeTable,
        params: {"distno": '$userId'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        getMonthlyCombinedIncomeModel =
        List<GetMonthlyCombinedIncomeModel>.from(response.data.map((e) {
          print('matching monthly Incentive List Table data: $e');
          return GetMonthlyCombinedIncomeModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load monthly combined income List table: $e');
    }
  }

  Future<void> fetchRepurchaseIncomeTable() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getRepurchaseIncomeTable,
        params: {"distno": '$userId'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        repurchaseIncomeModel =
        List<RepurchaseIncomeModel>.from(response.data.map((e) {
          print(' List Table data: $e');
          return RepurchaseIncomeModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load monthly repurchase income List table: $e');
    }
  }

  Future<void> fetchRewardIncomeListTable() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getRewardIncomeTable,
        params: {"distno": '$userId'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        getRewardIncomeModel =
        List<GetRewardIncomeModel>.from(response.data.map((e) {
          print('matching Reward income List Table data: $e');
          return GetRewardIncomeModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load Reward income List table: $e');
    }
  }

  Future<void> fetchDirectSponsorListTable() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getDirectSponsorIdTable,
        params: {"distno": '$userId'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        getDirectSponsorIdModel =
        List<GetDirectSponsorIdModel>.from(response.data.map((e) {
          print('Direct sponsor Id List Table data: $e');
          return GetDirectSponsorIdModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load Direct sponsor Id List table: $e');
    }
  }

  Future<void> fetchIntroducerIdListTable() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getIntroducerIdTable,
        params: {"distno": '$userId'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        directIntroducerIdModel =
        List<DirectIntroducerIdModel>.from(response.data.map((e) {
          print('Direct Introducer Id List Table data: $e');
          return DirectIntroducerIdModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load Direct Introducer Id List table: $e');
    }
  }

  Future<void> fetchDivaClubMemberListTable() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getDivaClubMemberIdTable,
        params: {"distno": '$userId'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        divaClubMemberModel =
        List<DivaClubMemberModel>.from(response.data.map((e) {
          print('Diva Club Member List Table data: $e');
          return DivaClubMemberModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load Diva club member List table: $e');
    }
  }

  List<DistnoTypeModel> getdistno = List.empty(growable: true);
  Future<void> fetchDistnodata({required String userId}) async {
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getdistnoUrl,
        params: {
          "username": userId,
        },
      );

      print("Username : $userId");
      print('Response Data: ${response.data}');

      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        getdistno = [DistnoTypeModel.fromJson(response.data)];
        notifyListeners(); // 🔥 Ensure state updates
      } else {
        getdistno = [];
        notifyListeners();
      }
    } catch (e) {
      getdistno = [];
      notifyListeners();
      print('Error fetching data: $e');
    }
  }

  Future<void> fetchSponsorTeasmReportTable({
    String strDate = '',
    String endDate = '',
    String distno = "",
  }) async {
    try {
      int distnoInt = 0;

      if (distno.isNotEmpty) {
        try {
          distno = distno.split('.').first;

          distnoInt = int.parse(distno);
        } catch (e) {
          print('Error parsing distno: $e');

          distnoInt = 0;
        }
      }

      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getSponsorTeamReportTable,
        params: {
          "distno": '$distnoInt',
          "str_date": strDate,
          "end_date": endDate,
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is Map<String, dynamic>) {
          final teamDetails = response.data['team_details'] as List<dynamic>?;

          if (teamDetails != null && teamDetails.isNotEmpty) {
            getSponsorTeamReportModel = teamDetails
                .map((e) => GetSponsorTeamReportModel.fromJson(e))
                .toList();
            print(
                'Sponsor team report List Table data: $getSponsorTeamReportModel');
          } else {
            print('No team details found in the response.');
            getSponsorTeamReportModel = [];
          }
        } else {
          print('Unexpected data format: ${response.data}');
          getSponsorTeamReportModel = [];
        }
      }
    } catch (e) {
      print('Failed to load sponsor team report List table: $e');
      getSponsorTeamReportModel = [];
    }
    notifyListeners();
  }

  Future<void> fetchSponsorTeasmReportTableShow({
    String strDate = '',
    String endDate = '',
    String distno = "",
  }) async {
    try {
      int distnoInt = 0;

      if (distno.isNotEmpty) {
        try {
          distno = distno.split('.').first;

          distnoInt = int.parse(distno);
        } catch (e) {
          print('Error parsing distno: $e');

          distnoInt = 0;
        }
      }

      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getSponsorTeamReportTable,
        params: {
          "distno": '$distnoInt',
          "str_date": strDate,
          "end_date": endDate,
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is Map<String, dynamic>) {
          final teamDetails = response.data['team_details'] as List<dynamic>?;

          if (teamDetails != null && teamDetails.isNotEmpty) {
            getSponsorTeamReportModel = teamDetails
                .map((e) => GetSponsorTeamReportModel.fromJson(e))
                .toList();
            print(
                'Sponsor team report List Table data: $getSponsorTeamReportModel');
          } else {
            print('No team details found in the response.');
            getSponsorTeamReportModel = [];
          }
        } else {
          print('Unexpected data format: ${response.data}');
          getSponsorTeamReportModel = [];
        }
      }
    } catch (e) {
      print('Failed to load sponsor team report List table: $e');
      getSponsorTeamReportModel = [];
    }
    notifyListeners();
  }

  Future<void> fetchIntroducerTeasmReportTableShow({
    String strDate = '',
    String endDate = '',
    String distno = "",
  }) async {
    try {
      int distnoInt = 0;

      if (distno.isNotEmpty) {
        try {
          distno = distno.split('.').first;

          distnoInt = int.parse(distno);
        } catch (e) {
          print('Error parsing distno: $e');

          distnoInt = 0;
        }
      }

      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getintroducerteamUrl,
        params: {
          "distno": '$distnoInt',
          "str_date": strDate,
          "end_date": endDate,
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is Map<String, dynamic>) {
          final teamDetails = response.data['team_details'] as List<dynamic>?;

          if (teamDetails != null && teamDetails.isNotEmpty) {
            getintroducerteammodel = teamDetails
                .map((e) => IntroducerTeamModel.fromJson(e))
                .toList();
            print(
                'Introducer team report List Table data: $getintroducerteammodel');
          } else {
            print('No team details found in the response.');
            getintroducerteammodel = [];
          }
        } else {
          print('Unexpected data format: ${response.data}');
          getintroducerteammodel = [];
        }
      }
    } catch (e) {
      print('Failed to load Introducer team report List table: $e');
      getintroducerteammodel = [];
    }
    notifyListeners();
  }

  Future<void> fetchQrCodesUPI(String amount) async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getGenerateQrCode,
        params: {"distno": '$userId', "amount": amount},
      );

      if (response.statusCode == 200 && response.data != null) {
        print(response.data);

        if (response.data is List) {
          getUpiFundModel = (response.data as List)
              .map((e) => GetUpiFundModel.fromJson(e as Map<String, dynamic>))
              .toList();
        } else if (response.data is Map<String, dynamic>) {
          getUpiFundModel = [GetUpiFundModel.fromJson(response.data)];
        } else {
          getUpiFundModel = [];
          print("Error: Unexpected data type ${response.data.runtimeType}");
        }
      } else {
        print(
            "Error: Invalid response with status code ${response.statusCode}");
      }

      notifyListeners();
    } catch (e) {
      print('Failed to UPI Qr Code Generate: $e');
    }
  }

  Future<void> fetchShoppingVoucherTable({
    required String strDate,
    required String endDate,
  }) async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getShoppingVoucherTable,
        params: {
          "distno": '$userId',
          "str_date": strDate,
          "end_date": endDate,
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is List) {
          shoppingVoucherModel = (response.data as List)
              .map((e) => ShoppingVoucherModel.fromJson(e))
              .toList();

          print('Shopping Voucher List Table data: $shoppingVoucherModel');
        } else {
          print('Unexpected data format: ${response.data}');
        }
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load sponsor team report List table: $e');
    }
  }

  Future<void> fetchKycDocumentUpload() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getKycDocument,
        params: {"distno": '$userId'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        getKycDocumentModel =
        List<GetKycDocumentModel>.from(response.data.map((e) {
          print('Kyc Document data: $e');
          return GetKycDocumentModel.fromJson(e);
        }));
      }
      notifyListeners();
    } catch (e) {
      print('Failed to load Kyc Document Data: $e');
    }
  }

  Future<void> fetchNewTicketSupport() async {
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getNewTicketSupport,
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        grievanceType = List<GrievanceType>.from(
          response.data['grievancetype'].map((e) {
            return GrievanceType.fromJson(e);
          }),
        );

        relatedTo = List<RelatedTo>.from(
          response.data['related_to'].map((e) {
            return RelatedTo.fromJson(e);
          }),
        );
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load New Ticket Support and RelatedTo Data: $e');
    }
  }

  Future<void> fetchInfoDetails() async {
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getLatestUpdate,
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        infoDetails = List<InfoDetails>.from(response.data.map((e) {
          print('Latest Update data: $e');
          return InfoDetails.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load Latest Update Data: $e');
    }
  }

  Future<void> fetchGstRegistration() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getGstRegistration,
        params: {"distno": '$userId'},
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        gstRegistrationModel =
        List<GstRegistrationModel>.from(response.data.map((e) {
          print('Gst Registration data: $e');
          return GstRegistrationModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load Gst Registration: $e');
    }
  }

  List<MenuIconModel> _menuIconModel = [];

  List<MenuIconModel> get menuIconModel => _menuIconModel;

  Future<void> fetchMenuIcon() async {
    try {
      var userId = await cache.getUserId();
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getMenuIcon,
        params: {
          "distno": '$userId',
          "repurchaseLevel": '1',
        },
      );

      if (response.statusCode == 200) {
        print('Response data: ${response.data}');

        final List<dynamic> data = response.data is String
            ? json.decode(response.data)
            : response.data;

        _menuIconModel = data.map((e) => MenuIconModel.fromJson(e)).toList();
        notifyListeners();
      } else {
        throw Exception(
            'Failed to load menu icons. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching menu icons: $e');
    }
  }

  String userFormNo = '';

  Future<Response> getIdCardDetails() async {
    loading = true;
    notifyListeners();

    final response =
    await _apiClient.dio.get(ApiUrls.idCardVerification, queryParameters: {
      'FormNo': userFormNo,
    });

    if (response.statusCode == 200) {
      idCardData = json.decode(response.data);
      print(response.data);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<bool> updateGstWithImage({
    required String gstNo,
    required String nameAsGst,
    required String gstImageFile,
  }) async {
    loading = true;
    notifyListeners();

    try {
      var userId = await cache.getUserId();

      GstUpdateModel updatedGst = GstUpdateModel(
        gstNo: gstNo,
        nameAsGst: nameAsGst,
        gstImgData: gstImageFile, // Already Base64
      );

      print("📡 Sending API Request: ${jsonEncode(updatedGst.toJson())}");

      final response = await _apiClient.dio.post(
        ApiUrls.gstUpdate,
        data: jsonEncode(updatedGst.toJson()),
        queryParameters: {
          "distno": '$userId',
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': ApiConfig.getBasicAuth(),
          },
        ),
      );

      print("📥 API Response: ${response.data}");

      if (response.statusCode == 200) {
        print("🎉 GST Info Updated Successfully!");
        return true;
      } else {
        print("❌ API Error: ${response.data}");
        return false;
      }
    } catch (e) {
      print("❌ Exception: $e");
      return false;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  fetchCurrentMonthBusiness() async {
    var userId = await cache.getUserId();

    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getCurrentMonthBusiness,
      params: {"distno": '$userId'},
    );

    print('API Response: ${response.toString()}');

    if (response.statusCode == 200) {
      print('Raw Response Data: ${response.data}');

      currentMonthBusinessStatusModel =
          CurrentMonthBusinessStatusModel.fromJson(response.data);

      print('Parsed Model Data: $currentMonthBusinessStatusModel');
      notifyListeners();
    }
  }

  Future<void> fetchDownLineAllTable({
    required String strDate,
    required String endDate,
    required String status,
  }) async {
    var userId = await cache.getUserId();

    // *Purane data ko clear karo API call karne se pehle*
    downLineAllModel.clear();
    notifyListeners();

    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getDownlineAll,
        params: {
          "distno": '$userId',
          "str_date": strDate,
          "end_date": endDate,
          "status": status
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is List) {
          downLineAllModel = (response.data as List)
              .map((e) => DownLineAllModel.fromJson(e))
              .toList();

          print('DownLine All List Table data: $downLineAllModel');
        } else {
          print('Unexpected data format: ${response.data}');
        }
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load DownLine All table: $e');
    }
  }

  Future<void> fetchMeetingViewTable() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getMeetingView,
        params: {
          "distno": '$userId',
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is List) {
          meetingViewModel = (response.data as List)
              .map((e) => MeetingViewModel.fromJson(e))
              .toList();

          print('Meeting View List Table data: $MeetingViewModel');
        } else {
          print('Unexpected data format: ${response.data}');
        }
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load Meeting View List table: $e');
    }
  }

  Future<void> fetchOffers() async {
    var userId = await cache.getUserId();
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getMyOffers,
        params: {
          "distno": '$userId',
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is List) {
          myOffersModel = (response.data as List)
              .map((e) => MyOffersModel.fromJson(e))
              .toList();

          print('My Offers data: $MyOffersModel');
        } else {
          print('Unexpected data format: ${response.data}');
        }
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load MMy Offers: $e');
    }
  }

  Future<String> uploadImage(Uint8List imageData) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse("https://hoperiseapi.hoprise.com/upload"),
      );

      request.files.add(http.MultipartFile.fromBytes(
        'file',
        imageData,
        filename: 'document.jpg',
      ));

      var response = await request.send();

      if (response.statusCode == 200) {
        var responseData = await response.stream.bytesToString();
        var jsonData = jsonDecode(responseData);
        return jsonData['fileUrl'];
      } else {
        throw Exception("Failed to upload image.");
      }
    } catch (e) {
      throw Exception("Error uploading image: $e");
    }
  }

  Future<Response> updateKycDocument({
    required String imgData,
    required String documentName,
    required String distno,
    required int documentId,
    required String documentNo,
  }) async {
    loading = true;
    notifyListeners();

    try {
      var userId = await cache.getUserId();
      UpdateKycDocumentFileModel kycData = UpdateKycDocumentFileModel(
        distno: double.parse(userId),
        documentsList: [
          DocumentsList(
            documentId: documentId,
            documentName: documentName,
            documentNo: documentNo,
            imgData: imgData,
          ),
        ],
      );

      print("📤 Uploading KYC Data: ${kycData.toJson()}");

      final response = await _apiClient.dio.post(
        "https://hoperiseapi.hoprise.com/Dashboard/documents_update",
        data: kycData.toJson(),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': ApiConfig.getBasicAuth(),
          },
        ),
      );

      if (response.statusCode == 200) {
        print("✅ Image updated successfully!");
        return response;
      } else {
        print("❌ API Error: ${response.data}");
        throw Exception("Failed to update KYC document.");
      }
    } catch (e) {
      print("❌ API Error: $e");
      rethrow;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<String> getUserId() async {
    var userId = await cache.getUserId();
    return userId;
  }

  List<OrderTrackingModel> getordertrackingmodel = List.empty(growable: true);
  List<TodayCurrentBusinessModel> gettodaybusinessmodel =
  List.empty(growable: true);

  Future<void> gettodayCurrentbusinessdata() async {
    try {
      var userId = await cache.getUserId();
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.todaybusinessUrl,
        params: {
          "distno": '$userId',
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');
        gettodaybusinessmodel =
        List<TodayCurrentBusinessModel>.from(response.data.map((e) {
          print('Today Business Data: $e');
          return TodayCurrentBusinessModel.fromJson(e);
        }));
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load Today Current Business Data: $e');
    }
  }

  Future<void> gettrackingorderData() async {
    try {
      var userId = await cache.getUserId();
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getOrderHistory,
        params: {
          "distno": '$userId',
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is List) {
          getordertrackingmodel = List<OrderTrackingModel>.from(
            response.data.map((e) => OrderTrackingModel.fromJson(e)),
          );
        } else {
          getordertrackingmodel = [
            OrderTrackingModel.fromJson(response.data),
          ];
        }

        print('Today Order Trackings Data: $getordertrackingmodel');
      }

      notifyListeners();
    } catch (e) {
      print('Failed to load Order Tracking Data: $e');
    }
  }

  List<AddMeetingReqModel> getaddmeetingmodel = List.empty(growable: true);

  Future<List<AddMeetingReqModel>> getaddnewmeetingdata() async {
    try {
      var userId = await cache.getUserId();
      print("User Id:$userId");

      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.traningrequrl,
        params: {
          "distno": '$userId',
        },
      );

      List<AddMeetingReqModel> getaddmeetingmodel = [];

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is List) {
          getaddmeetingmodel = List<AddMeetingReqModel>.from(
            response.data.map((e) => AddMeetingReqModel.fromJson(e)),
          );
        } else {
          getaddmeetingmodel = [
            AddMeetingReqModel.fromJson(response.data),
          ];
        }

        print('Add New Meeting Data : $getaddmeetingmodel');
        notifyListeners();
      }

      return getaddmeetingmodel;
    } catch (e) {
      print('Failed to load Add Meeting data: $e');

      return [];
    }
  }

  Future<void> fetchIntroducerTeamTable({
    String strDate = '',
    String endDate = '',
    String distno = "",
  }) async {
    try {
      int distnoInt = 0;

      if (distno.isNotEmpty) {
        try {
          distno = distno.split('.').first;

          distnoInt = int.parse(distno);
        } catch (e) {
          print('Error parsing distno: $e');
          distnoInt = 0;
        }
      }

      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getintroducerteamUrl,
        params: {
          "distno": '$distnoInt',
          "str_date": strDate,
          "end_date": endDate,
        },
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is Map<String, dynamic>) {
          final teamDetails = response.data['team_details'] as List<dynamic>?;

          if (teamDetails != null && teamDetails.isNotEmpty) {
            getintroducerteammodel = teamDetails
                .map((e) => IntroducerTeamModel.fromJson(e))
                .toList();
            print(
                'Sponsor team report List Table data: $getintroducerteammodel');
          } else {
            print('No team details found in the response.');
            getintroducerteammodel = [];
          }
        } else {
          print('Unexpected data format: ${response.data}');
          getintroducerteammodel = [];
        }
      }
    } catch (e) {
      print('Failed to load sponsor team report List table: $e');
      getintroducerteammodel = [];
    }
    notifyListeners();
  }

  Future<bool> updateMultipleKycDocuments(
      List<Map<String, dynamic>> documents) async {
    try {
      var userId = await cache.getUserId();
      if (userId == null || userId.isEmpty) {
        print("User ID not found");
        return false;
      }

      Map<String, dynamic> requestBody = {
        "distno": userId.toString(),
        "documentsList": documents,
      };

      print("Request Payload: ${jsonEncode(requestBody)}");

      final response = await _apiClient.dio.post(
        "https://hoperiseapi.hoprise.com/Dashboard/documents_update",
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': ApiConfig.getBasicAuth(),
          },
        ),
        data: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        print("API Response: ${response.data}");
        return true;
      } else {
        print("API Error: ${response.data}");
        return false;
      }
    } catch (e) {
      print("Exception: $e");
      return false;
    }
  }

  Future<void> getRankCertificateData() async {
    try {
      var userId = await cache.getUserId();
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getrankcertificateurl,
        params: {"distno": '$userId'},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('Response Data: ${response.data}');

        if (response.data is List) {
          getrankcertificatemodel = response.data
              .map<GetRankCertificateModel>(
                  (e) => GetRankCertificateModel.fromJson(e))
              .toList();
        } else if (response.data is Map) {
          getrankcertificatemodel = [
            GetRankCertificateModel.fromJson(response.data)
          ];
        } else {
          getrankcertificatemodel = [];
        }

        print(
            'Parsed Rank Certificate Data: ${getrankcertificatemodel.length} items');
      } else {
        getrankcertificatemodel = [];
        print('API returned empty data.');
      }
    } catch (e) {
      print('Failed to load RankCertificate Data: $e');
      getrankcertificatemodel = [];
    }
    notifyListeners();
  }

  List<GetMatchingTeamReport> getmatchingteammodel = List.empty(growable: true);
  Future<void> fetchMatchingTeamReport({
    required String strDate,
    required String endDate,
    required String filterBy,
  }) async {
    var userId = await cache.getUserId();
    userId = userId.toString().split('.')[0];
    int userIdInt = int.tryParse(userId) ?? 0;

    String formattedStartDate =
    DateFormat('dd/MM/yyyy').format(DateTime.parse(strDate));
    String formattedEndDate =
    DateFormat('dd/MM/yyyy').format(DateTime.parse(endDate));

    print(
        'Fetching report for User ID: $userIdInt, Start Date: $formattedStartDate, End Date: $formattedEndDate, Filter: $filterBy');

    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getmatchingteamUrl,
        params: {
          "distno": userId.toString(),
          "str_date": formattedStartDate,
          "end_date": formattedEndDate,
          "filter_by": filterBy,
        },
      );

      print('API Response: ${response.data}');

      if (response.statusCode == 200) {
        var data = response.data;
        if (data != null && data is Map<String, dynamic>) {
          var LeftDetails = data['LSide_Team'];
          print('LSide_Team: $LeftDetails');
          var RightDetails = data['RSide_Team'];
          print('Right Side Team :$RightDetails');
          if (LeftDetails != null &&
              LeftDetails is List &&
              LeftDetails.isNotEmpty &&
              RightDetails != null &&
              RightDetails is List &&
              RightDetails.isNotEmpty) {
            List<GetMatchingTeamReport> reportList = [
              GetMatchingTeamReport.fromJson(data)
            ];
            print('Matching Team Report data: $reportList');
            getmatchingteammodel = reportList;
          } else {
            print('No team details found in the response.');
          }
        } else {
          print('Unexpected data format or LSide_Team is missing.');
        }
      } else {
        print('API call failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Failed to fetch matching team report data: $e');
    }
  }

  Future<ApiResponse> UpdateMeetingreqData({
    String? distno,
    String? datereq,
    String? presentrank,
    String? mobno,
    String? baseLocation,
    String? totalActiveId,
    String? lastMonthPayout,
    String? leaderUsername,
    String? leaderName,
    String? leaderMobileNo,
    String? tDate,
    String? tTime,
    String? tLocation,
    String? tVenue,
    String? totalExpected,
    String? totalDistributor,
    String? totalGuest,
    String? lastVisitMonth,
    String? hallRent,
    String? screenCharge,
    String? soundSys,
    String? waterFacility,
    String? totalAmount,
    String? businessDevelopment,
    String? productTraining,
    String? NDOP,
    String? LDP,
    String? paidTraining,
    String? highEndWorkshop,
    String? BOP,
    List<String> imgList = const [],
  }) async {
    loading = true;
    notifyListeners();

    try {
      var userId = await cache.getUserId();

      if (userId == null || userId.isEmpty) {
        throw Exception("User ID is missing.");
      }

      int? distno = int.tryParse(userId.replaceAll(RegExp(r'[^0-9]'), ''));
      int hallRentInt = int.tryParse(hallRent ?? "0") ?? 0;
      int screenChargeInt = int.tryParse(screenCharge ?? "0") ?? 0;
      int soundSysInt = int.tryParse(soundSys ?? "0") ?? 0;
      int waterFacilityInt = int.tryParse(waterFacility ?? "0") ?? 0;
      int totalAmountInt = int.tryParse(totalAmount ?? "0") ?? 0;

      String formatDate(String? dateString) {
        if (dateString == null || dateString.isEmpty) return "";
        try {
          DateTime date = DateTime.parse(dateString);
          return DateFormat("dd/MM/yyyy").format(date);
        } catch (e) {
          print("⚠ Invalid date format: $dateString");
          return "";
        }
      }

      String formattedReqDate = formatDate(datereq);
      String formattedTDate = formatDate(tDate);

      final response = await _apiClient.postRequestAPI(
        path: ApiUrls.updatemeetingviewUrl,
        data: {
          "distno": distno.toString(),
          "req_date": formattedReqDate,
          "present_rank": presentrank,
          "mobile_no": mobno,
          "base_location": baseLocation,
          "total_active_id": totalActiveId,
          "last_month_payout": lastMonthPayout,
          "leader_username": leaderUsername,
          "leader_name": leaderName,
          "leader_mobile_no": leaderMobileNo,
          "t_date": formattedTDate,
          "t_time": tTime,
          "t_location": tLocation,
          "t_venue": tVenue,
          "total_expected": totalExpected,
          "total_distributor": totalDistributor,
          "total_guest": totalGuest,
          "last_visit_month": lastVisitMonth,
          "hall_rent": hallRent,
          "screen_charge": screenCharge,
          "sound_sys": soundSys,
          "water_facility": waterFacility,
          "total_amount": totalAmount,
          "business_development": businessDevelopment,
          "product_training": productTraining,
          "NDOP": NDOP,
          "LDP": LDP,
          "paid_traing": paidTraining,
          "high_end_workshop": highEndWorkshop,
          "BOP": BOP,
          "ImgList": imgList,
        },
      );

      if (response.statusCode == 200) {
        print("✅ Meeting request updated successfully!");
      } else {
        print("❌ Error: ${response.data}");
      }
      loading = false;
      notifyListeners();
      return response;
    } catch (e) {
      loading = false;
      notifyListeners();
      rethrow;
    }
  }

  List<GetSupportTableModel> getsupportviewtablemodel =
  List.empty(growable: true);
  Future<void> fetchSupportViewTable() async {
    var userId = await cache.getUserId();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getSupportTableurl,
      params: {"distno": '$userId'},
    );
    if (response.statusCode == 200 && response.data != null) {
      print('Response Data: ${response.data}');

      if (response.data is List) {
        getsupportviewtablemodel = response.data
            .map<GetSupportTableModel>((e) => GetSupportTableModel.fromJson(e))
            .toList();
      } else if (response.data is Map) {
        getsupportviewtablemodel = [
          GetSupportTableModel.fromJson(response.data)
        ];
      } else {
        getsupportviewtablemodel = [];
      }

      print('New Ticket Data: ${getsupportviewtablemodel.length} items');
    } else {
      getsupportviewtablemodel = [];
      print('API returned empty data.');
    }
    notifyListeners();
  }

  List<WebUrlModel> weburlmodeldata = List.empty(growable: true);

  Future<void> fetchWebUrldata() async {
    var userId = await cache.getUserId();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getweburl,
      params: {"distno": '$userId'},
    );
    if (response.statusCode == 200 && response.data != null) {
      print('Response Data: ${response.data}');

      if (response.data is List) {
        weburlmodeldata = response.data
            .map<WebUrlModel>((e) => WebUrlModel.fromJson(e))
            .toList();
      } else if (response.data is Map) {
        weburlmodeldata = [WebUrlModel.fromJson(response.data)];
      } else {
        weburlmodeldata = [];
      }

      print('Web Url Data: ${weburlmodeldata.length} items');
    } else {
      weburlmodeldata = [];
      print('API returned empty data.');
    }
    notifyListeners();
  }

  List<PlacementStatusModel> getplacementstausmodel =
  List.empty(growable: true);
  Future<ApiResponse> fetchPlacementStatusdata(
      {required String joinside, required String distno}) async {
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getPlacementjoinUrl,
        params: {
          "distno": distno,
          "join_side": joinside,
        },
      );
      print("Joinside : $distno");
      print("Joinside : $joinside");
      print('Response Data: ${response.data}');

      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        getplacementstausmodel = [PlacementStatusModel.fromJson(response.data)];
        notifyListeners();
      } else {
        getplacementstausmodel = [];
        notifyListeners();
      }

      return response;
    } catch (e) {
      getplacementstausmodel = [];
      notifyListeners();
      print('Error fetching data: $e');

      return ApiResponse(
        statusCode: 500,
        data: {},
      );
    }
  }

  // Future<void> fetchIntroducerTeasmReportTableShow({
  //   String strDate = '',
  //   String endDate = '',
  //   String distno = "",
  // }) async {
  //   try {
  //     int distnoInt = 0;
  //
  //     if (distno.isNotEmpty) {
  //       try {
  //         distno = distno.split('.').first;
  //
  //         distnoInt = int.parse(distno);
  //       } catch (e) {
  //         print('Error parsing distno: $e');
  //         distnoInt = 0;
  //       }
  //     }
  //
  //     final response = await _apiClient.getRequestAPI(
  //       path: ApiUrls.getintroducerteamUrl,
  //       params: {
  //         "distno": '$distnoInt',
  //         "str_date": strDate,
  //         "end_date": endDate,
  //       },
  //     );
  //
  //     if (response.statusCode == 200) {
  //       print('Response Data: ${response.data}');
  //
  //       if (response.data is Map<String, dynamic>) {
  //         final teamDetails = response.data['team_details'] as List<dynamic>?;
  //
  //         if (teamDetails != null && teamDetails.isNotEmpty) {
  //           getintroducerteammodel = teamDetails
  //               .map((e) => IntroducerTeamModel.fromJson(e))
  //               .toList();
  //           print(
  //               'Introducer team report List Table data: $getintroducerteammodel');
  //         } else {
  //           print('No team details found in the response.');
  //           getintroducerteammodel = [];
  //         }
  //       } else {
  //         print('Unexpected data format: ${response.data}');
  //         getintroducerteammodel = [];
  //       }
  //     }
  //   } catch (e) {
  //     print('Failed to load sponsor team report List table: $e');
  //     getintroducerteammodel = [];
  //   }
  //   notifyListeners();
  // }

  OrderDetailModel? orderDetailData;

  Future<void> fetchViewOrderDetails({required String orderNo}) async {
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.viewOrderdetail,
        params: {"order_no": orderNo},
      );

      if (response.statusCode == 200) {
        var data = response.data;

        print('API Response: $data');

        // Directly parse single object
        if (data != null && data is Map<String, dynamic>) {
          orderDetailData = OrderDetailModel.fromJson(data);
        } else {
          orderDetailData = null;
          print("Invalid response format.");
        }
      } else {
        print("API Response Status: ${response.statusCode}");
        orderDetailData = null;
      }
    } catch (e) {
      print('Failed to load View Order table: $e');
      orderDetailData = null;
    }

    notifyListeners();
  }
  late BuildContext _context;

  void setContext(BuildContext context) {
    _context = context;
  }

  BuildContext get context => _context;
}