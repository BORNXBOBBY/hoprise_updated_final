import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:collection/collection.dart';

import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:hoprise/constants/app_cache.dart';
import 'package:hoprise/constants/assets.dart';
import 'package:hoprise/providers/loginProvider.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../constants/constant_variables.dart';
import '../../constants/constant_variables.dart';
import '../../constants/constant_variables.dart';
import '../../model/cart_model.dart';
import '../../model/category_model.dart';
import '../../model/home_data_model.dart';
import '../../widgets/error_utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        if (mounted) {
          if (AppCache().isUserLoggedIn()) {
            await context.read<LoginProvider>().getUserProfile();
          }
          await context.read<ShoppingProvider>().getHomeDataList();
        }
        // await context.read<ShoppingProvider>().getCategoryList();
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var loginProvider = Provider.of<LoginProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Container(
          margin: AppTheme.boxPadding / 2,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.radius * 4),
            child: loginProvider.userModel == null
                ? Image.asset(
                    Assets.logo,
                    height: 100,
                    width: 100,
                    fit: BoxFit.contain,
                  )
                : Image.network(
                    height: 100,
                    width: 100,
                    loginProvider.userModel?.profileImg ?? "",
                    fit: BoxFit.cover,
                  ),
          ),
        ),
        title: Image.asset(
          Assets.appLogo,
          height: 45,
        ),
        actions: [
          GestureDetector(
            onTap: () {
              // ✅ UserType Check: Customer -> WishlistScreen, Distributor -> WishlistScreenQuickBuy
              if (loginProvider.userType == UserType.customer) {
                context.pushNamed(AppPages.WishlistScreen);
              } else {
                context.pushNamed(AppPages.WishlistScreenQuickBuy);
              }
            },
            child: Container(
              padding: AppTheme.boxPadding / 2,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Icon(
                Icons.favorite,
                color: context.colorScheme.secondary,
                size: 20,
              ),
            ),
          ),

          AppTheme.horizontalSpacing(),

          // ✅ Cart Icon with Notification Badge
          Stack(
            clipBehavior:
                Clip.none, // ✅ Ensures badge is positioned outside the Stack
            children: [
              GestureDetector(
                onTap: () async {
                  // ✅ Fetch latest cart data before navigation
                  final shoppingProvider = context.read<ShoppingProvider>();
                  await shoppingProvider.getCartItems();

                  // ✅ Navigate after refreshing cart
                  context.pushNamed(AppPages.CartScreen);
                },
                child: Container(
                  padding: AppTheme.boxPadding / 2,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Icon(
                    Icons.shopping_cart,
                    color: context.colorScheme.secondary,
                    size: 24, // ✅ Icon size increased for better visibility
                  ),
                ),
              ),

              // ✅ Notification Badge for Cart Items
              Consumer<ShoppingProvider>(
                builder: (context, shoppingProvider, child) {
                  int cartCount = shoppingProvider.cartTotalQty.toInt();

                  if (cartCount == 0)
                    return SizedBox.shrink(); // ✅ Hide if Cart is Empty

                  return Positioned(
                    right: -2, // ✅ Moves the badge slightly outside the icon
                    top: -5, // ✅ Adjusts position upwards
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: context
                            .colorScheme.secondary, // ✅ Same as Cart Icon color
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 22,
                        minHeight: 22,
                      ),
                      child: Text(
                        '$cartCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),

          AppTheme.horizontalSpacing(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [
                Color(0xFFFFFFFF),
                Color(0xFFF4F5F9),
              ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
              padding: AppTheme.boxPadding,
              child: Column(
                children: [
                  SearchSection(),
                  const CategorySection(),
                  const BannerSection(),
                ],
              ),
            ),
            Container(
              margin: AppTheme.boxPadding,
              alignment: Alignment.topLeft,
              child: Column(
                children: [
                  if (provider.homeDataModel?.featuredProduct.isNotEmpty ??
                      false)
                    ProductCardScreen(
                      title: 'Featured Products',
                      productList:
                          provider.homeDataModel?.featuredProduct ?? [],
                    ),
                  // AppTheme.verticalSpacing(mul: 2),
                  const BrandSection(),
                  // Image.asset('assets/quote.png'),
                  AppTheme.verticalSpacing(mul: 2),
                  const PromotionBannerSection(),
                  AppTheme.verticalSpacing(mul: 1),
                  if (provider.homeDataModel?.newArrival.isNotEmpty ?? false)
                    ProductCardScreen(
                      title: 'New Arrivals',
                      productList: provider.homeDataModel?.newArrival ?? [],
                    ),
                  AppTheme.verticalSpacing(mul: 2),
                  if (provider.homeDataModel?.bestSellerList.isNotEmpty ??
                      false)
                    ProductCardScreen(
                      title: 'Best Seller',
                      productList: provider.homeDataModel?.bestSellerList ?? [],
                    ),
                  AppTheme.verticalSpacing(mul: 3),
                  AchieversSection(),
                  AppTheme.verticalSpacing(mul: 3),
                  const CustomerReviewSection(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class HomeScreenDistributor extends StatefulWidget {
  const HomeScreenDistributor({super.key});

  @override
  State<HomeScreenDistributor> createState() => _HomeScreenDistributorState();
}

class _HomeScreenDistributorState extends State<HomeScreenDistributor> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        if (mounted) {
          if (AppCache().isUserLoggedIn()) {
            await context.read<LoginProvider>().getUserProfile();
          }
          await context.read<ShoppingProvider>().getHomeDataList();
        }
        // await context.read<ShoppingProvider>().getCategoryList();
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var loginProvider = Provider.of<LoginProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Container(
          margin: AppTheme.boxPadding / 2,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.radius * 4),
            child: loginProvider.userModel == null
                ? Image.asset(
                    Assets.logo,
                    height: 100,
                    width: 100,
                    fit: BoxFit.contain,
                  )
                : Image.network(
                    height: 100,
                    width: 100,
                    loginProvider.userModel?.profileImg ?? "",
                    fit: BoxFit.cover,
                  ),
          ),
        ),
        title: Image.asset(
          Assets.appLogo,
          height: 100,
        ),
        actions: [
          GestureDetector(
            onTap: () {
              // ✅ UserType Check: Customer -> WishlistScreen, Distributor -> WishlistScreenQuickBuy
              if (loginProvider.userType == UserType.distributor) {
                context.pushNamed(AppPages.WishlistScreen);
              } else {
                context.pushNamed(AppPages.WishlistScreenQuickBuy);
              }
            },
            child: Container(
              padding: AppTheme.boxPadding / 2,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Icon(
                Icons.favorite,
                color: context.colorScheme.secondary,
                size: 20,
              ),
            ),
          ),

          AppTheme.horizontalSpacing(),

          // ✅ Cart Icon with Notification Badge
          // Stack(
          //   clipBehavior: Clip.none, // ✅ Ensures badge is positioned outside the Stack
          //   children: [
          //     GestureDetector(
          //       onTap: () {
          //         context.pushNamed(AppPages.cartScreenQuickBuy);
          //       },
          //       child: Container(
          //         padding: AppTheme.boxPadding / 2,
          //         decoration: BoxDecoration(
          //           color: Colors.white,
          //           shape: BoxShape.circle,
          //           border: Border.all(color: Colors.grey.shade200),
          //         ),
          //         child: Icon(
          //           Icons.shopping_cart,
          //           color: context.colorScheme.secondary,
          //           size: 24, // ✅ Icon size increased for better visibility
          //         ),
          //       ),
          //     ),
          //
          //     // ✅ Notification Badge for Cart Items
          //     Consumer<ShoppingProvider>(
          //       builder: (context, shoppingProvider, child) {
          //         int cartCount = shoppingProvider.cartTotalQty.toInt();
          //
          //         if (cartCount == 0) return SizedBox.shrink(); // ✅ Hide if Cart is Empty
          //
          //         return Positioned(
          //           right: -2, // ✅ Moves the badge slightly outside the icon
          //           top: -5, // ✅ Adjusts position upwards
          //           child: Container(
          //             padding: const EdgeInsets.all(5),
          //             decoration: BoxDecoration(
          //               color: context.colorScheme.secondary, // ✅ Same as Cart Icon color
          //               shape: BoxShape.circle,
          //             ),
          //             constraints: const BoxConstraints(
          //               minWidth: 22,
          //               minHeight: 22,
          //             ),
          //             child: Text(
          //               '$cartCount',
          //               style: const TextStyle(
          //                 color: Colors.white,
          //                 fontSize: 12,
          //                 fontWeight: FontWeight.bold,
          //               ),
          //               textAlign: TextAlign.center,
          //             ),
          //           ),
          //         );
          //       },
          //     ),
          //   ],
          // ),
// ... inside your _HomeScreenDistributorState build method

          // ✅ Cart Icon with Notification Badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              Consumer<ShoppingProvider>(
                builder: (context, shoppingProvider, child) {
                  int cartCount = shoppingProvider.cartTotalQty.toInt();

                  // if (cartCount == 0) return SizedBox.shrink();

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          final shoppingProvider =
                              context.read<ShoppingProvider>();

                          // ✅ Call ONLY getCartItems() to refresh data and determine order_type
                          // This single API call will update cartTotalQty and currentOrderType
                          await shoppingProvider.getCartItems();

                          // ✅ Now, use the updated currentOrderType for navigation
                          if (shoppingProvider.currentOrderType == 'Single') {
                            context.pushNamed(AppPages.cartScreenQuickBuy);
                          } else if (shoppingProvider.currentOrderType ==
                              'GRP') {
                            // Assuming 'GRP' is the string value for Group Order
                            context.pushNamed(AppPages.cartScreenGroupOrder);
                          } else {
                            // Fallback: If order type is null, empty, or unexpected,
                            // default to the quick buy cart.
                            context.pushNamed(AppPages.cartScreenQuickBuy);
                            // Optional: Show a toast or snackbar to the user
                            // ScaffoldMessenger.of(context).showSnackBar(
                            //   const SnackBar(content: Text('Cart type not determined. Navigating to default cart.')),
                            // );
                          }
                        },
                        child: Container(
                          padding: AppTheme.boxPadding / 2,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Icon(
                            Icons.shopping_cart,
                            color: context.colorScheme.secondary,
                            size: 24,
                          ),
                        ),
                      ),

                      // 🟢 Badge (remains unchanged)
                      Positioned(
                        right: -2,
                        top: -5,
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: context.colorScheme.secondary,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 22,
                            minHeight: 22,
                          ),
                          child: Text(
                            '$cartCount',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),

          AppTheme.horizontalSpacing(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [
                Color(0xFFFFFFFF),
                Color(0xFFF4F5F9),
              ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
              padding: AppTheme.boxPadding,
              child: Column(
                children: [
                  SearchSection(),
                  const CategorySection(),
                  const BannerSection(),
                ],
              ),
            ),
            Container(
              margin: AppTheme.boxPadding,
              alignment: Alignment.topLeft,
              child: Column(
                children: [
                  if (provider.homeDataModel?.featuredProduct.isNotEmpty ??
                      false)
                    ProductCardScreen(
                      title: 'Featured Products',
                      productList:
                          provider.homeDataModel?.featuredProduct ?? [],
                    ),
                  AppTheme.verticalSpacing(mul: 2),
                  const BrandSection(),
                  Image.asset('assets/quote.png'),
                  AppTheme.verticalSpacing(mul: 2),
                  const PromotionBannerSection(),
                  AppTheme.verticalSpacing(mul: 1),
                  if (provider.homeDataModel?.newArrival.isNotEmpty ?? false)
                    ProductCardScreen(
                      title: 'New Arrivals',
                      productList: provider.homeDataModel?.newArrival ?? [],
                    ),
                  AppTheme.verticalSpacing(mul: 2),
                  if (provider.homeDataModel?.bestSellerList.isNotEmpty ??
                      false)
                    ProductCardScreen(
                      title: 'Best Seller',
                      productList: provider.homeDataModel?.bestSellerList ?? [],
                    ),
                  AppTheme.verticalSpacing(mul: 3),
                  // AchieversSection(),
                  AppTheme.verticalSpacing(mul: 3),
                  // const CustomerReviewSection(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class DeliverySection extends StatelessWidget {
  const DeliverySection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // tileColor: Colors.black12,
      contentPadding: EdgeInsets.zero,
      titleAlignment: ListTileTitleAlignment.center,
      leading: Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFA6E36),
            borderRadius: BorderRadius.circular(AppTheme.radius),
          ),
          child: Icon(Icons.location_on, color: context.colorScheme.secondary)),
      title: Text(
        'Delivery to '.toUpperCase(),
        style: context.textTheme.labelMedium?.copyWith(),
      ),
      subtitle: Text('Adcoff Sector 24, Kota',
          style: context.textTheme.labelMedium
              ?.copyWith(fontWeight: FontWeight.bold, color: Colors.grey)),
      trailing: const Icon(
        Icons.notifications_sharp,
        size: 25,
      ),
    );
  }
}

class SearchSection extends StatefulWidget {
  @override
  State<SearchSection> createState() => _SearchSectionState();
}

class _SearchSectionState extends State<SearchSection> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);

    return Container(
      alignment: Alignment.center,
      padding: AppTheme.boxPadding,
      decoration: BoxDecoration(
        color: const Color(0xFFF4F5F9),
        borderRadius: BorderRadius.circular(AppTheme.radius),
      ),
      child: GestureDetector(
        onTap: () {
          // Navigate to the search screen when the TextField is tapped
          context.pushNamed(AppPages.searchScreen).then((_) {
            // Re-enable TextField focus after returning from the search screen
            setState(() {});
          });
        },
        child: AbsorbPointer(
          child: TextField(
            textAlign: TextAlign.start,
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintStyle: context.textTheme.labelLarge?.copyWith(
                color: const Color(0xFF868889),
              ),
              hintText: 'Search Product',
              prefixIcon: const Icon(
                Icons.search,
                color: Color(0xFF868889),
              ),
            ),
            onChanged: (val) {
              provider.searchContent = val;
              provider.filterSearchResults(val);
              setState(() {});
            },
          ),
        ),
      ),
    );
  }
}

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  // final List<CategoryModel> category;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var category = provider.homeDataModel?.productCateList ?? [];
    return Column(
      // crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // SectionHeader(title: 'Category'),
        AppTheme.verticalSpacing(),
        SizedBox(
          height: 150,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: category.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () async {
                  await provider.getCategoryProductList(
                    catId: category[index].cateId,
                  );
                  context.pushNamed(
                    AppPages.CategoryScreen,
                    pathParameters: {
                      "name": category[index].cateName
                      // ErrorUtils.convertJsonToBase64(category[index].toJson())
                    },
                  );
                },
                child: Container(
                  width: 85,
                  padding: AppTheme.boxPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 35, backgroundColor: const Color(0xFFF4F5F9),
                        // decoration: BoxDecoration(shape: BoxShape.circle),
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppTheme.radius * 5),
                          child: CachedNetworkImage(
                            imageUrl: category[index].iconImg,
                            fit: BoxFit.fill,
                            errorWidget: (context, url, error) => const Icon(
                              Icons.error,
                              color: Colors.black12,
                            ),

                            // height: 50,color: Colors.black,
                            // width: 50,
                          ),
                        ),
                      ),
                      AppTheme.verticalSpacing(mul: 0.5),
                      Flexible(
                          child: Text(category[index].cateName,
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              style: context.textTheme.labelSmall?.copyWith(
                                  color: const Color(0xFF868889),
                                  //Colors.black54,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 9.6))),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class BannerSection extends StatefulWidget {
  const BannerSection({super.key});

  @override
  State<BannerSection> createState() => _BannerSectionState();
}

class _BannerSectionState extends State<BannerSection> {
  // final List<CategoryModel> category;

  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var banner = provider.homeDataModel?.homePageBanner ?? [];
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 200,
            aspectRatio: 0.5,
            viewportFraction: 1,
            autoPlay: banner.length != 1,
            enlargeCenterPage: true,
            onPageChanged: (index, reason) {
              setState(() {
                _current = index;
              });
            },
          ),
          carouselController: _controller,
          items: banner
              .map(
                (e) => Stack(children: [
                  GestureDetector(
                    onTap: e.cateId.isEmpty
                        ? () {}
                        : () async {
                            await provider.getCategoryProductList(
                              catId: int.parse(e.cateId),
                            );
                            context.pushNamed(
                              AppPages.CategoryScreen,
                              pathParameters: {
                                "name":
                                    provider.currentCatProducts.first.cateName
                                // ErrorUtils.convertJsonToBase64(category[index].toJson())
                              },
                            );
                          },
                    child: Container(
                      // margin: AppTheme.boxPadding / 2,
                      decoration: const BoxDecoration(
                          // borderRadius: BorderRadius.circular(AppTheme.radius),
                          color: Colors.transparent,
                          boxShadow: [
                            // BoxShadow(
                            //   spreadRadius: 0.7,
                            //   blurRadius: 2,
                            //   color: context.colorScheme.shadow.withOpacity(0.6),
                            // ),
                          ]),
                      child:
                          // Image.asset('assets/cat.png',
                          // height: 300,
                          //   width: context.screenWidth,
                          //   fit: BoxFit.fill,
                          // ),
                          CachedNetworkImage(
                              imageUrl: e.imgUrl,
                              fit: BoxFit.fill,
                              height: 300,
                              errorWidget: (context, url, error) => Container(
                                    height: 300,
                                    width: context.screenWidth,
                                    color: Colors.white,
                                    child: const Icon(Icons.error),
                                  )),
                    ),
                  ),
                ]),
              )
              .toList(),
        ),
        if (banner.length > 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: banner.asMap().entries.map((entry) {
              return GestureDetector(
                onTap: () => _controller.animateToPage(entry.key),
                child: Container(
                  width: 10.0,
                  height: 10.0,
                  margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Color(0xFF2E5941))
                        .withOpacity(_current == entry.key ? 0.9 : 0.4),
                  ),
                ),
              );
            }).toList(),
          ),
      ],
    );
  }
}

