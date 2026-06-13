import 'package:hoprise/providers/shopping_provider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/screens/SHOPPING/home_screen.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/assets.dart';
import '../noData_screen.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        await context.read<ShoppingProvider>().getWishList();
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var bestSeller = provider.homeDataModel?.bestSellerList ?? [];
    var wishList = provider.wishlistModel ?? [];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wishlist'),
      ),
      body: wishList.isEmpty
          ? NoDataScreen(
              title: 'Your Wishlist Awaits!',
              subtitle: 'Tap Heart icon to start saving your favorite items.',
              onPressed: () {
                context.pop();
              },
              buttonText: 'Browse',
              image: Assets.noWish,
              isOtherWidget: true,
              widget: provider.homeDataModel!.bestSellerList.isNotEmpty
                  ? ProductCardScreen(
                      title: 'Best Seller',
                      productList: provider.homeDataModel?.bestSellerList ?? [],
                    )
                  : SizedBox(),
            )
          : Container(
              height: context.screenHeight,
              padding: AppTheme.boxPadding,
              child: GridView.builder(
                itemCount: wishList.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    // childAspectRatio: 1,
                    mainAxisSpacing: 5,
                    maxCrossAxisExtent: 300,
                    mainAxisExtent: 280,
                    crossAxisSpacing: 5),
                itemBuilder: (context, index) =>
                    ProductCard(product: wishList[index]),
              ),
            ),
    );
  }
}
