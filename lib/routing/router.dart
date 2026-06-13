

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hoprise/screens/Distributor/about_myself_screen/gstin_update_screen.dart';
import 'package:hoprise/screens/Distributor/about_myself_screen/id_card_screen.dart';
import 'package:hoprise/screens/Distributor/about_myself_screen/kyc_update_screen.dart';
import 'package:hoprise/screens/Distributor/about_myself_screen/rank_certificate_screen.dart';
import 'package:hoprise/screens/Distributor/about_myself_screen/welcome_letter_screen.dart';
import 'package:hoprise/screens/Distributor/dashboard_webview_screen.dart';
import 'package:hoprise/screens/Distributor/meeting_request-screen/add_new_request_screen.dart';
import 'package:hoprise/screens/Distributor/meeting_request-screen/meeting_view_screen.dart';
import 'package:hoprise/screens/Distributor/my_account_screen/upi_fund_qr_code.dart';
import 'package:hoprise/screens/Distributor/my_account_screen/upi_fund_request_screen.dart';
import 'package:hoprise/screens/Distributor/my_income_report_screen/matching_income_print_screen.dart';
import 'package:hoprise/screens/Distributor/my_income_report_screen/matching_income_screen.dart';
import 'package:hoprise/screens/Distributor/my_income_report_screen/monthly_combined_income_screen.dart';
import 'package:hoprise/screens/Distributor/my_income_report_screen/repurchase_income_screen.dart';
import 'package:hoprise/screens/Distributor/my_income_report_screen/reward_income_screen.dart';
import 'package:hoprise/screens/Distributor/my_order_screen/cart_screen_quick_buy.dart';
import 'package:hoprise/screens/Distributor/my_order_screen/group_order_screen.dart';
import 'package:hoprise/screens/Distributor/my_order_screen/price_list_screen.dart';
import 'package:hoprise/screens/Distributor/my_order_screen/purchase_list_screen.dart';
import 'package:hoprise/screens/Distributor/my_order_screen/search_screen_quickbuy.dart';
import 'package:hoprise/screens/Distributor/my_order_screen/successful_screen_quickbuy.dart';
import 'package:hoprise/screens/Distributor/my_order_screen/tree_view.dart';
import 'package:hoprise/screens/Distributor/my_order_screen/wishlist_screen_quick_buy.dart';
import 'package:hoprise/screens/Distributor/my_team_screen/current_month_business_status_screen.dart';
import 'package:hoprise/screens/Distributor/my_team_screen/direct_sponsor_id_screen.dart';
import 'package:hoprise/screens/Distributor/my_team_screen/direct_tree_screen.dart';
import 'package:hoprise/screens/Distributor/my_team_screen/diva_club_member_screen.dart';
import 'package:hoprise/screens/Distributor/my_team_screen/downline_all_screen.dart';
import 'package:hoprise/screens/Distributor/my_team_screen/introducer_team_report_screen.dart';
import 'package:hoprise/screens/Distributor/my_team_screen/matching_team_report_screen.dart';
import 'package:hoprise/screens/Distributor/my_team_screen/rank_calculator_screen.dart';
import 'package:hoprise/screens/Distributor/my_team_screen/sponsor_team_report_screen.dart';
import 'package:hoprise/screens/PAYMENT/purchase_account_payment_method.dart';

