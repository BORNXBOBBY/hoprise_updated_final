// import 'package:dayjoyapp/constants/app_cache.dart';
// import 'package:dayjoyapp/screens/MY_ACCOUNT/my_account_screen.dart';
// import 'package:dayjoyapp/screens/SHOPPING/home_screen.dart';
// import 'package:dayjoyapp/theme/app_theme.dart';
// import 'package:dayjoyapp/widgets/error_utils.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';
//
// import '../providers/loginProvider.dart';
// import 'Distributor/dashboard_screen.dart';
// import 'Distributor/menu_bar_screen.dart';
//
// class CustomBottomNavBar extends StatefulWidget {
//   const CustomBottomNavBar({super.key});
//
//   @override
//   State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
// }
//
// class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
//   String user = '';
//
//   // int _selectedIndex = 0;
//   AppCache cache = AppCache();
//   int currentPage = 0;
//   PageController _pageController = PageController(initialPage: 0);
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
//       user = await context
//           .read<LoginProvider>()
//           .cache
//           .getUserType(); // currentPage = widget.index;
//       _pageController = PageController(initialPage: 0);
//       // _pageController.animateToPage(widget.index,
//       //     duration: Duration(milliseconds: 100), curve: Curves.ease);
//
//       setState(() {});
//     });
//     super.initState();
//   }
//
//   List<Widget> distributorScreens = [
//     DashboardScreen(),
//     HomeScreen(),
//     // CartScreen(),
//
//     MenuBarScreen(),
//     MyAccountScreen(),
//   ];
//
//   List<BottomNavigationBarItem> distributorNavigation = const [
//     BottomNavigationBarItem(
//       icon: Icon(
//         Icons.dashboard,
//         color: Colors.black,
//       ),
//       activeIcon: Icon(
//         Icons.dashboard,
//        color: Color(0xFF2E5941),
//       ),
//       label: 'Dashboard',
//     ),
//     BottomNavigationBarItem(
//       icon: Icon(
//         Icons.home_outlined,
//         color: Colors.black,
//       ),
//       activeIcon: Icon(
//         Icons.home_outlined,
//        color: Color(0xFF2E5941),
//       ),
//       label: 'Home',
//     ),
//     BottomNavigationBarItem(
//       activeIcon: Icon(
//         Icons.menu,
//        color: Color(0xFF2E5941),
//       ),
//       icon: Icon(
//         Icons.menu,
//         color: Colors.black,
//       ),
//       label: 'Menu',
//     ),
//     BottomNavigationBarItem(
//       activeIcon: Icon(
//         Icons.account_circle,
//        color: Color(0xFF2E5941),
//       ),
//       icon: Icon(
//         Icons.account_circle,
//         color: Colors.black,
//       ),
//       label: 'Account',
//     ),
//   ];
//
//   List<Widget> customerScreens = <Widget>[
//     // Text('Shop Page',
//     //     style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold)),
//     // Text('Explore Page',
//     //     style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold)),
//
//     HomeScreen(),
//     // CartScreen(),
//     MyAccountScreen(),
//   ];
//   List<BottomNavigationBarItem> customerNavigation = const [
//     BottomNavigationBarItem(
//       icon: Icon(
//         Icons.home_outlined,
//         color: Colors.black,
//       ),
//       activeIcon: Icon(
//         Icons.home_outlined,
//        color: Color(0xFF2E5941),
//       ),
//       label: 'Home',
//     ),
//     BottomNavigationBarItem(
//       activeIcon: Icon(
//         Icons.account_circle,
//        color: Color(0xFF2E5941),
//       ),
//       icon: Icon(
//         Icons.account_circle,
//         color: Colors.black,
//       ),
//       label: 'Account',
//     ),
//   ];
//
//   // void _onItemTapped(int index) {
//   //   setState(() {
//   //     _selectedIndex = index;
//   //   });
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: false,
//       onPopInvoked: (didPop) {
//         ErrorUtils.showConfirmDialog(
//           context,
//           color: context.colorScheme.primary,
//           onConfirm: () {
//             SystemNavigator.pop();
//           },
//           message: 'Are you sure you want to exit?',
//         );
//       },
//       child: Scaffold(
//         body: PageView(
//           controller: _pageController,
//           onPageChanged: (newPage) {
//             currentPage = newPage;
//             setState(() {});
//           },
//           // index: currentPage,
//           children:
//               user == 'distributor' ? distributorScreens : customerScreens,
//         ),
//         bottomNavigationBar: BottomNavigationBar(
//           type: BottomNavigationBarType.fixed,
//           // fixedColor: context.colorScheme.primary,
//           selectedItemColor: context.colorScheme.secondary,
//           backgroundColor: context.colorScheme.background,
//           unselectedItemColor: Colors.black,
//           items: user == 'distributor'
//               ? distributorNavigation
//               : customerNavigation,
//           currentIndex: currentPage,
//           iconSize: 25,
//           onTap: (index) {
//             // currentPage=index;
//             // setState(() {
//             //
//             // });
//             _pageController.animateToPage(index,
//                 duration: Duration(milliseconds: 100), curve: Curves.ease);
//             // currentPage = index;
//             // setState(() {});
//           },
//           elevation: 10,
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:hoprise/constants/app_cache.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/error_utils.dart';
import 'package:provider/provider.dart';
import '../providers/loginProvider.dart';
import '../providers/shopping_provider.dart';
import '../routing/app_pages.dart';
import 'Distributor/dashboard_screen.dart';
import 'Distributor/menu_bar_screen.dart';
import 'LOGIN/distributor_login.dart';
import 'LOGIN/user_selection_screen.dart';
import 'MY_ACCOUNT/my_account_screen.dart';
import 'SHOPPING/home_screen.dart';


