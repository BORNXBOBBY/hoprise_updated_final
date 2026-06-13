import 'package:hoprise/routing/app_routing.dart';
import 'package:hoprise/screens/Distributor/about_myself_screen/profile_detail_tab_screen.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';

import 'bank_detail_tab_screen.dart';
import 'nominee_detail_tab_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

const colors = [
  Color(0xFF2E5941),
  Color(0xFF2E5941),
  Color(0xFF2E5941),
];

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  late TabController tabController;

  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this)
      ..addListener(() {
        setState(() => _tabIndex = tabController.index);
      });
  }

  void onNextTab() {
    if (tabController.index < 2) {
      tabController.animateTo(tabController.index + 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Profile Details'),
      ),
      body: Column(
        children: [
          Container(
            height: 60,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(7)),
              border: Border.all(
                color: const Color(0xFF2E5941),
                width: 2,
              ),
            ),
            child: Row(
              children: List<Widget>.generate(3, (index) {
                final isSelected = index == _tabIndex;
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        tabController.animateTo(index);
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? context.colorScheme.secondary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      margin: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 5),
                      child: Center(
                        child: Text(
                          index == 0
                              ? 'Profile Detail'
                              : index == 1
                                  ? 'Nominee Detail'
                                  : 'Bank Detail',
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.visible,
                          maxLines: 1,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.color ??
                                    Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ProfileDetailTabScreen(onNextTab: onNextTab),
                NomineeDetailTabScreen(onNextTab: onNextTab),
                BankDetailTabScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
