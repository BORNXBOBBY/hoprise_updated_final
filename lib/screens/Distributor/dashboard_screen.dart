import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:hoprise/constants/assets.dart';
import 'package:hoprise/model/home_data_model.dart';
import 'package:hoprise/screens/Distributor/track_order_screen.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_cache.dart';
import '../../providers/distributor_provider.dart';
import '../../providers/loginProvider.dart';
import '../../providers/shopping_provider.dart';
import '../../routing/app_pages.dart';
import '../SHOPPING/home_screen.dart';
import 'dashboard_webview_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool showOrderHistory = false;
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        var user = await AppCache().getUserType();
        // await context.read<ShoppingProvider>().getCategoryList();
        if (AppCache().isUserLoggedIn()) {
          await context.read<LoginProvider>().getDisUserProfile();
        }
        await context.read<ShoppingProvider>().getHomeDataList();
        await context.read<DistributorProvider>().fetchWalletAccountSummary();
        await context.read<DistributorProvider>().fetchPayoutAccountSummary();
        await context.read<DistributorProvider>().fetchOrderHistory();
        await context.read<DistributorProvider>().fetchOffers();
        await context.read<DistributorProvider>().fetchMySelfDetails();
        // await context.read<ShoppingProvider>().getHomeDataList();
      },
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var loginProvider = Provider.of<LoginProvider>(context);
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final size = MediaQuery.of(context).size;
    showOrderHistory = distributorProvider.orderHistory.isNotEmpty;

    // Safely parse the unread count:
    final unreadCount = int.tryParse(
          distributorProvider.dashboardMyDetails?.unreadMsgPush ?? '0',
        ) ??
        0;
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: AppTheme.boxPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                Assets.appLogo,
                height: 50,
              ),
              AppTheme.verticalSpacing(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius:
                            BorderRadius.circular(AppTheme.radius * 4),
                        child: CachedNetworkImage(
                          height: 50,
                          width: 50,
                          imageUrl: loginProvider
                                  .distributorUserProfile?.profilePhoto ??
                              "",
                          fit: BoxFit.cover,
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        ),
                      ),
                      AppTheme.horizontalSpacing(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            loginProvider.distributorUserProfile?.distname ??
                                "",
                            style: context.textTheme.titleMedium,
                          ),
                          Text(
                            loginProvider.distributorUserProfile?.username ??
                                "",
                          ),
                          // Row(
                          //   children: [
                          //     Icon(Icons.diamond, color: Colors.grey),
                          //     Text(
                          //       loginProvider
                          //               .distributorUserProfile?.rankName ??
                          //           "",
                          //     ),
                          //   ],
                          // ),
                        ],
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () async {
                      await distributorProvider.fetchMySelfDetails();
                      context.pushNamed(AppPages.NotificationScreen);
                    },
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          padding: AppTheme.boxPadding / 2,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Icon(
                            Icons.notifications,
                            color: context.colorScheme.secondary,
                            size: 24,
                          ),
                        ),
                        if (unreadCount > 0)
                          Positioned(
                            top: -4,
                            right: -4,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 20,
                                minHeight: 16,
                              ),
                              child: Text(
                                unreadCount.toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              AppTheme.verticalSpacing(),
              if (distributorProvider.dashboardMyDetails != null)
                Image.network(
                  distributorProvider.dashboardMyDetails!.dashboardImgUrl,
                  fit: BoxFit.fill,
                  height: 180,
                ),

              AppTheme.verticalSpacing(mul: 2),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    // --- 1. My Profile Button ---
                    Expanded(
                      child: GestureDetector(
                        onTap: () => context.pushNamed(AppPages.distributorProfile),
                        child: Container(
                          height: 55, // Height thodi badhai hai behtar look ke liye
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F5E9), // Light Green Background
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: const Color(0xFF2E5941).withOpacity(0.2)),
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2E5941), // Dark Green Icon Box
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.person_outline_rounded, color: Colors.white, size: 22),
                              ),
                              const SizedBox(width: 10),
                              const Expanded(
                                child: Text(
                                  'My Profile',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF2E5941),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis, // Text overflow handle
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12), // Dono buttons ke beech gap

                    // --- 2. My Business Status Button ---
                    Expanded(
                      child: GestureDetector(
                        onTap: () => context.pushNamed(AppPages.distributorMyDetails),
                        child: Container(
                          height: 55,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F5E9),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: const Color(0xFF2E5941).withOpacity(0.2)),
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2E5941),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.analytics_outlined, color: Colors.white, size: 22), // Business icon change
                              ),
                              const SizedBox(width: 10),
                              const Expanded(
                                child: Text(
                                  'Business Status', // Text thoda short kiya taaki fit aaye
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF2E5941),
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AppTheme.verticalSpacing(mul: 3),
              // Container(
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       // Wallet Section
              //       Expanded(
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           mainAxisAlignment: MainAxisAlignment.start,
              //           children: [
              //             Text(
              //               'Wallet',
              //               style: context.textTheme.titleMedium,
              //             ),
              //             Container(
              //               padding: AppTheme.boxPadding,
              //               decoration: BoxDecoration(
              //                 borderRadius:
              //                     BorderRadius.circular(AppTheme.radius),
              //                 image: DecorationImage(
              //                   image: AssetImage(Assets.walletboximg),
              //                   fit: BoxFit.fill,
              //                 ),
              //               ),
              //               height:
              //                   270, // Adjust height or remove if not required
              //               child: Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   distributorProvider.accountSummary.isNotEmpty
              //                       ? Text(
              //                           '${distributorProvider.accountSummary[0]['acct_name']}\n₹ ${distributorProvider.accountSummary[0]['balance']}',
              //                           style: context.textTheme.titleMedium
              //                               ?.copyWith(
              //                             color: Colors.white,
              //                           ),
              //                         )
              //                       : Text('Loading...'),
              //                   AppTheme.verticalSpacing(),
              //                   // distributorProvider.accountSummary.length > 1
              //                   //     ? Text(
              //                   //         '${distributorProvider.accountSummary[1]['acct_name']}\n₹ ${distributorProvider.accountSummary[1]['balance']}',
              //                   //         style: context.textTheme.titleMedium,
              //                   //       )
              //                   //     : Text('Loading...'),
              //                 ],
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //
              //       // Payout Section
              //       Expanded(
              //         child: Padding(
              //           padding: AppTheme.boxPadding,
              //           child: Column(
              //             crossAxisAlignment: CrossAxisAlignment.start,
              //             mainAxisAlignment: MainAxisAlignment.start,
              //             children: [
              //               Text(
              //                 'Payout',
              //                 style: context.textTheme.titleMedium,
              //               ),
              //               AppTheme.horizontalSpacing(),
              //               // First Card in Payout
              //               Container(
              //                 padding: AppTheme.boxPadding,
              //                 decoration: BoxDecoration(
              //                   borderRadius:
              //                       BorderRadius.circular(AppTheme.radius),
              //                   image: DecorationImage(
              //                     image: AssetImage(Assets.payoutimgsecond),
              //                     fit: BoxFit.fill,
              //                   ),
              //                 ),
              //                 height: 150, // Adjust height if needed
              //                 child: Padding(
              //                   padding: AppTheme.boxPadding,
              //                   child: Column(
              //                     mainAxisAlignment:
              //                         MainAxisAlignment.spaceBetween,
              //                     crossAxisAlignment: CrossAxisAlignment.start,
              //                     children: [
              //                       Text(
              //                         distributorProvider
              //                                     .payoutSummary.isNotEmpty &&
              //                                 distributorProvider
              //                                             .payoutSummary[0]
              //                                         ['last_income_remark'] !=
              //                                     null &&
              //                                 distributorProvider
              //                                             .payoutSummary[0]
              //                                         ['last_income'] !=
              //                                     null
              //                             ? '${distributorProvider.payoutSummary[0]['last_income_remark']} '
              //                                 '${distributorProvider.payoutSummary[0]['last_income']}'
              //                             : 'Last Payout  ₹0.00',
              //                         style: context.textTheme.titleMedium,
              //                       )
              //                     ],
              //                   ),
              //                 ),
              //               ),
              //               AppTheme.verticalSpacing(),
              //               // Second Card in Payout
              //               Container(
              //                 padding: AppTheme.boxPadding,
              //                 decoration: BoxDecoration(
              //                   borderRadius:
              //                       BorderRadius.circular(AppTheme.radius),
              //                   image: const DecorationImage(
              //                     image: AssetImage(Assets.payoutomgfirst),
              //                     fit: BoxFit.fill,
              //                   ),
              //                 ),
              //                 height: 120, // Adjust height if needed
              //                 child: Padding(
              //                   padding: AppTheme.boxPadding,
              //                   child: Column(
              //                     mainAxisAlignment:
              //                         MainAxisAlignment.spaceBetween,
              //                     crossAxisAlignment: CrossAxisAlignment.start,
              //                     children: [
              //                       AppTheme.verticalSpacing(),
              //                       distributorProvider.payoutSummary.isNotEmpty
              //                           ? Text(
              //                               'Total Payment ₹ ${distributorProvider.payoutSummary[0]['total_income']}',
              //                               style:
              //                                   context.textTheme.titleMedium,
              //                             )
              //                           : const Text('Loading...'),
              //                     ],
              //                   ),
              //                 ),
              //               ),
              //             ],
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              // BrandSection(),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // --- 1. WALLET SECTION (Full Width Horizontal Card) ---
                        Text(
                          'Wallet Status',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2E5941),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF2E5941), Color(0xFF4A7c59)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF2E5941).withOpacity(0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  CircleAvatar(
                                    backgroundColor: Colors.white.withOpacity(0.2),
                                    child: const Icon(Icons.account_balance_wallet, color: Colors.white),
                                  ),
                                  const Icon(Icons.contactless_outlined, color: Colors.white54, size: 30),
                                ],
                              ),
                              const SizedBox(height: 30),
                              distributorProvider.accountSummary.isNotEmpty
                                  ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    distributorProvider.accountSummary[0]['acct_name']?.toUpperCase() ?? 'MAIN WALLET',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '₹ ${distributorProvider.accountSummary[0]['balance']}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 32,
                                    ),
                                  ),
                                ],
                              )
                                  : const Center(
                                child: CircularProgressIndicator(color: Colors.white),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        // --- 2. PAYOUT SECTION (Two Boxes in One Row) ---
                        Text(
                          'Payout Summary',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2E5941),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            // Box 1: Last Payout
                            Expanded(
                              child: _buildGreenPayoutCard(
                                context,
                                bgColor: const Color(0xFFE8F5E9),
                                iconColor: const Color(0xFF2E7D32),
                                title: "Last Payout",
                                value: distributorProvider.payoutSummary.isNotEmpty
                                    ? "₹ ${distributorProvider.payoutSummary[0]['last_income']}"
                                    : "₹ 0.00",
                                subtitle: distributorProvider.payoutSummary.isNotEmpty
                                    ? distributorProvider.payoutSummary[0]['last_income_remark']
                                    : "Pending",
                                icon: Icons.arrow_downward_rounded,
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Box 2: Total Payment
                            Expanded(
                              child: _buildGreenPayoutCard(
                                context,
                                bgColor: const Color(0xFFC8E6C9),
                                iconColor: const Color(0xFF1B5E20),
                                title: "Total Payment",
                                value: distributorProvider.payoutSummary.isNotEmpty
                                    ? "₹ ${distributorProvider.payoutSummary[0]['total_income']}"
                                    : "₹ 0.00",
                                icon: Icons.stars_rounded,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              AppTheme.verticalSpacing(mul: 3),
              ProductCardScreen(
                title: 'New Arrivals',
                productList: provider.homeDataModel?.newArrival ?? [],
              ),
              if (showOrderHistory) ...[
                AppTheme.verticalSpacing(mul: 3),
                Text(
                  'Order History',
                  textAlign: TextAlign.left,
                  style: context.textTheme.titleMedium,
                ),
                AppTheme.verticalSpacing(mul: 2),
                Container(
                  padding: AppTheme.boxPadding,
                  height: 180,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade300,
                    ),
                    borderRadius: BorderRadius.circular(AppTheme.radius),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Current Shipping',
                            style: context.textTheme.titleSmall
                                ?.copyWith(color: Colors.grey),
                          ),
                          CustomElevatedBtn(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => OrderStatusPage(),
                                ),
                              );
                            },
                            text: 'Track Order',
                            isBigSize: false,
                          ),
                        ],
                      ),
                      AppTheme.verticalSpacing(),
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
                              distributorProvider.orderHistory.isEmpty
                                  ? Text(
                                      'No order placed',
                                      style: context.textTheme.titleMedium,
                                    )
                                  : Text(
                                      'Bill No. ${distributorProvider.orderHistory.first['order_no']}',
                                      style: context.textTheme.titleMedium,
                                    ),
                              AppTheme.verticalSpacing(mul: 0.5),
                              // Placed on
                              Text(
                                'Placed on: ${distributorProvider.orderHistory.isNotEmpty ? distributorProvider.orderHistory.first['order_date'] : ""}',
                                style: context.textTheme.labelMedium,
                              ),
                              AppTheme.verticalSpacing(),
                              // Amount and Order Status Row
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                              'Amount: ${distributorProvider.orderHistory.isNotEmpty ? distributorProvider.orderHistory.first['order_value'] : ""}',
                                          style: context.textTheme.labelMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                  AppTheme.horizontalSpacing(mul: 3),
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                              'Order Status: ${distributorProvider.orderHistory.isNotEmpty ? distributorProvider.orderHistory.first['order_status'] : ""}',
                                          style: context.textTheme.labelMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              AppTheme.verticalSpacing(),
                              // Order Status DateTime
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                          'Date: ${distributorProvider.orderHistory.isNotEmpty ? distributorProvider.orderHistory.first['order_status_datetime'] : ""}',
                                      style: context.textTheme.labelMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              AppTheme.verticalSpacing(),
              Column(
                children: [
                  distributorProvider.myOffersModel == null
                      ? Center(child: CircularProgressIndicator())
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount:
                              distributorProvider.myOffersModel?.length ?? 0,
                          itemBuilder: (context, offerIndex) {
                            final myOffer =
                                distributorProvider.myOffersModel?[offerIndex];

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  myOffer?.offerNameMain ?? 'Loading...',
                                  textAlign: TextAlign.left,
                                  style: context.textTheme.titleMedium,
                                ),
                                AppTheme.verticalSpacing(),
                                Container(
                                  height: 140,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount:
                                        myOffer?.offerDetails.length ?? 0,
                                    itemBuilder: (context, index) {
                                      final offer =
                                          myOffer?.offerDetails[index];

                                      if (offer != null) {
                                        return GestureDetector(
                                          onTap: () {
                                            if (offer.pageUrl.isNotEmpty) {
                                              context.pushNamed(
                                                  AppPages
                                                      .dashboardWebviewScreen,
                                                  pathParameters: {
                                                    'url': offer.pageUrl
                                                  });
                                            }
                                          },
                                          child: Column(
                                            children: [
                                              Container(
                                                height: 90,
                                                width: 160,
                                                margin: AppTheme.boxPadding / 2,
                                                color: Colors.green,
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  child: offer.imgUrl.isNotEmpty
                                                      ? Image.network(
                                                          offer.imgUrl,
                                                          width: 140,
                                                          height: 100,
                                                          fit: BoxFit.cover,
                                                        )
                                                      : Container(
                                                          color: Colors.grey),
                                                ),
                                              ),
                                              AppTheme.horizontalSpacing(),
                                              Container(
                                                width: 120,
                                                child: Text(
                                                  offer.offerName,
                                                  textAlign: TextAlign.center,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: context
                                                      .textTheme.labelMedium,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                                AppTheme.verticalSpacing(),
                              ],
                            );
                          },
                        ),
                ],
              ),
              AppTheme.verticalSpacing(),
              Text(
                'User Dashboard',
                textAlign: TextAlign.left,
                style: context.textTheme.titleMedium,
              ),
              AppTheme.verticalSpacing(mul: 2),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(AppPages.businessStatus);
                      },
                      child: Container(
                        padding: AppTheme.boxPadding,
                        height: 110,
                        width: 110,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppTheme.radius),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              Assets.businessStatus,
                              height: 30,
                            ),
                            AppTheme.verticalSpacing(),
                            Text(
                              'Business Status',
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                    // SizedBox(width: 15),
                    // GestureDetector(
                    //   onTap: () {
                    //     context.pushNamed(AppPages.myGoalSetting);
                    //   },
                    //   child: Container(
                    //     padding: AppTheme.boxPadding,
                    //     height: 110,
                    //     width: 110,
                    //     decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(AppTheme.radius),
                    //       border: Border.all(color: Colors.grey),
                    //     ),
                    //     child: Column(
                    //       crossAxisAlignment: CrossAxisAlignment.stretch,
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         Image.asset(
                    //           Assets.goal,
                    //           height: 30,
                    //         ),
                    //         AppTheme.verticalSpacing(),
                    //         Text(
                    //           'My Goal Setting',
                    //           textAlign: TextAlign.center,
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    // SizedBox(width: 15),
                    // GestureDetector(
                    //   onTap: () {
                    //     context.pushNamed(AppPages.rankCalculator);
                    //   },
                    //   child: Container(
                    //     padding: AppTheme.boxPadding,
                    //     height: 110,
                    //     width: 110,
                    //     decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(AppTheme.radius),
                    //       border: Border.all(color: Colors.grey),
                    //     ),
                    //     child: Column(
                    //       crossAxisAlignment: CrossAxisAlignment.stretch,
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         Image.asset(
                    //           Assets.rankCal,
                    //           height: 30,
                    //         ),
                    //         AppTheme.verticalSpacing(),
                    //         Text(
                    //           'Rank Calculator',
                    //           textAlign: TextAlign.center,
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    ///
                    // SizedBox(width: 15),
                    // GestureDetector(
                    //   onTap: () {
                    //     context.pushNamed(AppPages.loyaltyProgramStatus);
                    //   },
                    //   child: Container(
                    //     padding: AppTheme.boxPadding,
                    //     height: 110,
                    //     width: 110,
                    //     decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(AppTheme.radius),
                    //       border: Border.all(color: Colors.grey),
                    //     ),
                    //     child: Column(
                    //       crossAxisAlignment: CrossAxisAlignment.stretch,
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         Image.asset(
                    //           Assets.group,
                    //           height: 30,
                    //         ),
                    //         AppTheme.verticalSpacing(),
                    //         Text(
                    //           'Programme Status',
                    //           textAlign: TextAlign.center,
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildGreenPayoutCard(BuildContext context, {
    required Color bgColor,
    required Color iconColor,
    required String title,
    required String value,
    String? subtitle,
    required IconData icon
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: iconColor.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: iconColor),
          const SizedBox(height: 10),
          Text(title, style: TextStyle(color: iconColor.withOpacity(0.8), fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(color: iconColor, fontWeight: FontWeight.bold, fontSize: 18)),
          if (subtitle != null)
            Text(subtitle, style: TextStyle(fontSize: 10, color: iconColor.withOpacity(0.6)), maxLines: 1),
        ],
      ),
    );
  }
}
