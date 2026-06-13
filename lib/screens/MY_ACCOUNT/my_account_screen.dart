import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:provider/provider.dart';

import 'package:share_plus/share_plus.dart';

import '../../constants/assets.dart';
import '../../providers/loginProvider.dart';
import '../../providers/shopping_provider.dart';
import '../../routing/app_pages.dart';
import '../../widgets/button.dart';
import '../../widgets/image_picker.dart';

// WebView Screen
class WebViewScreen extends StatefulWidget {
  final String url;
  final String title;

  WebViewScreen({required this.url, required this.title});

  @override
  _WebViewScreenState createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late InAppWebViewController webViewController;
  var userType;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: InAppWebView(
        initialUrlRequest: URLRequest(url: WebUri(widget.url)), // ✅ Fix Applied
        initialOptions: InAppWebViewGroupOptions(
          crossPlatform: InAppWebViewOptions(
            javaScriptEnabled: true,
            useShouldOverrideUrlLoading: true,
          ),
        ),
        onWebViewCreated: (controller) {
          webViewController = controller;
        },
      ),
    );
  }
}

class MyAccountScreen extends StatefulWidget {
  const MyAccountScreen({Key? key}) : super(key: key);

  @override
  _MyAccountScreenState createState() => _MyAccountScreenState();
}