class BrandSection extends StatelessWidget {
  const BrandSection({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var brands = provider.homeDataModel?.productBrandList ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AppTheme.verticalSpacing(),
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: [
        //     const Text('Shop by Brand ',
        //         textAlign: TextAlign.center,
        //         style: TextStyle(
        //           fontWeight: FontWeight.bold,
        //           fontSize: 18,
        //         )),
        //     Image.asset(
        //       'assets/leaf1.png',
        //       alignment: AlignmentDirectional.topStart,
        //       height: 30,
        //     ),
        //   ],
        // ),
        // AppTheme.verticalSpacing(mul: 3),
        // Wrap(
        //     spacing: 5,
        //     runSpacing: 5,
        //     alignment: WrapAlignment.start,
        //     crossAxisAlignment: WrapCrossAlignment.start,
        //     direction: Axis.horizontal,
        //     children: List.generate(
        //       brands.length,
        //       (index) => GestureDetector(
        //         onTap: () async {
        //           await provider.getBrandProductList(
        //               brandId: brands[index].brandId);
        //           context.pushNamed(
        //             AppPages.CategoryScreen,
        //             pathParameters: {
        //               "name": brands[index].brandName
        //               // ErrorUtils.convertJsonToBase64(category[index].toJson())
        //             },
        //           );
        //         },
        //         child: Container(
        //           height: context.screenWidth / 4.4,
        //           // padding: AppTheme.boxPadding,
        //           width: context.screenWidth / 4.4,
        //           decoration: BoxDecoration(
        //               color: Colors.white,
        //               borderRadius: BorderRadius.circular(AppTheme.radius / 2),
        //               boxShadow: const []),
        //           child: Image.network(
        //             brands[index].iconImg,
        //             // height: 100,
        //             // width: context.screenWidth / 4.4,
        //             // fit: BoxFit.fill,
        //           ),
        //         ),
        //       ),
        //     ))
      ],
    );
  }
}