import '../main.dart';
import '../model/address_model.dart';
import '../model/order_list_model.dart';
import '../screens/Distributor/DISTRIBUTOR_SUPPORT/consumer_sale_screen.dart';
import '../screens/Distributor/DISTRIBUTOR_SUPPORT/distributor_support_screen.dart';
import '../screens/Distributor/DISTRIBUTOR_SUPPORT/latest_update_screen.dart';
import '../screens/Distributor/USER_DASHBOARD/booster_bonus_package_status.dart';
import '../screens/Distributor/USER_DASHBOARD/business_status_screen.dart';
import '../screens/Distributor/USER_DASHBOARD/loyalty_program_status.dart';
import '../screens/Distributor/USER_DASHBOARD/loyalty_programme_screen.dart';
import '../screens/Distributor/USER_DASHBOARD/my_goal_setting_screen.dart';
import '../screens/Distributor/about_myself_screen/change_password_screen.dart';
import '../screens/Distributor/about_myself_screen/profile_screen.dart';
import '../screens/Distributor/meeting_request-screen/personal_details_screen.dart';
import '../screens/Distributor/menu_bar_screen.dart';
import '../screens/Distributor/my_account_screen/account_summary_data_table_view.dart';
import '../screens/Distributor/my_account_screen/account_summary_screen.dart';
import '../screens/Distributor/my_account_screen/bank_deposit_screen.dart';
import '../screens/Distributor/my_account_screen/bank_depositview_screen.dart';
import '../screens/Distributor/my_account_screen/shopping_voucher_screen.dart';
import '../screens/Distributor/my_details_screen.dart';
import '../screens/Distributor/my_order_screen/cart_screen_group_order.dart';
import '../screens/Distributor/my_order_screen/category_screen_group_order.dart';
import '../screens/Distributor/my_order_screen/category_screen_quickbuy.dart';
import '../screens/Distributor/my_order_screen/offer_product_screen_group_order.dart';
import '../screens/Distributor/my_order_screen/product_category_group_order_screen.dart';
import '../screens/Distributor/my_order_screen/product_category_quickbuy_screen.dart';
import '../screens/Distributor/my_order_screen/product_detail_group_order.dart';
import '../screens/Distributor/my_order_screen/product_detail_screen_quick_buy.dart';
import '../screens/Distributor/my_order_screen/product_offer_section_quickbuy.dart';
import '../screens/Distributor/my_order_screen/quick_buy_screen.dart';
import '../screens/Distributor/my_order_screen/search_screen_group_order.dart';
import '../screens/Distributor/my_order_screen/view_order_screen.dart';
import '../screens/Distributor/my_team_screen/direct_introduce_id_screen.dart';

import '../screens/LOGIN/forgot_password_screen.dart';
import '../screens/LOGIN/otp_screen.dart';
import '../screens/MY_ACCOUNT/address_screen.dart';
import '../screens/MY_ACCOUNT/user_delete_screen.dart';
import '../screens/MY_ACCOUNT/user_profile_screen.dart';
import '../screens/PAYMENT/payment_screen_group_order.dart';
import '../screens/PAYMENT/payment_screen_quick_buy.dart';
import '../screens/PAYMENT/purchase_account_payment_method_Grouporder.dart';
import '../screens/SHOPPING/achievers_list_screen.dart';
import '../screens/SHOPPING/cart_screen.dart';
import '../screens/SHOPPING/category_screen.dart';
import '../screens/LOGIN/change_password_screen.dart';
import '../screens/LOGIN/customer_login_screen.dart';
import '../screens/LOGIN/distributor_login.dart';
import '../screens/LOGIN/distributor_signup.dart';
import '../screens/SHOPPING/home_screen.dart';
import '../screens/MY_ACCOUNT/my_account_screen.dart';
import '../screens/LOGIN/onboard_screen.dart';
import '../screens/MY_ACCOUNT/order/my_order_screen.dart';

import '../screens/PAYMENT/payment_screens.dart';
import '../screens/SHOPPING/product_detail_screen.dart';
import '../screens/LOGIN/splash.dart';
import '../screens/LOGIN/user_selection_screen.dart';
import '../screens/MY_ACCOUNT/wishlist_screen.dart';
import '../screens/SHOPPING/search_screen.dart';
import '../screens/custom_bottom_navigation.dart';
import '../screens/notification_screen.dart';
import '../screens/notification_show_screen.dart';
import '../widgets/error_utils.dart';
import '../widgets/webView.dart';
import 'app_pages.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

GoRouter? _router;