class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

// class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
//   String user = '';
//   AppCache cache = AppCache();
//   int currentPage = 0;
//   PageController _pageController = PageController(initialPage: 0);
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       user = await context.read<LoginProvider>().cache.getUserType();
//       setState(() {});
//     });
//   }
//
//   List<Widget> distributorScreens = [
//     HomeScreenDistributor(),
//     DashboardScreen(),
//     MenuBarScreen(),
//     MyAccountScreen(),
//   ];
//
//   List<BottomNavigationBarItem> distributorNavigation = const [
//     BottomNavigationBarItem(
//       icon: Icon(Icons.home_outlined, color: Colors.black),
//       activeIcon: Icon(Icons.home_outlined, color:Color(0xFF2E5941)),
//       label: 'Home',
//     ),
//     BottomNavigationBarItem(
//       icon: Icon(Icons.dashboard, color: Colors.black),
//       activeIcon: Icon(Icons.dashboard, color:Color(0xFF2E5941)),
//       label: 'Dashboard',
//     ),
//
//     BottomNavigationBarItem(
//       icon: Icon(Icons.menu, color: Colors.black),
//       activeIcon: Icon(Icons.menu, color:Color(0xFF2E5941)),
//       label: 'Menu',
//     ),
//     BottomNavigationBarItem(
//       icon: Icon(Icons.account_circle, color: Colors.black),
//       activeIcon: Icon(Icons.account_circle, color:Color(0xFF2E5941)),
//       label: 'Account',
//     ),
//   ];
//
//   List<Widget> customerScreens = [
//     HomeScreen(),
//     MyAccountScreen(),
//   ];
//
//   List<BottomNavigationBarItem> customerNavigation = const [
//     BottomNavigationBarItem(
//       icon: Icon(Icons.home_outlined, color: Colors.black),
//       activeIcon: Icon(Icons.home_outlined, color:Color(0xFF2E5941)),
//       label: 'Home',
//     ),
//     BottomNavigationBarItem(
//       icon: Icon(Icons.account_circle, color: Colors.black),
//       activeIcon: Icon(Icons.account_circle, color:Color(0xFF2E5941)),
//       label: 'Account',
//     ),
//   ];
//
//   /// *Function to check app status before navigating (Only for Distributor)*
//   Future<void> checkAppStatusAndNavigate(int index) async {
//     final response = await context.read<ShoppingProvider>().getHomeDataList();
//
//     if (response.statusCode == 200) {
//       final data = response.data;
//
//       if (data["AppInfo"] != null &&
//           data["AppInfo"].isNotEmpty &&
//           data["AppInfo"][0]["app_status"] == "I") {
//         // If app is blocked, show blocked screen
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => CheckAppstatusScreen()),
//         );
//         return;
//       }
//     }
//
//     // Normal navigation if app is not blocked
//     setState(() {
//       currentPage = index;
//       _pageController.animateToPage(
//         index,
//         duration: Duration(milliseconds: 100),
//         curve: Curves.ease,
//       );
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: false,
//       onPopInvoked: (didPop) {
//         ErrorUtils.showConfirmDialog(
//           context,
//           color: context.colorScheme.primary,
//           onConfirm: () {
//             SystemNavigator.pop();
//           },
//           message: 'Are you sure you want to exit?',
//         );
//       },
//       child: Scaffold(
//         body: PageView(
//           controller: _pageController,
//           physics: NeverScrollableScrollPhysics(), // Swipe disable
//           // children:
//           // user == 'distributor' ? distributorScreens : customerScreens,
//           children: distributorScreens, // ALWAYS distributor
//
//         ),
//         bottomNavigationBar: BottomNavigationBar(
//           type: BottomNavigationBarType.fixed,
//           selectedItemColor: context.colorScheme.secondary,
//           backgroundColor: context.colorScheme.background,
//           unselectedItemColor: Colors.black,
//           // items: user == 'distributor'
//           //     ? distributorNavigation
//           //     : customerNavigation,
//           items: distributorNavigation, // ALWAYS distributor
//
//           currentIndex: currentPage,
//           iconSize: 25,
//           onTap: (index) {
//             if (user == 'distributor') {
//               checkAppStatusAndNavigate(index); // Only for distributor
//             } else {
//               setState(() {
//                 currentPage = index;
//                 _pageController.animateToPage(
//                   index,
//                   duration: Duration(milliseconds: 100),
//                   curve: Curves.ease,
//                 );
//               });
//             }
//           },
//           elevation: 10,
//         ),
//       ),
//     );
//   }
// }
///
class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  bool isLoggedIn = false;
  int currentPage = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      isLoggedIn = AppCache().isUserLoggedIn();
      setState(() {});
    });
  }

  // SHOW ALL SCREENS EVEN WHEN LOGGED OUT
  final List<Widget> allScreens = [
    HomeScreenDistributor(),
    DashboardScreen(),
    MenuBarScreen(),
    MyAccountScreen(),
  ];

  final List<BottomNavigationBarItem> allNav = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined, color: Colors.black),
      activeIcon: Icon(Icons.home_outlined, color: Color(0xFF2E5941)),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.dashboard, color: Colors.black),
      activeIcon: Icon(Icons.dashboard, color: Color(0xFF2E5941)),
      label: 'Dashboard',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.menu, color: Colors.black),
      activeIcon: Icon(Icons.menu, color: Color(0xFF2E5941)),
      label: 'Menu',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.account_circle, color: Colors.black),
      activeIcon: Icon(Icons.account_circle, color: Color(0xFF2E5941)),
      label: 'Account',
    ),
  ];

  /// ON TAP LOGIC
  void navigate(int index) {
    if (!isLoggedIn && (index == 1 || index == 2)) {
      // USER NOT LOGGED IN → REDIRECT TO LOGIN
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CustomerSelectionScreen()),
      );
      return;
    }

    // NORMAL NAVIGATION AFTER LOGIN
    setState(() => currentPage = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        ErrorUtils.showConfirmDialog(
          context,
          color: context.colorScheme.primary,
          onConfirm: () => SystemNavigator.pop(),
          message: 'Are you sure you want to exit?',
        );
      },
      child: Scaffold(
        body: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: allScreens,
        ),

        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: context.colorScheme.background,
          selectedItemColor: context.colorScheme.secondary,
          unselectedItemColor: Colors.black,
          currentIndex: currentPage,
          iconSize: 25,
          items: allNav,
          elevation: 10,
          onTap: navigate,
        ),
      ),
    );
  }
}