class PromotionBannerSection extends StatefulWidget {
  const PromotionBannerSection({super.key});

  @override
  State<PromotionBannerSection> createState() => _PromotionBannerSectionState();
}

class _PromotionBannerSectionState extends State<PromotionBannerSection> {
  int _current = 0;

  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var specialOffer = provider.homeDataModel?.offerBanner ?? [];
    return Column(
      children: [
        const Text('Offers for you',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        AppTheme.verticalSpacing(mul: 2),
        CarouselSlider(
          options: CarouselOptions(
            height: 200,
            aspectRatio: 1,
            viewportFraction: 1,
            autoPlay: false,
            enlargeCenterPage: true,
            onPageChanged: (index, reason) {
              setState(() {
                _current = index;
              });
            },
          ),
          carouselController: _controller,
          items: specialOffer
              .map(
                (e) => Stack(children: [
                  Container(
                    margin: AppTheme.boxPadding / 2,
                    decoration: BoxDecoration(
                        // borderRadius: BorderRadius.circular(AppTheme.radius),
                        color: Colors.transparent,
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: 0.7,
                            blurRadius: 2,
                            color: context.colorScheme.shadow.withOpacity(0.6),
                          ),
                        ]),
                    child: CachedNetworkImage(
                        imageUrl: e.imgUrl,
                        fit: BoxFit.fill,
                        height: 400,
                        errorWidget: (context, url, error) => Container(
                              height: 400,
                              width: context.screenWidth,
                              color: Colors.white,
                              child: Icon(Icons.error),
                            )),
                  ),
                ]),
              )
              .toList(),
        ),
        if (specialOffer.length > 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: specialOffer.asMap().entries.map((entry) {
              return GestureDetector(
                onTap: () => _controller.animateToPage(entry.key),
                child: Container(
                  width: 10.0,
                  height: 10.0,
                  margin: const EdgeInsets.symmetric(
                      vertical: 8.0, horizontal: 4.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Color(0xFF2E5941))
                        .withOpacity(_current == entry.key ? 0.9 : 0.4),
                  ),
                ),
              );
            }).toList(),
          ),
      ],
    );
    Container(
      // height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.radius),
        color: Color(0xFF2E5941),
      ),
      child: Image.asset('assets/Bannar.png'),
    );
  }
}

class ProductCardScreen extends StatelessWidget {
  const ProductCardScreen({
    this.isShowDetail = false,
    this.title = '',
    this.productList = const [],
    super.key,
  });

  final bool isShowDetail;
  final String title;
  final List<ProductListModel> productList;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: title,
          onPressed: () {
            provider.currentCatProducts = productList;
            context.pushNamed(
              AppPages.CategoryScreen,
              pathParameters: {
                "name": title,
              },
            );
          },
        ),
        GridView.builder(
          shrinkWrap: true, // Important for Column
          physics: NeverScrollableScrollPhysics(), // Avoid scroll conflicts
          itemCount: productList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 items per row
            mainAxisSpacing: 10, // Space vertically
            crossAxisSpacing: 10, // Space horizontally
            childAspectRatio: 0.7, // Adjust height/width ratio
          ),
          itemBuilder: (context, index) {
            return ProductCard(product: productList[index]);
          },
        ),
      ],
    );
  }
}


class ProductCardScreenQuickBuy extends StatelessWidget {
  const ProductCardScreenQuickBuy(
      {this.isShowDetail = false,
      this.title = '',
      this.productList = const [],
      super.key});

  final bool isShowDetail;
  final String title;
  final List<ProductListModel> productList;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    // var bestSeller = provider.homeDataModel?.bestSellerList ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: title,
          onPressed: () {
            provider.currentCatProducts = productList;
            context.pushNamed(
              AppPages.CategoryScreen,
              pathParameters: {
                "name": title
                // ErrorUtils.convertJsonToBase64(category[index].toJson())
              },
            );
          },
        ),
        Container(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: productList.length,
            itemBuilder: (context, index) {
              return ProductCardQuickBuy(product: productList[index]);
            },
          ),
        ),
        // ProductList(
        //   productList: bestSeller,
        // ),
      ],
    );
  }
}