GoRouter get router {
  if (_router == null) {
    throw Exception('Router has not been initialized yet.');
  }
  return _router!;
}
GoRouter buildRouter(BuildContext context, String initialRoute) {
  _router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: initialRoute,
    debugLogDiagnostics: true,
    routes: [
      ///common routes

      GoRoute(
        path: AppPages.splashPath,
        name: AppPages.splashPath,
        builder: (context, state) {
          return SplashScreen();
        },
      ),
      GoRoute(
        path: AppPages.customerLogin,
        name: AppPages.customerLogin,
        builder: (context, state) {
          return CustomerLoginScreen();
        },
      ),
      // GoRoute(
      //   path: '${AppPages.otp}/:mobile',
      //   name: AppPages.otp,
      //   builder: (context, state) {
      //     String mobile = state.pathParameters['mobile'] ?? '';
      //     return OTPScreen(
      //       mobile: mobile,
      //     );
      //   },
      // ),

      GoRoute(
        path: AppPages.onboard,
        name: AppPages.onboard,
        builder: (context, state) {
          return const OnBoardingScreen();
        },
      ),
      GoRoute(
        path: AppPages.customerSelection,
        name: AppPages.customerSelection,
        builder: (context, state) {
          return const CustomerSelectionScreen();
        },
      ),
      GoRoute(
        path: AppPages.distributorLogin,
        name: AppPages.distributorLogin,
        builder: (context, state) {
          return const DistributorLoginScreen();
        },
      ),
      GoRoute(
        path: AppPages.distributorSignUp,
        name: AppPages.distributorSignUp,
        builder: (context, state) {
          return const DistributorSignUpScreen();
        },
      ),
      GoRoute(
        path: AppPages.forgotPassword,
        name: AppPages.forgotPassword,
        builder: (context, state) {
          return const ForgotPasswordScreen();
        },
      ),
      GoRoute(
        path: "${AppPages.CategoryScreen}/:name",
        name: AppPages.CategoryScreen,
        builder: (context, state) {
          String name = state.pathParameters['name'] ?? '';
          // var category =
          //     CategoryModel.fromJson(ErrorUtils.convertBase64ToJson(model));
          return CategoryScreen(
            name: name,
          );
        },
      ),
      GoRoute(
        path: "${AppPages.CategoryScreenQuickBuy}/:name",
        name: AppPages.CategoryScreenQuickBuy,
        builder: (context, state) {
          String name = state.pathParameters['name'] ?? '';
          // var category =
          //     CategoryModel.fromJson(ErrorUtils.convertBase64ToJson(model));
          return CategoryScreenQuickBuy(
            name: name,
          );
        },
      ),
      GoRoute(
        path: "${AppPages.CategoryScreenGroupOrder}/:name",
        name: AppPages.CategoryScreenGroupOrder,
        builder: (context, state) {
          String name = state.pathParameters['name'] ?? '';
          // var category =
          //     CategoryModel.fromJson(ErrorUtils.convertBase64ToJson(model));
          return CategoryScreenGroupOrder(
            name: name,
          );
        },
      ),
      GoRoute(
        path: AppPages.home,
        name: AppPages.home,
        builder: (context, state) {
          return const HomeScreen();
        },
      ),
      GoRoute(
        path: AppPages.paymentScreens,
        name: AppPages.paymentScreens,
        builder: (context, state) {
          return PayUScreen();
        },
      ),
      GoRoute(
        path: AppPages.paymentScreensQuickBuy,
        name: AppPages.paymentScreensQuickBuy,
        builder: (context, state) {
          return PayUScreenQuickBUY();
        },
      ),
      GoRoute(
        path: AppPages.successScreen,
        name: AppPages.successScreen,
        builder: (context, state) {
          // state.extra se data le rahe hain
          final data = state.extra as Map<String, dynamic>?;

          return SuccessfulScreen(
            totalFBVRBV: data?['totalFBVRBV'] ?? 0,
            totalOrderAmount: data?['totalOrderAmount'] ?? 0,
          );
        },
      ),


      GoRoute(
        path: AppPages.paymentScreensGroupOrder,
        name: AppPages.paymentScreensGroupOrder,
        builder: (context, state) {
          return PaymentScreenGroupOrder();
        },
      ),
      GoRoute(
        path: AppPages.MenuBarScreen,
        name: AppPages.MenuBarScreen,
        builder: (context, state) {
          return MenuBarScreen();
        },
      ),
      GoRoute(
        path: "${AppPages.achieversListScreen}/:offerId",
        name: AppPages.achieversListScreen,
        builder: (context, state) {
          String id = state.pathParameters['offerId'] ?? '';
          return AchieversListScreen(
            id: id,
          );
        },
      ),
      GoRoute(
        path: AppPages.achieversListBanner,
        name: AppPages.achieversListBanner,
        builder: (context, state) {
          // String id = state.pathParameters['offerId'] ?? '';
          return const AchieversListBanner();
        },
      ),
      GoRoute(
        path: '${AppPages.AddNewAddressScreen}/:edit/:model',
        name: AppPages.AddNewAddressScreen,
        builder: (context, state) {
          String model = state.pathParameters['model'] ?? '';
          String isEdit = state.pathParameters['edit'] ?? '';
          var address = model.isNotEmpty
              ? AddressModel.fromJson(ErrorUtils.convertBase64ToJson(model))
              : AddressModel();
          return AddNewAddressScreen(
            isEdit: isEdit.contains('edit') ? true : false,
            address: address,
          );
        },
      ),
      GoRoute(
        path: AppPages.WishlistScreen,
        name: AppPages.WishlistScreen,
        builder: (context, state) {
          return const WishlistScreen();
        },
      ),
      GoRoute(
        path: AppPages.WishlistScreenQuickBuy,
        name: AppPages.WishlistScreenQuickBuy,
        builder: (context, state) {
          return const WishlistScreenQuickBuy();
        },
      ),
      GoRoute(
        path: AppPages.AddressScreen,
        name: AppPages.AddressScreen,
        builder: (context, state) {
          return const AddressScreen(
            isShowAppBar: true,
          );
        },
      ),
      GoRoute(
        path: AppPages.bankdepositview,
        name: AppPages.bankdepositview,
        builder: (context, state) {
          return const BankDepositViewScreen();
        },
      ),
      GoRoute(
        path: AppPages.searchSectionsQuickBuy,
        name: AppPages.searchSectionsQuickBuy,
        builder: (context, state) {
          return SearchSectionsQuickBuy();
        },
      ),
      GoRoute(
        path: AppPages.searchSectionsGroupOrder,
        name: AppPages.searchSectionsGroupOrder,
        builder: (context, state) {
          return SearchSectionsGroupOrder();
        },
      ),
      GoRoute(
        path: AppPages.purchaseAccountPaymentMethod,
        name: AppPages.purchaseAccountPaymentMethod,
        builder: (context, state) {
          return PurchaseAccountPaymentMethod();
        },
      ),

      GoRoute(
        path: AppPages.purchaseAccountPaymentMethodGroupOrder,
        name: AppPages.purchaseAccountPaymentMethodGroupOrder,
        builder: (context, state) {
          return PurchaseAccountPaymentMethodGrouporder();
        },
      ),
      // GoRoute(
      //   path: AppPages.placementTreeView,
      //   name: AppPages.placementTreeView, // <- must match the name used in pushNamed
      //   builder: (context, state) {
      //     final userId = state.extra as String;
      //     return PlacementTreeView(userId: userId);
      //   },
      // ),


      // GoRoute(
      //   path: AppPages.placementTreeData,
      //   name: AppPages.placementTreeData,
      //   builder: (context, state) {
      //
      //     return PlacementTreeData();
      //   },
      // ),
      GoRoute(
        path: AppPages.CustomBottomNavBar,
        name: AppPages.CustomBottomNavBar,
        builder: (context, state) {
          return const CustomBottomNavBar();
        },
      ),
      GoRoute(
        path: "${AppPages.productDetailScreen}/:id",
        name: AppPages.productDetailScreen,
        builder: (context, state) {
          String id = state.pathParameters['id'] ?? '';
          return ProductDetailScreen(id: id);
        },
      ),
      GoRoute(
        path: "${AppPages.productDetailScreenQuickBuy}/:id",
        name: AppPages.productDetailScreenQuickBuy,
        builder: (context, state) {
          String id = state.pathParameters['id'] ?? '';
          return ProductDetailScreenQuickBuy(id: id);
        },
      ),
      GoRoute(
        path: "${AppPages.productDetailScreenGroupOrder}/:id",
        name: AppPages.productDetailScreenGroupOrder,
        builder: (context, state) {
          String id = state.pathParameters['id'] ?? '';
          return ProductDetailScreenGroupOrder(id: id);
        },
      ),
      GoRoute(
        path: AppPages.accountSummaryTable,
        name: AppPages.accountSummaryTable,
        builder: (context, state) {
          return AccountSummaryDataTableView();
        },
      ),
      GoRoute(
        path: AppPages.UserProfileScreen,
        name: AppPages.UserProfileScreen,
        builder: (context, state) {
          return const UserProfileScreen();
        },
      ),
      GoRoute(
        path: AppPages.UserDeleteScreen,
        name: AppPages.UserDeleteScreen,
        builder: (context, state) {
          return const UserDeleteScreen();
        },
      ),
      GoRoute(
        path: AppPages.MyAccountScreen,
        name: AppPages.MyAccountScreen,
        builder: (context, state) {
          return const MyAccountScreen();
        },
      ),
      GoRoute(
        path: AppPages.CartScreen,
        name: AppPages.CartScreen,
        builder: (context, state) {
          return const CartScreen();
        },
      ),
      GoRoute(
        path: AppPages.NotificationScreen,
        name: AppPages.NotificationScreen,
        builder: (context, state) {
          return const NotificationScreen();
        },
      ),
      GoRoute(
        path: '/notification/:msgId',
        name: AppPages.NotificationShowScreen,
        builder: (context, state) {
          final msgId = state.pathParameters['msgId']!;
          return NotificationShowScreen(msgId: msgId);
        },
      ),


      GoRoute(
        path: AppPages.cartScreenQuickBuy,
        name: AppPages.cartScreenQuickBuy,
        builder: (context, state) {
          return CartScreenQuickBuy();
        },
      ),
      GoRoute(
        path: AppPages.cartScreenGroupOrder,
        name: AppPages.cartScreenGroupOrder,
        builder: (context, state) {
          return CartScreenGroupOrder();
        },
      ),
      GoRoute(
        path: AppPages.productOfferSectionQuickBuy,
        name: AppPages.productOfferSectionQuickBuy,
        builder: (context, state) {
          return OfferProductsScreen();
        },
      ),
      GoRoute(
        path: AppPages.productOfferSectionGroupOrder,
        name: AppPages.productOfferSectionGroupOrder,
        builder: (context, state) {
          return OfferProductScreenGroupOrder();
        },
      ),
      GoRoute(
        path: AppPages.ChangePasswordScreen,
        name: AppPages.ChangePasswordScreen,
        builder: (context, state) {
          return const ChangePasswordScreen();
        },
      ),
      GoRoute(
        path: AppPages.OrderDetailsPage,
        name: AppPages.OrderDetailsPage,
        builder: (context, state) {
          return OrderDetailsPage();
        },
      ),
      GoRoute(
        path: AppPages.MyOrderScreen,
        name: AppPages.MyOrderScreen,
        builder: (context, state) {
          return const MyOrderScreen();
        },
      ),
      GoRoute(
        path: AppPages.searchScreen,
        name: AppPages.searchScreen,
        builder: (context, state) {
          return const SearchScreen();
        },
      ),
      GoRoute(
        path: AppPages.searchScreenQuickBuy,
        name: AppPages.searchScreenQuickBuy,
        builder: (context, state) {
          return const SearchScreenQuickbuy();
        },
      ),
      GoRoute(
        path: AppPages.searchScreenGroupOrder,
        name: AppPages.searchScreenGroupOrder,
        builder: (context, state) {
          return const SearchScreenGroupOrder();
        },
      ),
      GoRoute(
        path: AppPages.webView + '/:title/:url',
        name: AppPages.webView,
        builder: (context, state) {
          String title = state.pathParameters['title'] ?? '';
          String url = state.pathParameters['url'] ?? '';

          return WebViewPage(
            title: title,
            url: url,
          );
        },
      ),

      ///Distributor

      // GoRoute(
      //   path: AppPages.buyShopping,
      //   name: AppPages.buyShopping,
      //   builder: (context, state) {
      //     return const BuyShoppingScreen();
      //   },
      // ),
      GoRoute(
        path: AppPages.buyvoucher,
        name: AppPages.buyvoucher,
        builder: (context, state) {
          return const ShoppingVoucherScreen();
        },
      ),
      GoRoute(
        path: AppPages.upiFundRequest,
        name: AppPages.upiFundRequest,
        builder: (context, state) {
          return const UpiFundRequestScreen();
        },
      ),
      GoRoute(
        path: AppPages.qrcodeScreen,
        name: AppPages.qrcodeScreen,
        builder: (context, state) {
          final qrList = state.extra as List<GetUpiFundModel>? ??
              []; // Ensure it gets a list
          return UpiFundQrCode(qrList: qrList);
        },
      ),

      GoRoute(
        path: AppPages.bankaccount,
        name: AppPages.bankaccount,
        builder: (context, state) {
          return const BankDepositScreen();
        },
      ),

      GoRoute(
        path: AppPages.accountsummary,
        name: AppPages.accountsummary,
        builder: (context, state) {
          return const AccountSummaryScreen();
        },
      ),

      GoRoute(
        path: AppPages.quickbuy,
        name: AppPages.quickbuy,
        builder: (context, state) {
          return QuickBuyScreen();
        },
      ),
      GoRoute(
        path: AppPages.groupOder,
        name: AppPages.groupOder,
        builder: (context, state) {
          return const GroupOrderScreen();
        },
      ),
      GoRoute(
        path: AppPages.vieworder,
        name: AppPages.vieworder,
        builder: (context, state) {
          return const ViewOrderScreen();
        },
      ),
      GoRoute(
        path: AppPages.purchaselist,
        name: AppPages.purchaselist,
        builder: (context, state) {
          return const PurchaseListScreen();
        },
      ),
      GoRoute(
        path: AppPages.pricelist,
        name: AppPages.pricelist,
        builder: (context, state) {
          return const PriceListScreen();
        },
      ),
      GoRoute(
        path: AppPages.matchingIncome,
        name: AppPages.matchingIncome,
        builder: (context, state) {
          return const MatchingIncomeScreen();
        },
      ),
      GoRoute(
        path: AppPages.repurchaseIncome,
        name: AppPages.repurchaseIncome,
        builder: (context, state) {
          return const RepurchaseIncomeScreen();
        },
      ),
      GoRoute(
        path: AppPages.monthlyIncome,
        name: AppPages.monthlyIncome,
        builder: (context, state) {
          return const MonthlyCombinedIncomeScreen();
        },
      ),
      GoRoute(
        path: AppPages.rewardIncome,
        name: AppPages.rewardIncome,
        builder: (context, state) {
          return const RewardIncomeScreen();
        },
      ),
      GoRoute(
        path: AppPages.personalDetails,
        name: AppPages.personalDetails,
        builder: (context, state) {
          return PersonalDetailScreen(
            onNext: () {
              // Define what should happen when the onNext callback is triggered
              print('Next button pressed!');
              // Example: Navigate to the next screen
              // context.pushNamed(AppPages.businessDetails);
            },
          );
        },
      ),
      GoRoute(
        path: AppPages.dashboardWebviewScreen + '/:url', // Use a dynamic path
        name: AppPages.dashboardWebviewScreen,
        builder: (context, state) {
          final url = state.pathParameters['url'] ??
              ''; // Fetch the URL parameter from the state
          return DashboardWebviewScreen(url: url); // Pass the URL to the screen
        },
      ),

      GoRoute(
        path: AppPages.sponsorTeamReport,
        name: AppPages.sponsorTeamReport,
        builder: (context, state) {
          return const SponsorTeamReportScreen();
        },
      ),

      GoRoute(
        path: '/matchingPrint/:payoutId', // Define the dynamic segment
        name: AppPages.matchingPrintScreen,
        builder: (context, state) {
          // Extract the payoutId from the path parameters and parse it to an int
          final payoutId = int.tryParse(state.pathParameters['payoutId']!) ??
              0; // Default to 0 if parsing fails

          // Return the screen with the extracted and parsed parameter
          return MatchingIncomePrintScreen(payoutId: payoutId);
        },
      ),

      GoRoute(
        path: AppPages.matchingTeamReport,
        name: AppPages.matchingTeamReport,
        builder: (context, state) {
          return const MatchingTeamReportScreen();
        },
      ),
      // GoRoute(
      //   path: AppPages.quickBuyTableScreen,
      //   name: AppPages.quickBuyTableScreen,
      //   builder: (context, state) {
      //     return const QuickbuyTableData();
      //   },
      // ),
      GoRoute(
        path: AppPages.rankCalculator,
        name: AppPages.rankCalculator,
        builder: (context, state) {
          return const RankCalculatorScreen();
        },
      ),
      GoRoute(
        path: AppPages.directSponsorId,
        name: AppPages.directSponsorId,
        builder: (context, state) {
          return const DirectSponsorIdScreen();
        },
      ),
      GoRoute(
        path: AppPages.directIntroducerId,
        name: AppPages.directIntroducerId,
        builder: (context, state) {
          return const DirectIntroduceIdScreen();
        },
      ),
      GoRoute(
        path: AppPages.downlineAll,
        name: AppPages.downlineAll,
        builder: (context, state) {
          return const DownlineAllScreen();
        },
      ),
      GoRoute(
        path: AppPages.introducerTeamReport,
        name: AppPages.introducerTeamReport,
        builder: (context, state) {
          return const IntroducerTeamReportScreen();
        },
      ),
      GoRoute(
        path: AppPages.currentMonthBusinessStatus,
        name: AppPages.currentMonthBusinessStatus,
        builder: (context, state) {
          return const CurrentMonthBusinessStatusScreen();
        },
      ),
      GoRoute(
        path: AppPages.divaClubMember,
        name: AppPages.divaClubMember,
        builder: (context, state) {
          return const DivaClubMemberScreen();
        },
      ),
      GoRoute(
        path: AppPages.placementTree,
        name: AppPages.placementTree,
        builder: (context, state) {
          return const PlacementTreeScreen();
        },
      ),


      GoRoute(
        path: AppPages.directTree,
        name: AppPages.directTree,
        builder: (context, state) {
          return const DirectTreeScreen();
        },
      ),
      GoRoute(
        path: AppPages.rankCertificate,
        name: AppPages.rankCertificate,
        builder: (context, state) {
          return const RankCertificateScreen();
        },
      ),
      GoRoute(
        path: AppPages.welcomeLetter,
        name: AppPages.welcomeLetter,
        builder: (context, state) {
          return const WelcomeLetterScreen();
        },
      ),
      GoRoute(
        path: AppPages.idCard,
        name: AppPages.idCard,
        builder: (context, state) {
          return const IDCardScreen();
        },
      ),
      GoRoute(
        path: AppPages.distributorProfile,
        name: AppPages.distributorProfile,
        builder: (context, state) {
          return const ProfileScreen();
        },
      ),
      GoRoute(
        path: AppPages.changePassword,
        name: AppPages.changePassword,
        builder: (context, state) {
          return const ChangePasswordScreen();
        },
      ),
      GoRoute(
        path: AppPages.kycUpdate,
        name: AppPages.kycUpdate,
        builder: (context, state) {
          return const KycUpdateScreen();
        },
      ),
      GoRoute(
        path: AppPages.gstinUpdate,
        name: AppPages.gstinUpdate,
        builder: (context, state) {
          return const GstinUpdateScreen();
        },
      ),
      GoRoute(
        path: AppPages.addNewRequest,
        name: AppPages.addNewRequest,
        builder: (context, state) {
          return const AddNewRequestScreen();
        },
      ),
      GoRoute(
        path: AppPages.meetingView,
        name: AppPages.meetingView,
        builder: (context, state) {
          return const MeetingViewScreen();
        },
      ),
      GoRoute(
        path: AppPages.distributorMyDetails,
        name: AppPages.distributorMyDetails,
        builder: (context, state) {
          return const MyDetailsScreen();
        },
      ),
      GoRoute(
        path: AppPages.businessStatus,
        name: AppPages.businessStatus,
        builder: (context, state) {
          return const BusinessStatusScreen();
        },
      ),
      GoRoute(
        path: AppPages.myGoalSetting,
        name: AppPages.myGoalSetting,
        builder: (context, state) {
          return const MyGoalSettingScreen();
        },
      ),

      GoRoute(
        path: AppPages.distributorSupport,
        name: AppPages.distributorSupport,
        builder: (context, state) {
          return const DistributorSupportScreen();
        },
      ),
      GoRoute(
        path: AppPages.distributorLatestUpdate,
        name: AppPages.distributorLatestUpdate,
        builder: (context, state) {
          return const LatestUpdateScreen();
        },
      ),
      GoRoute(
        path: AppPages.distributorConsumerSale,
        name: AppPages.distributorConsumerSale,
        builder: (context, state) {
          return const ConsumerSaleScreen();
        },
      ),
      GoRoute(
        path: AppPages.loyaltyProgramStatus,
        name: AppPages.loyaltyProgramStatus,
        builder: (context, state) {
          return const ProgramStatusTabBarScreen();
        },
      ),
      GoRoute(
        path: AppPages.boosterBonesPackageStatus,
        name: AppPages.boosterBonesPackageStatus,
        builder: (context, state) {
          return const BoosterBonusPackageStatus();
        },
      ),
      GoRoute(
        path: AppPages.loyaltyProgramme,
        name: AppPages.loyaltyProgramme,
        builder: (context, state) {
          return const LoyaltyProgrammeScreen();
        },
      ),
    ],

  );
  return _router!;
}
