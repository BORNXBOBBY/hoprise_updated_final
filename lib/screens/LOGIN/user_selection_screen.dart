import 'package:cached_network_image/cached_network_image.dart';
import 'package:hoprise/constants/constant_variables.dart';
import 'package:hoprise/providers/loginProvider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../constants/app_cache.dart';
import '../../widgets/button.dart';

class CustomerSelectionScreen extends StatefulWidget {
  const CustomerSelectionScreen({super.key});

  @override
  State<CustomerSelectionScreen> createState() =>
      _CustomerSelectionScreenState();
}

class _CustomerSelectionScreenState extends State<CustomerSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    return Scaffold(
      body: Container(
        height: context.screenHeight,
        child: Stack(
          children: [
            Positioned(
              child:Container(
                width: context.screenWidth,
                child: Image.asset(
                  'assets/Welcome.jpg', // 👈 yaha apna asset path dalna
                  height: context.screenHeight / 1.4,
                  fit: BoxFit.cover, // cover, contain ya fitWidth try kar sakte ho
                ),
              ),

            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: AppTheme.boxPadding * 2,
                height: context.screenHeight / 3,
                decoration: BoxDecoration(
                  color: context.colorScheme.background,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppTheme.radius),
                    topRight: Radius.circular(AppTheme.radius),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome',
                        textAlign: TextAlign.start,
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppTheme.verticalSpacing(mul: 1),
                      Text(
                        'Empowering through natural wellness with top-tier products.',
                        style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                        textAlign: TextAlign.start,
                      ),
                      AppTheme.verticalSpacing(mul: 3),
                      CustomElevatedBtn(
                        onPressed: () async {
                          await AppCache().clearCache(); // ✅ Clear app cache

                          provider.userType = UserType.customer;
                          setState(() {});
                          context.pushNamed(AppPages.CustomBottomNavBar);
                        },
                        text: 'Customer',
                        color: Colors.white,
                        textColor: Colors.black,
                        isBigSize: true,
                      ),
                      AppTheme.verticalSpacing(mul: 2),
                      CustomElevatedBtn(
                        onPressed: () {
                          provider.userType = UserType.distributor;
                          setState(() {});
                          context.pushNamed(AppPages.distributorLogin);
                        },
                        text: 'Distributor',
                        isBigSize: true,
                      ),
                      AppTheme.verticalSpacing(mul: 3),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