class ProductCardScreenGroupOrder extends StatelessWidget {
  ProductCardScreenGroupOrder(
      {this.isShowDetail = false,
      this.title = '',
      this.productList = const [],
      super.key});

  final bool isShowDetail;
  final String title;
  final List<ProductListModel> productList;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    // var bestSeller = provider.homeDataModel?.bestSellerList ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: title,
          onPressed: () {
            provider.currentCatProducts = productList;
            context.pushNamed(
              AppPages.CategoryScreen,
              pathParameters: {
                "name": title
                // ErrorUtils.convertJsonToBase64(category[index].toJson())
              },
            );
          },
        ),
        Container(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: productList.length,
            itemBuilder: (context, index) {
              return ProductCardGroupOrder(product: productList[index]);
            },
          ),
        ),
        // ProductList(
        //   productList: bestSeller,
        // ),
      ],
    );
  }
}

class AchieversSection extends StatefulWidget {
  AchieversSection({super.key});

  @override
  _AchieversSectionState createState() => _AchieversSectionState();
}

class _AchieversSectionState extends State<AchieversSection> {
  int _current = 0; // Current index of the carousel
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var achiever = provider.homeDataModel?.achieverList ?? [];

    List<Widget> _buildCarouselItems() {
      // Create a list to hold the rows of items
      List<Widget> itemWidgets = [];

      // Loop through the list of achievers and create rows with up to three items each
      for (int i = 0; i < achiever.length; i += 3) {
        // Create a row with up to three items
        itemWidgets.add(
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: achiever
                .sublist(i, i + 3 > achiever.length ? achiever.length : i + 3)
                .map((achiever) => GestureDetector(
                      onTap: () {
                        context.pushNamed(AppPages.achieversListScreen,
                            pathParameters: {
                              "offerId": achiever.achId.toString(),
                            });
                      },
                      child: RewardCard(
                        imageUrl: achiever.achIconImg,
                        title: achiever.achName,
                      ),
                    ))
                .toList(),
          ),
        );
      }

      // Return the list of rows
      return itemWidgets;
    }

    // Split the achievers list into chunks of 3
    List<List<AchieverList>> achieverChunks = [];
    if (achiever != null) {
      for (int i = 0; i < achiever.length; i += 3) {
        achieverChunks.add(achiever.sublist(
            i, i + 3 > achiever.length ? achiever.length : i + 3));
      }
    }

    return Stack(
      children: [
        Image.asset(
          Assets.achiever,
          width: context.screenWidth,
          fit: BoxFit.cover,
          height: context.screenHeight / 3.6,
        ),
        Padding(
          padding: AppTheme.boxPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Achievers 🏅',
                  textAlign: TextAlign.center,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  )),
              AppTheme.verticalSpacing(mul: 2),

              // CarouselSlider
              SizedBox(
                height: context.screenWidth / 2.5,
                child: CarouselSlider(
                  carouselController: _controller,
                  items: _buildCarouselItems(),
                  options: CarouselOptions(
                    height: 200.0,
                    enableInfiniteScroll: false,
                    viewportFraction: 1.0,
                    onPageChanged: (index, reason) {
                      setState(() {
                        _current =
                            index; // Update current index when page changes
                      });
                    },
                  ),
                ),
              ),

              // Dots for carousel
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: achieverChunks.asMap().entries.map((entry) {
                  return GestureDetector(
                    onTap: () => _controller.animateToPage(entry.key),
                    child: Container(
                      width: 10.0,
                      height: 10.0,
                      margin:
                          EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: (Theme.of(context).brightness == Brightness.dark
                                ? Colors.white
                                : Color(0xFF2E5941))
                            .withOpacity(_current == entry.key ? 0.9 : 0.4),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class RewardCard extends StatelessWidget {
  final String imageUrl;
  final String title;

  const RewardCard({super.key, required this.imageUrl, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.network(
          imageUrl,
          fit: BoxFit.cover,
          height: 100,
          width: 100,
        ),
        AppTheme.verticalSpacing(),
        Text(title,
            textAlign: TextAlign.center,
            style: context.textTheme.labelMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            )),
      ],
    );
  }
}

class CustomerReviewSection extends StatelessWidget {
  const CustomerReviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var testimonials = provider.homeDataModel?.testimonial ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('What Our Customer Says',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            AppTheme.horizontalSpacing(),
            Image.asset(
              'assets/leaf1.png',
              alignment: AlignmentDirectional.topStart,
              height: 30,
            ),
          ],
        ),
        AppTheme.verticalSpacing(mul: 2),
        Container(
          color: Colors.transparent,
          // alignment: Alignment.center,
          // margin: AppTheme.boxPadding,
          height: 290,
          width: context.screenWidth,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: testimonials.length,
            itemBuilder: (context, index) => Container(
              padding: AppTheme.boxPadding * 2,
              width: context.screenWidth - 40,
              margin: AppTheme.boxPadding / 2,
              // alignment: Alignment.center,
              decoration: BoxDecoration(
                // boxShadow: [
                // BoxShadow(
                // spreadRadius: 0.1,
                // blurRadius: 2,
                // color: context.colorScheme.shadow.withOpacity(0.4),
                // )
                // ],
                borderRadius: BorderRadius.circular(AppTheme.radius),
                color: Colors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/vector.png',
                    height: 30,
                  ),
                  AppTheme.verticalSpacing(mul: 2),
                  Text(
                    testimonials[index].testMsg,
                    maxLines: 7,
                    style: context.textTheme.labelMedium?.copyWith(
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF4D4D4D)),
                    textAlign: TextAlign.justify,
                  ),
                  AppTheme.verticalSpacing(mul: 2),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.orange,
                        radius: 25,
                        child: testimonials[index].profileImg.isNotEmpty
                            ? ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(AppTheme.radius * 5),
                                child: Image.network(
                                  testimonials[index].profileImg,
                                ),
                              )
                            : const Icon(Icons.person, color: Colors.white),
                      ),
                      AppTheme.horizontalSpacing(),
                      Column(
                        children: [
                          Text(
                            testimonials[index].name.toUpperCase(),
                            style: context.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.0,
                                color: Colors.black),
                          ),
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;

  const SectionHeader(
      {super.key, required this.title, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: context.textTheme.titleMedium),
        CustomTextBtn(
          onPressed: onPressed,
          text: 'View All',
          color: Colors.grey,
        ),
      ],
    );
  }
}

class ProductCard extends StatefulWidget {
  const ProductCard({required this.product, super.key});

