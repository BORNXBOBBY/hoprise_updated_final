import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:hoprise/theme/app_theme.dart';
import '../../model/order_list_model.dart';
import '../../providers/distributor_provider.dart';
import '../../routing/app_pages.dart';

class MenuBarScreen extends StatefulWidget {
  const MenuBarScreen({super.key});

  @override
  State<MenuBarScreen> createState() => _MenuBarScreenState();
}

class _MenuBarScreenState extends State<MenuBarScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final distributorProvider = context.read<DistributorProvider>();
      await distributorProvider.fetchMenuIcon();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final menu = distributorProvider.menuIconModel;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MENUS'),
        automaticallyImplyLeading: false, // Hides the back button

      ),
      body: Container(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.only(top: 19, bottom: 10, left: 6, right: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: menu.map((menuSection) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildCustomContainer(
                      menuSection.menuName, menuSection.menuDetails),
                  AppTheme.verticalSpacing(),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  // Custom Container builder to display menu sections
  Widget buildCustomContainer(
      String sectionTitle, List<MenuDetail> menuDetails) {
    return Container(
      width: MediaQuery.of(context).size.width - 18,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: AppTheme.boxPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              sectionTitle,
              style: context.textTheme.titleMedium?.copyWith(
                color: Colors.black,
              ),
            ),
            AppTheme.verticalSpacing(),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: menuDetails.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                final detail = menuDetails[index];
                return GestureDetector(
                  onTap: () => _onMenuTap(detail.menuName),
                  child: Container(
                    height: 100,
                    width: 70,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F5F9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(7),
                            child: Image.network(
                              detail.imgUrl,
                              fit: BoxFit.contain,
                              height: 26,
                            ),
                          ),
                          AppTheme.verticalSpacing(),
                          Text(
                            detail.menuName,
                            textAlign: TextAlign.center,
                            style: context.textTheme.labelSmall?.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Handle menu item tap based on menuName
  void _onMenuTap(String menuName) {
    switch (menuName) {
      case 'Buy Shopping Voucher':
        context.push(AppPages.buyShopping);
        break;
      case 'Shopping Voucher View':
        context.push(AppPages.buyvoucher);
        break;
      case 'UPI Fund Request':
        context.push(AppPages.upiFundRequest);
        break;

      case 'Bank Deposit':
        context.push(AppPages.bankaccount);
        break;
      case 'Account Summary':
        context.push(AppPages.accountsummary);
        break;
      case 'Quick Buy':
        context.push(AppPages.quickbuy);
        break;
      case 'Group Order':
        context.push(AppPages.groupOder);
        break;
      case 'View Order':
        context.push(AppPages.vieworder);
        break;
      case 'Purchase List':
        context.push(AppPages.purchaselist);
        break;
      case 'Price List':
        context.push(AppPages.pricelist);
        break;
      case 'Matching Income':
        context.push(AppPages.matchingIncome);
        break;
      case 'Repurchase Income':
        context.push(AppPages.repurchaseIncome);
        break;
      case 'Combined Monthy  Income':
        context.push(AppPages.monthlyIncome);
        break;
      case 'Support':
        context.push(AppPages.distributorSupport);
        break;
      case 'Reward Income':
        context.push(AppPages.rewardIncome);
        break;
      case 'Sponsor Team Report':
        context.push(AppPages.sponsorTeamReport);
        break;
      case 'Matching Team Report':
        context.push(AppPages.matchingTeamReport);
        break;
      case 'Rank Calculator':
        context.push(AppPages.rankCalculator);
        break;
      case 'Direct Sponsor ids':
        context.push(AppPages.directSponsorId);
        break;
      case 'Direct Introducer ids':
        context.push(AppPages.directIntroducerId);
        break;
      case 'Downline All':
        context.push(AppPages.downlineAll);
        break;
      case 'Introducer Team Report':
        context.push(AppPages.introducerTeamReport);
        break;
      case 'Current Month Business Status':
        context.push(AppPages.currentMonthBusinessStatus);
        break;
      case 'Diva Club Member':
        context.push(AppPages.divaClubMember);
        break;
      case 'Placement Tree':
        context.push(AppPages.placementTree);
        break;
      case 'Direct Tree':
        context.push(AppPages.directTree);
        break;
      case 'Rank Certificate':
        context.push(AppPages.rankCertificate);
        break;
      case 'Welcome Letter':
        context.push(AppPages.welcomeLetter);
        break;
      case 'ID Card':
        context.push(AppPages.idCard);
        break;
      case 'Profile':
        context.push(AppPages.distributorProfile);
        break;
      case 'Change Password':
        context.push(AppPages.changePassword);
        break;
      case 'KYC Update':
        context.push(AppPages.kycUpdate);
        break;
      case 'GSTN Update':
        context.push(AppPages.gstinUpdate);
        break;
      case 'Add New request':
        context.push(AppPages.addNewRequest);
        break;
      case 'Meeting View':
        context.push(AppPages.meetingView);
        break;
      case 'SUPPORT':
        context.push(AppPages.distributorSupport);
        break;
      case 'LATEST UPDATE':
        context.push(AppPages.distributorLatestUpdate);
        break;
      case 'CONSUMER SALE':
        context.push(AppPages.distributorConsumerSale);
        break;
    case 'Bank Deposit View':
    context.push(AppPages.bankdepositview);
    break;
      default:
        print('No route defined for $menuName');
    }
  }
}