class CheckAppstatusScreen extends StatefulWidget {
  const CheckAppstatusScreen({super.key});

  @override
  State<CheckAppstatusScreen> createState() => _CheckAppstatusScreenState();
}

class _CheckAppstatusScreenState extends State<CheckAppstatusScreen> {
  String? appStatus;
  String? appMessage;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    checkAppStatus();
  }

  Future<void> checkAppStatus() async {
    setState(() {
      isLoading = true;
    });

    final response = await context.read<ShoppingProvider>().getHomeDataList();

    if (response.statusCode == 200) {
      final data = response.data;

      if (data["AppInfo"] != null && data["AppInfo"].isNotEmpty) {
        setState(() {
          appStatus = data["AppInfo"][0]["app_status"];
          appMessage = data["AppInfo"][0]["app_msg"];
        });

        // *Agar app unblock ho gaya toh DistributorScreen par redirect karo*
        if (appStatus != "I") {
          Future.delayed(Duration(milliseconds: 500), () {
            context.goNamed(AppPages.CustomBottomNavBar);
          });
          return;
        }
      }
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // Light Grey Background
      body: Center(
        child: isLoading
            ? CircularProgressIndicator()
            : (appStatus == "I"
            ? _buildBlockedAppScreen(context)
            : SizedBox()), // ✅ No "App is working fine" text
      ),
    );
  }

  Widget _buildBlockedAppScreen(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: Colors.black.withOpacity(0.6), // Dark Background Blur Effect
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8), // Smooth Corners
              ),
              color: Colors.white,
              elevation: 10,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, color: Colors.red, size: 50),
                    SizedBox(height: 16),
                    Text(
                      appMessage ?? "App is currently unavailable.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 20),
                    TextButton(
                      onPressed: () => checkAppStatus(), // ✅ API call on Try Again
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.red, // Red Text
                      ),
                      child: Text("Try Again", style: TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}