class _MyAccountScreenState extends State<MyAccountScreen> {
  var userType;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<LoginProvider>().getUserProfile();
      var provider = context.read<ShoppingProvider>();
      userType = await provider.cache.getUserType();
      setState(() {});
    });


  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var shopProvider = Provider.of<ShoppingProvider>(context);
    var user = provider.userModel;

    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: AppTheme.boxPadding,
                child: Column(
                  children: [
                    AppTheme.verticalSpacing(mul: 5),

                    /// ✅ **User Profile Section**
                    if (provider.cache.isUserLoggedIn() && user != null) ...[
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(AppTheme.radius * 7),
                            child: Image.network(
                              user.profileImg ?? "",
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: CircleAvatar(
                              backgroundColor: context.colorScheme.secondary,
                              child: IconButton(
                                onPressed: () => pickImage(context),
                                icon: const Icon(Icons.camera_alt),
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      AppTheme.verticalSpacing(mul: 2),
                      Text(user.name, style: context.textTheme.labelLarge),
                      Text(
                        user.mobile.isNotEmpty ? "+91 ${user.mobile}" : user.email,
                        style: context.textTheme.labelLarge?.copyWith(color: Colors.grey),
                      ),
                    ],

                    /// ✅ **Login Section**
                    if (!provider.cache.isUserLoggedIn())
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 55,
                            backgroundColor: Colors.grey.shade400,
                            child: Icon(Icons.person, size: 40),
                          ),
                          AppTheme.horizontalSpacing(mul: 3),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hi there! Tap to login..',
                                style: context.textTheme.labelLarge?.copyWith(color: Colors.grey.shade500),
                              ),
                              AppTheme.verticalSpacing(),
                              CustomElevatedBtn(
                                onPressed: () => context.pushNamed(AppPages.customerSelection),
                                text: 'Login/SignUp',
                                color: context.colorScheme.primary,
                                isBigSize: true,
                              ),
                            ],
                          )
                        ],
                      ),

                    AppTheme.verticalSpacing(mul: 2),
                    Divider(color: Colors.grey.shade300),

                    /// ✅ **Menu Options**
                    _buildMenuItem(
                      title: 'Order',
                      subtitle: 'Indications, Benefits, Dosage',
                      icon: Icons.credit_card,
                      onTap: () => _navigateTo(context, provider, AppPages.MyOrderScreen),
                    ),
                    _buildMenuItem(
                      title: 'Wishlist',
                      subtitle: 'Explore your wishlist',
                      icon: Icons.favorite_border,
                      onTap: () => _navigateTo(context, provider, AppPages.WishlistScreen),
                    ),
                    _buildMenuItem(
                      title: 'Address',
                      subtitle: 'Manage your saved addresses',
                      icon: Icons.location_on_outlined,
                      onTap: () => _navigateTo(context, provider, AppPages.AddressScreen),
                    ),
                    _buildMenuItem(
                      title: 'Profile',
                      subtitle: 'Manage your profile information',
                      icon: Icons.person_2_outlined,
                      onTap: () => _navigateTo(context, provider, AppPages.UserProfileScreen),
                    ),
                    if (userType == "JOY")
                    _buildMenuItem(
                      title: 'Delete Account',
                      subtitle: 'Manage your Delete Account',
                      icon: Icons.delete,
                      onTap: () => _navigateTo(context, provider, AppPages.UserDeleteScreen),
                    ),
                  ],
                ),
              ),

              /// ✅ **Quick Links in WebView**
              Container(
                padding: AppTheme.boxPadding,
                height: 550,
                width: context.screenWidth,
                color: const Color(0xFF181725),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(Assets.appLogo2, height: 50),
                    AppTheme.verticalSpacing(mul: 3),

                    /// ✅ **Show Loader Until Data is Loaded**
                    if (shopProvider.homeDataModel?.quickLink == null)
                      Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    else if (shopProvider.homeDataModel!.quickLink.isEmpty)
                      Center(
                        child: Text(
                          "No links available",
                          style: context.textTheme.labelMedium?.copyWith(color: Colors.white),
                        ),
                      )
                    else
                      Wrap(
                        spacing: 5,
                        runSpacing: 15,
                        alignment: WrapAlignment.start,
                        children: List.generate(
                          shopProvider.homeDataModel!.quickLink.length,
                              (index) {
                            var link = shopProvider.homeDataModel!.quickLink[index];
                            return SizedBox(
                              height: 110,
                              width: context.screenWidth / 4.5,
                              child: GestureDetector(
                                onTap: () {
                                  if (link.linkName == "Share App") {
                                    Share.share(link.linkUrl);
                                  } else {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => WebViewScreen(
                                          url: link.linkUrl,
                                          title: link.linkName,
                                        ),
                                      ),
                                    );
                                  }
                                },
                                child: Column(
                                  children: [
                                    Container(
                                      height: 65,
                                      width: 65,
                                      padding: AppTheme.boxPadding,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(0xFF666666),
                                      ),
                                      child: Image.network(link.linkIconUrl, height: 30),
                                    ),
                                    AppTheme.verticalSpacing(),
                                    Text(
                                      link.linkName,
                                      maxLines: 2,
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                      style: context.textTheme.labelSmall?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                    AppTheme.verticalSpacing(mul: 4),

                    /// ✅ **Logout Button**
                    if (provider.cache.isUserLoggedIn())
                      Row(
                        children: [
                          Expanded(
                            child: CustomOutlinedIconBtn(
                              onPressed: () async {
                                bool isLoggedOut = await provider.cache.logout();

                                if (isLoggedOut) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Logout successful'),
                                      backgroundColor: Colors.green,
                                    ),
                                  );

                                  // Remove all previous screens & go to onboard/login
                                  context.goNamed(AppPages.onboard);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Logout failed, try again'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },

                              color: Colors.grey,
                              text: 'Logout',
                              icon: Icons.logout,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  /// ✅ **Helper Function for Navigation**
  void _navigateTo(BuildContext context, LoginProvider provider, String page) {
    if (!provider.cache.isUserLoggedIn()) {
      context.pushNamed(AppPages.customerSelection);
    } else {
      context.pushNamed(page);
    }
  }

  /// ✅ **Helper Widget for Menu Items**
  Widget _buildMenuItem({required String title, required String subtitle, required IconData icon, required VoidCallback onTap}) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle, style: context.textTheme.labelMedium?.copyWith(color: Colors.grey.shade500)),
      trailing: Icon(icon, color: Colors.grey.shade500),
      onTap: onTap,
    );
  }
}