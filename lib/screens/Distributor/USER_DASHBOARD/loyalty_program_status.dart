import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';

import 'booster_bonus_package_status.dart';

import 'loyalty_programme_screen.dart';

class ProgramStatusTabBarScreen extends StatefulWidget {
  const ProgramStatusTabBarScreen({Key? key}) : super(key: key);

  @override
  State<ProgramStatusTabBarScreen> createState() =>
      _ProgramStatusTabBarScreenState();
}

const colors = [
  Color(0xFF2E5941),
  Color(0xFF2E5941),
];

class _ProgramStatusTabBarScreenState extends State<ProgramStatusTabBarScreen>
    with TickerProviderStateMixin {
  late TabController tabController;
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this)
      ..addListener(() {
        setState(() => _tabIndex = tabController.index);
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LOYALTY PROGRAMME STATUS'),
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
              children: List<Widget>.generate(2, (index) {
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
                              ? 'Loyalty Program Status'
                              : 'Booster Bonus Package Status',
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
              children: [
                LoyaltyProgrammeScreen(),
                BoosterBonusPackageStatus(),
                // Remove Bank Detail widget
              ],
            ),
          ),
        ],
      ),
    );
  }
}