  final ProductListModel product;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

// class _ProductCardState extends State<ProductCard> {
//   bool isWish = false;
//   bool isCart = false;
//   var userType;
//
//   @override
//   void initState() {
//     super.initState();
//     isWish = widget.product.wishList == '1';
//     isCart = context.read<ShoppingProvider>().cartModel.any(
//           (element) => element.productid == widget.product.productid,
//         );
//     WidgetsBinding.instance.addPostFrameCallback(
//       (timeStamp) async {
//         var provider = context.read<ShoppingProvider>();
//         userType = await provider.cache.getUserType();
//         setState(() {});
//       },
//     );
//   }
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     isWish = context.read<ShoppingProvider>().wishlistModel?.any(
//               (element) => element.productid == widget.product.productid,
//             ) ??
//         false;
//     isCart = context.read<ShoppingProvider>().cartModel.any(
//           (element) => element.productid == widget.product.productid,
//         );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<ShoppingProvider>(context);
//     return GestureDetector(
//       onTap: () async {
//         await provider.getProductDetail(
//             prodId: widget.product.productid.toString());
//         context.pushNamed(AppPages.productDetailScreen,
//             pathParameters: {"id": "${widget.product.productid}"});
//       },
//       child: Container(
//         padding: AppTheme.boxPadding,
//         width: context.screenWidth / 2.2,
//         margin: AppTheme.boxPadding / 2,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(AppTheme.radius),
//           color: Colors.white,
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,   // 🔥 FIX OVERFLOW
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Stack(children: [
//               // Container(
//               //   alignment: Alignment.center,
//               //   height: 150,
//               //   child: CachedNetworkImage(
//               //     imageUrl: widget.product.imgUrl,
//               //     fit: BoxFit.fill,
//               //     alignment: Alignment.center,
//               //     height: 150,
//               //     width: 200,
//               //     errorWidget: (context, url, error) => Container(
//               //         alignment: Alignment.center,
//               //         height: 150,
//               //         width: 150,
//               //         child: const Icon(Icons.error)),
//               //   ),
//               // ),
//               // Positioned(
//               //   right: 5,
//               //   top: 5,
//               //   child: Container(
//               //     height: 35,
//               //     alignment: Alignment.center,
//               //     decoration: const BoxDecoration(
//               //         color: Colors.white, shape: BoxShape.circle),
//               //     child: IconButton(
//               //       onPressed: () async {
//               //         setState(() => isWish = !isWish);
//               //         await provider.addToWishList(
//               //             productId: widget.product.productid.toString(),
//               //             isAdded: isWish ? "1" : "0");
//               //       },
//               //       iconSize: 20,
//               //       icon: Icon(
//               //         isWish ? Icons.favorite : Icons.favorite_border,
//               //         color: isWish ? Colors.red : Colors.grey.shade400,
//               //       ),
//               //     ),
//               //   ),
//               // )  // Container(
//               //   alignment: Alignment.center,
//               //   height: 150,
//               //   child: CachedNetworkImage(
//               //     imageUrl: widget.product.imgUrl,
//               //     fit: BoxFit.fill,
//               //     alignment: Alignment.center,
//               //     height: 150,
//               //     width: 200,
//               //     errorWidget: (context, url, error) => Container(
//               //         alignment: Alignment.center,
//               //         height: 150,
//               //         width: 150,
//               //         child: const Icon(Icons.error)),
//               //   ),
//               // ),
//               // Positioned(
//               //   right: 5,
//               //   top: 5,
//               //   child: Container(
//               //     height: 35,
//               //     alignment: Alignment.center,
//               //     decoration: const BoxDecoration(
//               //         color: Colors.white, shape: BoxShape.circle),
//               //     child: IconButton(
//               //       onPressed: () async {
//               //         setState(() => isWish = !isWish);
//               //         await provider.addToWishList(
//               //             productId: widget.product.productid.toString(),
//               //             isAdded: isWish ? "1" : "0");
//               //       },
//               //       iconSize: 20,
//               //       icon: Icon(
//               //         isWish ? Icons.favorite : Icons.favorite_border,
//               //         color: isWish ? Colors.red : Colors.grey.shade400,
//               //       ),
//               //     ),
//               //   ),
//               // )
//
//               Container(
//                 alignment: Alignment.center,
//                 height: 180, // Increased height for better display
//                 child: CachedNetworkImage(
//                   imageUrl: widget.product.imgUrl,
//                   fit: BoxFit.fill,
//                   alignment: Alignment.center,
//                   height: 180,
//                   width: 200,
//                   errorWidget: (context, url, error) => Container(
//                     alignment: Alignment.center,
//                     height: 150,
//                     width: 150,
//                     child: const Icon(Icons.error),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 right: 5,
//                 top: 5,
//                 child: Container(
//                   height: 35,
//                   alignment: Alignment.center,
//                   decoration: const BoxDecoration(
//                       color: Colors.white, shape: BoxShape.circle),
//                   child: IconButton(
//                     onPressed: () async {
//                       setState(() => isWish = !isWish);
//                       await provider.addToWishList(
//                           productId: widget.product.productid.toString(),
//                           isAdded: isWish ? "1" : "0");
//                     },
//                     iconSize: 20,
//                     icon: Icon(
//                       isWish ? Icons.favorite : Icons.favorite_border,
//                       color: isWish ? Colors.red : Colors.grey.shade400,
//                     ),
//                   ),
//                 ),
//               )
//             ]),
//             AppTheme.verticalSpacing(),
//             Text(widget.product.name,
//                 maxLines: 1,
//                 overflow: TextOverflow.clip,
//                 style: context.textTheme.labelLarge?.copyWith(
//                   letterSpacing: 0.0,
//                   fontWeight: FontWeight.w600,
//                 )),
//             AppTheme.verticalSpacing(),
//             Row(
//               children: [
//                 Text(
//                     'Rs. ${provider.cache.isUserLoggedIn() ? widget.product.mrp : widget.product.mrp} ',
//                     style: context.textTheme.bodyMedium?.copyWith(
//                         fontWeight: FontWeight.bold,
//                         letterSpacing: 0.0,
//                         color: Color(0xFF2E5941))),
//                 provider.cache.isUserLoggedIn()
//                     ? Text('Rs. ${widget.product.mrp}',
//                         style: context.textTheme.bodySmall?.copyWith(
//                             fontWeight: FontWeight.w500,
//                             letterSpacing: 0.0,
//                             decoration: TextDecoration.lineThrough,
//                             color: Colors.grey))
//                     : SizedBox(),
//               ],
//             ),
//             Divider(color: Colors.grey.shade300),
//             // if (userType == "JOY") // Sirf "JOY" ke liye button show hoga
//               GestureDetector(
//                 onTap: !provider.cache.isUserLoggedIn()
//                     ? () {
//                         context.pushNamed(AppPages.customerSelection);
//                       }
//                     : () async {
//                         if (isCart) {
//                           context.pushNamed(AppPages.CartScreen);
//                         } else {
//                           // ✅ Add item to cart
//                           await provider.addCartItems(
//                               currentProduct: widget.product);
//
//                           // ✅ Refresh cart badge
//                           await provider.getCartItems();
//
//                           // ✅ Update UI
//                           setState(() {
//                             isCart = true;
//                           });
//
//                           // ✅ Show confirmation
//                           ErrorUtils.showSuccessSnackBar(
//                               'Product added to cart successfully!');
//                         }
//                       },
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.shopping_bag_outlined,
//                       color: context.colorScheme.secondary,
//                     ),
//                     Text(isCart ? " Go to cart" : ' Add to cart'),
//                   ],
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class _ProductCardState extends State<ProductCard> {
  bool isWish = false;
  bool isCart = false;
  var userType;

  @override
  void initState() {
    super.initState();
    isWish = widget.product.wishList == '1';
    isCart = context.read<ShoppingProvider>().cartModel.any(
          (element) => element.productid == widget.product.productid,
    );

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      var provider = context.read<ShoppingProvider>();
      userType = await provider.cache.getUserType();
      setState(() {});
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    isWish = context.read<ShoppingProvider>().wishlistModel?.any(
          (element) => element.productid == widget.product.productid,
    ) ??
        false;

    isCart = context.read<ShoppingProvider>().cartModel.any(
          (element) => element.productid == widget.product.productid,
    );
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);

    return GestureDetector(
      onTap: () async {
        await provider.getProductDetail(
            prodId: widget.product.productid.toString());

        context.pushNamed(
          AppPages.productDetailScreen,
          pathParameters: {"id": "${widget.product.productid}"},
        );
      },
      child: Container(
        padding: AppTheme.boxPadding,
        width: context.screenWidth / 2.2,
        margin: AppTheme.boxPadding / 2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTheme.radius),
          color: Colors.white,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    alignment: Alignment.center,
                    width: double.infinity,
                    child: CachedNetworkImage(
                      imageUrl: widget.product.imgUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                  Positioned(
                    right: 5,
                    top: 5,
                    child: Container(
                      height: 35,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () async {
                          setState(() => isWish = !isWish);
                          await provider.addToWishList(
                            productId: widget.product.productid.toString(),
                            isAdded: isWish ? "1" : "0",
                          );
                        },
                        iconSize: 20,
                        icon: Icon(
                          isWish ? Icons.favorite : Icons.favorite_border,
                          color: isWish ? Colors.red : Colors.grey.shade400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            AppTheme.verticalSpacing(),

            Text(
              widget.product.name,
              maxLines: 2,
              overflow: TextOverflow.clip,
              style: context.textTheme.labelLarge?.copyWith(
                letterSpacing: 0.0,
                fontWeight: FontWeight.w600,
              ),
            ),

            AppTheme.verticalSpacing(),

            Row(
              children: [
                Text(
                  'DP. ${provider.cache.isUserLoggedIn() ? widget.product.dp : widget.product.mrp}',
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.0,
                    color: const Color(0xFF2E5941),
                  ),
                ),
                provider.cache.isUserLoggedIn()
                    ? Text(
                  'Rs. ${widget.product.mrp}',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.0,
                    decoration: TextDecoration.lineThrough,
                    color: Colors.grey,
                  ),
                )
                    : const SizedBox(),
              ],
            ),

            Divider(color: Colors.grey.shade300),

            GestureDetector(
              onTap: !provider.cache.isUserLoggedIn()
                  ? () {
                context.pushNamed(AppPages.customerSelection);
              }
                  : () async {
                if (isCart) {
                  context.pushNamed(AppPages.CartScreen);
                } else {
                  await provider.addCartItems(
                      currentProduct: widget.product);

                  await provider.getCartItems();

                  setState(() => isCart = true);

                  ErrorUtils.showSuccessSnackBar(
                      'Product added to cart successfully!');
                }
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    color: context.colorScheme.secondary,
                  ),
                  Text(isCart ? " Go to cart" : " Add to cart"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCardQuickBuy extends StatefulWidget {
  const ProductCardQuickBuy({required this.product, super.key});

  final ProductListModel product;

  @override
  State<ProductCardQuickBuy> createState() => _ProductCardQuickBuyState();
}

// class _ProductCardQuickBuyState extends State<ProductCardQuickBuy> {
//   bool isWish = false;
//   bool isCart = false;
//   var userType;
//
//   @override
//   void initState() {
//     super.initState();
//     isWish = widget.product.wishList == '1';
//     isCart = context.read<ShoppingProvider>().cartModel.any(
//           (element) => element.productid == widget.product.productid,
//     );
//     WidgetsBinding.instance.addPostFrameCallback(
//           (timeStamp) async {
//         var provider = context.read<ShoppingProvider>();
//         userType = await provider.cache.getUserType();
//         setState(() {});
//       },
//     );
//   }
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     isWish = context.read<ShoppingProvider>().wishlistModel?.any(
//           (element) => element.productid == widget.product.productid,
//     ) ??
//         false;
//     isCart = context.read<ShoppingProvider>().cartModel.any(
//           (element) => element.productid == widget.product.productid,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<ShoppingProvider>(context);
//     return GestureDetector(
//       onTap: () async {
//         await provider.getProductDetail(
//             prodId: widget.product.productid.toString());
//         context.pushNamed(AppPages.productDetailScreenQuickBuy,
//             pathParameters: {"id": "${widget.product.productid}"});
//       },
//       child: Container(
//         padding: AppTheme.boxPadding,
//         width: context.screenWidth / 2.2,
//         margin: AppTheme.boxPadding / 2,
//         constraints: BoxConstraints(minHeight: 320, maxHeight: 380), // Increased height
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(AppTheme.radius),
//           color: Colors.white,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min, // Prevents unnecessary stretching
//           children: [
//             Expanded(
//               child: Stack(
//                 children: [
//                   Container(
//                     alignment: Alignment.center,
//                     height: 180, // Increased height for better display
//                     child: CachedNetworkImage(
//                       imageUrl: widget.product.imgUrl,
//                       fit: BoxFit.fill,
//                       alignment: Alignment.center,
//                       height: 180,
//                       width: 200,
//                       errorWidget: (context, url, error) => Container(
//                         alignment: Alignment.center,
//                         height: 150,
//                         width: 150,
//                         child: const Icon(Icons.error),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     right: 5,
//                     top: 5,
//                     child: Container(
//                       height: 35,
//                       alignment: Alignment.center,
//                       decoration: const BoxDecoration(
//                           color: Colors.white, shape: BoxShape.circle),
//                       child: IconButton(
//                         onPressed: () async {
//                           setState(() => isWish = !isWish);
//                           await provider.addToWishList(
//                               productId: widget.product.productid.toString(),
//                               isAdded: isWish ? "1" : "0");
//                         },
//                         iconSize: 20,
//                         icon: Icon(
//                           isWish ? Icons.favorite : Icons.favorite_border,
//                           color: isWish ? Colors.red : Colors.grey.shade400,
//                         ),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//             AppTheme.verticalSpacing(),
//             // Use Flexible or SizedBox to prevent overflow
//             SizedBox(
//               height: 90, // Increase height as needed
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(widget.product.name,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: context.textTheme.labelLarge?.copyWith(
//                         letterSpacing: 0.0,
//                         fontWeight: FontWeight.w600,
//                       )),
//                   AppTheme.verticalSpacing(),
//                   Row(
//                     children: [
//                       Text(
//                         'DP. ${provider.cache.isUserLoggedIn() ? widget.product.dp : widget.product.mrp} ',
//                         style: context.textTheme.bodyMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 0.0,
//                             color:Color(0xFF2E5941)),
//                       ),
//                       SizedBox(width: 5),
//                       provider.cache.isUserLoggedIn()
//                           ? Text(
//                         'Rs. ${widget.product.mrp}',
//                         style: context.textTheme.bodySmall?.copyWith(
//                             fontWeight: FontWeight.w500,
//                             letterSpacing: 0.0,
//                             decoration: TextDecoration.lineThrough,
//                             color: Colors.grey),
//                       )
//                           : SizedBox(),
//                     ],
//                   ),
//                   AppTheme.verticalSpacing(),
//                   Row(
//                     children: [
//                       Text(
//                         'FBV:${widget.product.pv}',
//                         style: context.textTheme.bodyMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 0.0,
//                             color:Color(0xFF2E5941)),
//                       ),
//                       SizedBox(width: 5),
//                       provider.cache.isUserLoggedIn()
//                           ? Text(
//                         'RBV: ${widget.product.bv}',
//                         style: context.textTheme.bodySmall?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 0.0,
//                             color:Color(0xFF2E5941)),
//                       )
//                           : SizedBox(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(color: Colors.grey.shade300),
//             GestureDetector(
//               onTap: !provider.cache.isUserLoggedIn()
//                   ? () {
//                 context.pushNamed(AppPages.customerSelection);
//               }
//                   : () async {
//                 if (isCart) {
//                   context.pushNamed(AppPages.cartScreenQuickBuy);
//                 } else {
//                   final response = await provider.addCartItemsQuickBuy(
//                     currentProduct: widget.product,
//                   );
//
//                   if (response.statusCode == 200 && response.data['status'] == true) {
//                     await provider.getCartItems();
//                     setState(() {
//                       isCart = true;
//                     });
//                     ErrorUtils.showSuccessSnackBar('Product added to cart successfully!');
//                   } else {
//                     // 🔴 Show error returned from API
//                     String errorMessage = response.data['message'] ?? 'Failed to add to cart';
//                     ErrorUtils.showErrorSnackBar(errorMessage);
//                   }
//                 }
//               },
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 5),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.shopping_bag_outlined,
//                       color: context.colorScheme.secondary,
//                     ),
//                     Text(isCart ? " Go to cart" : ' Add to cart'),
//                   ],
//                 ),
//               ),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }

//
// class ProductCardGroupOrder extends StatefulWidget {
//   ProductCardGroupOrder({required this.product, super.key});
//
//   final ProductListModel product;
//
//   @override
//   State<ProductCardGroupOrder> createState() => _ProductCardGroupOrderState();
// }
//
// class _ProductCardGroupOrderState extends State<ProductCardGroupOrder> {
//   bool isWish = false;
//   bool isCart = false;
//   bool isSameTeam = false;
//   var userType;
//
//   @override
//   void initState() {
//     super.initState();
//     isWish = widget.product.wishList == '1';
//     var provider = context.read<ShoppingProvider>();
//
//     isCart = provider.cartModel.any(
//           (element) => element.productid == widget.product.productid,
//     );
//
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       final prefs = await  SharedPreferences.getInstance();
//       String? cartTeamId = prefs.getString('currentTeamDistno'); // Team ID used in cart
//       String? currentTeamId = prefs.getString('savedTeamId'); // Team ID from Team ID field
//
//       setState(() {
//         isSameTeam = cartTeamId == currentTeamId;
//       });
//
//       userType = await provider.cache.getUserType();
//     });
//   }
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     var provider = context.read<ShoppingProvider>();
//     isWish = provider.wishlistModel?.any(
//           (element) => element.productid == widget.product.productid,
//     ) ??
//         false;
//     isCart = provider.cartModel.any(
//           (element) => element.productid == widget.product.productid,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<ShoppingProvider>(context);
//     return GestureDetector(
//       onTap: () async {
//         await provider.getProductDetail(
//             prodId: widget.product.productid.toString());
//         context.pushNamed(AppPages.productDetailScreenGroupOrder,
//             pathParameters: {"id": "${widget.product.productid}"});
//       },
//       child: Container(
//         padding: AppTheme.boxPadding,
//         width: context.screenWidth / 2.2,
//         margin: AppTheme.boxPadding / 2,
//         constraints: const BoxConstraints(minHeight: 320, maxHeight: 380),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(AppTheme.radius),
//           color: Colors.white,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Expanded(
//               child: Stack(
//                 children: [
//                   Container(
//                     alignment: Alignment.center,
//                     height: 180,
//                     child: CachedNetworkImage(
//                       imageUrl: widget.product.imgUrl,
//                       fit: BoxFit.fill,
//                       alignment: Alignment.center,
//                       height: 180,
//                       width: 200,
//                       errorWidget: (context, url, error) => Container(
//                         alignment: Alignment.center,
//                         height: 150,
//                         width: 150,
//                         child: const Icon(Icons.error),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     right: 5,
//                     top: 5,
//                     child: Container(
//                       height: 35,
//                       alignment: Alignment.center,
//                       decoration: const BoxDecoration(
//                           color: Colors.white, shape: BoxShape.circle),
//                       child: IconButton(
//                         onPressed: () async {
//                           setState(() => isWish = !isWish);
//                           await provider.addToWishList(
//                               productId: widget.product.productid.toString(),
//                               isAdded: isWish ? "1" : "0");
//                         },
//                         iconSize: 20,
//                         icon: Icon(
//                           isWish ? Icons.favorite : Icons.favorite_border,
//                           color: isWish ? Colors.red : Colors.grey.shade400,
//                         ),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//             AppTheme.verticalSpacing(),
//             SizedBox(
//               height: 90,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(widget.product.name,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: context.textTheme.labelLarge?.copyWith(
//                         letterSpacing: 0.0,
//                         fontWeight: FontWeight.w600,
//                       )),
//                   AppTheme.verticalSpacing(),
//                   Row(
//                     children: [
//                       Text(
//                         'DP. ${provider.cache.isUserLoggedIn() ? widget.product.dp : widget.product.mrp} ',
//                         style: context.textTheme.bodyMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 0.0,
//                             color:Color(0xFF2E5941)),
//                       ),
//                       const SizedBox(width: 5),
//                       provider.cache.isUserLoggedIn()
//                           ? Text(
//                         'Rs. ${widget.product.mrp}',
//                         style: context.textTheme.bodySmall?.copyWith(
//                             fontWeight: FontWeight.w500,
//                             letterSpacing: 0.0,
//                             decoration: TextDecoration.lineThrough,
//                             color: Colors.grey),
//                       )
//                           : const SizedBox(),
//                     ],
//                   ),
//                   AppTheme.verticalSpacing(),
//                   Row(
//                     children: [
//                       Text(
//                         'FBV:${widget.product.pv}',
//                         style: context.textTheme.bodyMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 0.0,
//                             color:Color(0xFF2E5941)),
//                       ),
//                       const SizedBox(width: 5),
//                       provider.cache.isUserLoggedIn()
//                           ? Text(
//                         'RBV: ${widget.product.bv}',
//                         style: context.textTheme.bodySmall?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 0.0,
//                             color:Color(0xFF2E5941)),
//                       )
//                           : const SizedBox(),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Divider(color: Colors.grey.shade300),
//             GestureDetector(
//               onTap: !provider.cache.isUserLoggedIn()
//                   ? () {
//                 context.pushNamed(AppPages.customerSelection);
//               }
//                   : () async {
//                 if (isCart && isSameTeam) {
//                   context.pushNamed(AppPages.cartScreenGroupOrder);
//                 } else {
//                   await provider.addCartItemsGroupOrder(
//                     currentProduct: widget.product,
//                   );
//                   await provider.getCartItems();
//
//                   setState(() {
//                     isCart = true;
//                   });
//
//                   ErrorUtils.showSuccessSnackBar('Product added to cart successfully!');
//
//                   // 🟢 Navigate to CartScreenGroupOrder after adding to cart
//                   await Future.delayed(Duration(seconds: 1)); // optional delay
//                   context.pushNamed(AppPages.cartScreenGroupOrder);
//                 }
//
//               },
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 5),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.shopping_bag_outlined,
//                       color: context.colorScheme.secondary,
//                     ),
//                     Text(
//                       isCart
//                           ? (isSameTeam ? " Go to cart" : " Add to cart")
//                           : " Add to cart",
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class _ProductCardQuickBuyState extends State<ProductCardQuickBuy> {
  bool isWish = false;
  var userType;

  @override
  void initState() {
    super.initState();
    isWish = widget.product.wishList == '1';

    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        var provider = context.read<ShoppingProvider>();
        userType = await provider.cache.getUserType();
        setState(() {}); // Rebuild to reflect userType changes (e.g., DP/MRP)
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    isWish = context.read<ShoppingProvider>().wishlistModel?.any(
              (element) => element.productid == widget.product.productid,
            ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);

    // This finds the specific CartModel entry for the product on THIS card.
    // It will be null if the product is not in the cart.
    final CartModel? cartItemInProvider = provider.cartModel.firstWhereOrNull(
      (cartItem) => cartItem.productid == widget.product.productid,
    );

    // The button text should simply reflect if the product is in the cart at all.
    final bool isProductInCart = cartItemInProvider != null;

    return GestureDetector(
      // Main product card tap (for product detail screen)
      onTap: () async {
        await provider.getProductDetail(
            prodId: widget.product.productid.toString());
        context.pushNamed(AppPages.productDetailScreenQuickBuy,
            pathParameters: {"id": "${widget.product.productid}"});
      },
      child: Container(
        padding: AppTheme.boxPadding,
        width: context.screenWidth / 2.2,
        margin: AppTheme.boxPadding / 2,
        constraints: const BoxConstraints(
            minHeight: 320, maxHeight: 380), // Increased height
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTheme.radius),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // Prevents unnecessary stretching
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    alignment: Alignment.center,
                    height: 180, // Increased height for better display
                    child: CachedNetworkImage(
                      imageUrl: widget.product.imgUrl,
                      fit: BoxFit.fill,
                      alignment: Alignment.center,
                      height: 180,
                      width: 200,
                      errorWidget: (context, url, error) => Container(
                        alignment: Alignment.center,
                        height: 150,
                        width: 150,
                        child: const Icon(Icons.error),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 5,
                    top: 5,
                    child: Container(
                      height: 35,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                          color: Colors.white, shape: BoxShape.circle),
                      child: IconButton(
                        onPressed: () async {
                          setState(() => isWish = !isWish);
                          await provider.addToWishList(
                              productId: widget.product.productid.toString(),
                              isAdded: isWish ? "1" : "0");
                        },
                        iconSize: 20,
                        icon: Icon(
                          isWish ? Icons.favorite : Icons.favorite_border,
                          color: isWish ? Colors.red : Colors.grey.shade400,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            AppTheme.verticalSpacing(),
            SizedBox(
              height: 90, // Set fixed height to prevent overflow
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelLarge?.copyWith(
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                      )),
                  AppTheme.verticalSpacing(),
                  Row(
                    children: [
                      Text(
                        'DP. ${provider.cache.isUserLoggedIn() ? widget.product.dp : widget.product.mrp} ',
                        style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.0,
                            color: Color(0xFF2E5941)),
                      ),
                      const SizedBox(width: 5),
                      provider.cache.isUserLoggedIn()
                          ? Text(
                              'Rs. ${widget.product.mrp}',
                              style: context.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.0,
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey),
                            )
                          : const SizedBox(),
                    ],
                  ),
                  AppTheme.verticalSpacing(),
                  Row(
                    children: [
                      Text(
                        'PV:${widget.product.pv}',
                        style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.0,
                            color: Color(0xFF2E5941)),
                      ),
                      const SizedBox(width: 5),
                      // provider.cache.isUserLoggedIn()
                      //     ? Text(
                      //         'RBV: ${widget.product.bv}',
                      //         style: context.textTheme.bodySmall?.copyWith(
                      //             fontWeight: FontWeight.bold,
                      //             letterSpacing: 0.0,
                      //             color: Color(0xFF2E5941)),
                      //       )
                      //     : const SizedBox(),
                    ],
                  ),
                ],
              ),
            ),
            Divider(color: Colors.grey.shade300),
            // --- The Add to Cart / Go to Cart Button ---
            GestureDetector(
              onTap: () async {
                // If user is not logged in, direct to customer selection
                if (!provider.cache.isUserLoggedIn()) {
                  context.pushNamed(AppPages.customerSelection);
                  return;
                }

                // If the product is found in the cart (meaning `cartItemInProvider` is not null)
                if (isProductInCart) {
                  // Now, specifically check the `is_package_item` property from the `cartItemInProvider`
                  // because this tells us how it's actually recorded in the cart.
                  if (cartItemInProvider!.ispackageItem == "Y") {
                    _showPackageAlert(context); // Show alert for package items
                    return; // Stop further execution
                  } else {
                    // It's in the cart AND it's a non-package item (N), so navigate to cart.
                    context.pushNamed(AppPages.cartScreenQuickBuy);
                    return; // Stop further execution
                  }
                } else {
                  // If the product is NOT in the cart, proceed to add it.
                  // `addCartItemsQuickBuy` will handle adding it based on `widget.product`'s details.
                  final response = await provider.addCartItemsQuickBuy(
                    currentProduct: widget.product,
                  );

                  // `addCartItemsQuickBuy` is expected to handle showing success/error snackbars internally.
                  // The UI will automatically update when provider.getCartItems() finishes
                  // and notifies listeners, re-evaluating `isProductInCart` on the next build.
                }
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      color: context.colorScheme.secondary,
                    ),
                    // Display "Go to cart" if product ID is found in cart, otherwise "Add to cart"
                    Text(isProductInCart ? " Go to cart" : ' Add to cart'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Utility alert methods ---
  void _showPackageAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Not Allowed'),
        content: const Text(
            'Package item quantity cannot be changed from here. Please go to cart.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showCannotDeletePackageAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Cannot Delete Package Item'),
        content: const Text(
            'This is a package item and cannot be deleted individually. Please use the "Clear All Cart" button to remove all items.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class ProductCardGroupOrder extends StatefulWidget {
  ProductCardGroupOrder({required this.product, super.key});

  final ProductListModel product;

  @override
  State<ProductCardGroupOrder> createState() => _ProductCardGroupOrderState();
}

class _ProductCardGroupOrderState extends State<ProductCardGroupOrder> {
  bool isWish = false;
  bool isCart = false;
  bool isSameTeam = false;
  var userType;

  @override
  void initState() {
    super.initState();
    isWish = widget.product.wishList == '1';
    var provider = context.read<ShoppingProvider>();

    isCart = provider.cartModel.any(
      (element) => element.productid == widget.product.productid,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final prefs = await SharedPreferences.getInstance();
      String? cartTeamId =
          prefs.getString('currentTeamDistno'); // Team ID used in cart
      String? currentTeamId =
          prefs.getString('savedTeamId'); // Team ID from Team ID field

      setState(() {
        isSameTeam = cartTeamId == currentTeamId;
      });

      userType = await provider.cache.getUserType();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    var provider = context.read<ShoppingProvider>();
    isWish = provider.wishlistModel?.any(
          (element) => element.productid == widget.product.productid,
        ) ??
        false;
    isCart = provider.cartModel.any(
      (element) => element.productid == widget.product.productid,
    );
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    return GestureDetector(
      onTap: () async {
        await provider.getProductDetail(
            prodId: widget.product.productid.toString());
        context.pushNamed(AppPages.productDetailScreenGroupOrder,
            pathParameters: {"id": "${widget.product.productid}"});
      },
      child: Container(
        padding: AppTheme.boxPadding,
        width: context.screenWidth / 2.2,
        margin: AppTheme.boxPadding / 2,
        constraints: const BoxConstraints(minHeight: 320, maxHeight: 380),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTheme.radius),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    alignment: Alignment.center,
                    height: 180,
                    child: CachedNetworkImage(
                      imageUrl: widget.product.imgUrl,
                      fit: BoxFit.fill,
                      alignment: Alignment.center,
                      height: 180,
                      width: 200,
                      errorWidget: (context, url, error) => Container(
                        alignment: Alignment.center,
                        height: 150,
                        width: 150,
                        child: const Icon(Icons.error),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 5,
                    top: 5,
                    child: Container(
                      height: 35,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                          color: Colors.white, shape: BoxShape.circle),
                      child: IconButton(
                        onPressed: () async {
                          setState(() => isWish = !isWish);
                          await provider.addToWishList(
                              productId: widget.product.productid.toString(),
                              isAdded: isWish ? "1" : "0");
                        },
                        iconSize: 20,
                        icon: Icon(
                          isWish ? Icons.favorite : Icons.favorite_border,
                          color: isWish ? Colors.red : Colors.grey.shade400,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            AppTheme.verticalSpacing(),
            SizedBox(
              height: 90,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelLarge?.copyWith(
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                      )),
                  AppTheme.verticalSpacing(),
                  Row(
                    children: [
                      Text(
                        'DP. ${provider.cache.isUserLoggedIn() ? widget.product.dp : widget.product.mrp} ',
                        style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.0,
                            color: Color(0xFF2E5941)),
                      ),
                      const SizedBox(width: 5),
                      provider.cache.isUserLoggedIn()
                          ? Text(
                              'Rs. ${widget.product.mrp}',
                              style: context.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.0,
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey),
                            )
                          : const SizedBox(),
                    ],
                  ),
                  AppTheme.verticalSpacing(),
                  Row(
                    children: [
                      Text(
                        'PV:${widget.product.pv}',
                        style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.0,
                            color: Color(0xFF2E5941)),
                      ),
                      const SizedBox(width: 5),
                      provider.cache.isUserLoggedIn()
                          ? Text(
                              'RBV: ${widget.product.bv}',
                              style: context.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.0,
                                  color: Color(0xFF2E5941)),
                            )
                          : const SizedBox(),
                    ],
                  ),
                ],
              ),
            ),
            Divider(color: Colors.grey.shade300),
            GestureDetector(
              onTap: !provider.cache.isUserLoggedIn()
                  ? () {
                      context.pushNamed(AppPages.customerSelection);
                    }
                  : () async {
                      if (isCart && isSameTeam) {
                        context.pushNamed(AppPages.cartScreenGroupOrder);
                      } else {
                        // Call the addCartItemsGroupOrder and store its response
                        final apiResponse =
                            await provider.addCartItemsGroupOrder(
                          currentProduct: widget.product,
                        );

                        if (apiResponse.statusCode == 200) {
                          // Assuming 200 indicates success
                          await provider.getCartItems();
                          setState(() {
                            isCart = true;
                          });
                          ErrorUtils.showSuccessSnackBar(
                              'Product added to cart successfully!');
                        } else {
                          // Display the error message from the ApiResponse
                          ErrorUtils.showErrorSnackBar(apiResponse.message ??
                              'Failed to add product to cart.');
                          // Optionally, if the error is "Team ID missing or invalid",
                          // you might want to navigate to a screen where the user can select/set the team ID.
                          if (apiResponse.message ==
                              "Team ID missing or invalid") {
                            // Example: Navigate to a team selection screen
                            // context.pushNamed(AppPages.teamSelectionScreen);
                            // You could also show a specific dialog or prompt here.
                          }
                        }
                      }
                    },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      color: context.colorScheme.secondary,
                    ),
                    Text(
                      isCart
                          ? (isSameTeam ? " Go to cart" : " Add to cart")
                          : " Add to cart",
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
