import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:provider/provider.dart';

import '../../constants/constant_variables.dart';
import '../../model/rating_rewiew_model.dart';
import '../../providers/loginProvider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/error_utils.dart';
import 'home_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({required this.id, super.key});
  final String id;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}
class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int currentImageIndex = 0;
  bool isWish = false;
  var userType;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ShoppingProvider>().getProductReview(productId: widget.id);
    isWish = context.read<ShoppingProvider>()
        .productDetail
        ?.productDetails
        .first
        .wishList ==
        '1'
        ? true
        : false;

    WidgetsBinding.instance.addPostFrameCallback(
          (timeStamp) async {
        var provider = context.read<ShoppingProvider>();
        userType = await provider.cache.getUserType();
        setState(() {});
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var providers = Provider.of<LoginProvider>(context);


    var currentProduct = provider.productDetail;
    var ratingReview = provider.ratingReviewModel;
    return Scaffold(
      appBar: AppBar(
        actions: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              GestureDetector(
                onTap: () async {
                  final shoppingProvider = context.read<ShoppingProvider>();
                  await shoppingProvider.getCartItems();
                  context.pushNamed(AppPages.CartScreen);
                },
                child: Icon(
                  Icons.shopping_cart,
                  color: context.colorScheme.secondary,
                  size: 20,
                ),
              ),

              // 🟢 Quantity Badge
              Consumer<ShoppingProvider>(
                builder: (context, shoppingProvider, child) {
                  int cartCount = shoppingProvider.cartTotalQty.toInt();

                  if (cartCount == 0) return SizedBox.shrink();

                  return Positioned(
                    right: -6,
                    top: -6,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: context.colorScheme.secondary,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Text(
                        '$cartCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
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
        child: Container(
          padding: AppTheme.boxPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: context.screenWidth,
                width: context.screenWidth,
                child: PageView.builder(
                  itemCount: currentProduct?.imgList.length,
                  onPageChanged: (index) {
                    currentImageIndex = index;
                    setState(() {});
                  },
                  itemBuilder: (context, index) {
                    return CachedNetworkImage(
                      height: context.screenWidth,
                      width: context.screenWidth,
                      fit: BoxFit.fill,
                      imageUrl: currentProduct!.imgList.isNotEmpty
                          ? currentProduct.imgList[currentImageIndex].imgUrl
                          : currentProduct.productDetails.first.imgUrl,
                      errorWidget: (context, url, error) =>
                      const Icon(Icons.error),
                    );
                  },
                ),
              ),
              AppTheme.verticalSpacing(mul: 2),
              SizedBox(
                height: 100,
                // color: Colors.green,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: currentProduct?.imgList.length,
                  itemBuilder: (context, index) {
                    return
                      GestureDetector(
                        onTap: () {
                          currentImageIndex = index;
                          setState(() {});
                        },
                        child: Container(
                          padding: AppTheme.boxPadding / 3,
                          margin: AppTheme.boxPadding / 3,
                          width: 80,
                          // height: 100,
                          decoration: BoxDecoration(
                            border: currentImageIndex == index
                                ? Border.all(color: context.colorScheme.primary)
                                : const Border.symmetric(
                                horizontal: BorderSide.none,
                                vertical: BorderSide.none),
                          ),
                          child: CachedNetworkImage(
                            imageUrl: currentProduct!.imgList[index].imgUrl,
                            progressIndicatorBuilder: (context, url, download) =>
                                CircularProgressIndicator(
                                  value: download.progress,
                                  strokeWidth: 2,
                                ),
                            errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                          ),
                        ),
                      );
                  },
                ),
              ),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start, // Align to top if text expands to 2 lines
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 3, // Name ko zyada space di hai taaki 2 lines mein ache se aaye
                    child: Text(
                      currentProduct!.productDetails.first.name ?? "",
                      style: context.textTheme.titleMedium?.copyWith(
                        height: 1.2, // Lines ke beech thoda gap
                      ),
                      maxLines: 2, // 2 lines tak allow karega
                      overflow: TextOverflow.ellipsis, // Agar 2 line se bhi bada ho toh "..." dikhayega
                      softWrap: true,
                    ),
                  ),
                  const SizedBox(width: 8), // Dono ke beech thoda gap
                  Expanded(
                    flex: 1,
                    child: Text(
                      "₹${currentProduct.productDetails.first.mrp}", // Rupee symbol ke sath
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2E5941), // Green theme match karne ke liye
                      ),
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              Text(
                'Available : ${currentProduct.productDetails.first.availableStock == "Y" ? "In stock" : "Out of stock"}',
                style:
                context.textTheme.labelSmall?.copyWith(color: Colors.green),
              ),
              AppTheme.verticalSpacing(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  RatingBarIndicator(
                    itemCount: 5,
                    unratedColor: Colors.grey,
                    itemSize: 25,
                    rating: currentProduct.productDetails.first.totalStar
                        .toDouble(),
                    itemBuilder: (context, index) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                  ),
                  AppTheme.horizontalSpacing(),
                  Text('(${currentProduct.productDetails.first.totalPerson})')
                ],
              ),
              AppTheme.verticalSpacing(mul: 3),
              Html(
                data: currentProduct.productDetails.first.shortDesc ?? "",
                // style: context.textTheme.labelMedium,
                // textAlign: TextAlign.justify,
              ),
              AppTheme.verticalSpacing(mul: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 2, // Adjust flex as needed
                    child: Row(
                      children: [
                        Text(
                          'Category : ',
                          style: context.textTheme.titleSmall,
                        ),
                        Expanded(
                          child: Text(
                            currentProduct.productDetails.first.cateName,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.titleSmall?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 1, // Adjust flex as needed
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Brand : ',
                          style: context.textTheme.titleSmall,
                        ),
                        SizedBox(
                            width: 8), // Small space between text and image
                        Expanded(
                          child: Image.network(
                            currentProduct.productDetails.first.brandIconUrl,
                            height: 70,
                            width: 70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Divider(
                color: Colors.grey.shade200,
                height: 2,
                thickness: 2,
                endIndent: 2,
                indent: 2,
              ),
              AppTheme.verticalSpacing(mul: 2),
              Text(
                'Product Information',
                style: context.textTheme.titleMedium,
              ),
              AppTheme.verticalSpacing(mul: 2),
              ExpansionTile(
                dense: true,
                maintainState: true,
                tilePadding: EdgeInsets.zero,
                title: Text(
                  'Product details',
                  style: context.textTheme.titleSmall,
                ),
                subtitle: Text(
                  'Indications, Benefits, Dosage',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                visualDensity: VisualDensity.standard,
                children: [
                  Html(
                    data: currentProduct.productDetails.first.longDesc,
                  ),
                ],
                // initiallyExpanded: true,
              ),
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                maintainState: true,
                dense: true,
                title: Text(
                  'Return & Exchange policy',
                  style: context.textTheme.titleSmall,
                ),
                subtitle: Text(
                  'Know more about return and exchange',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                visualDensity: VisualDensity.standard,
                children: [
                  Text(
                    currentProduct.productDetails.first.returnExchangePolicy,
                  ),
                  AppTheme.verticalSpacing(),
                ],
              ),
              ExpansionTile(
                maintainState: true,
                tilePadding: EdgeInsets.zero,
                dense: true,
                title: Text(
                  'Rating & Reviews',
                  style: context.textTheme.titleSmall,
                ),
                subtitle: Text(
                  'Track rating and review trends',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                visualDensity: VisualDensity.standard,
                children: [
                  Container(
                    padding: AppTheme.boxPadding,
                    color: Colors.white,
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "${currentProduct.productDetails.first.totalStar}.0",
                              style: context.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            AppTheme.verticalSpacing(),
                            Text(
                              "${currentProduct.productDetails.first.totalPerson} ratings",
                              style: context.textTheme.labelLarge?.copyWith(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        AppTheme.horizontalSpacing(),
                        Expanded(
                          child: Row(
                            children: [
                              Text("5"),
                              Icon(Icons.star),
                              LinearProgressIndicator(
                                color: Colors.green,
                                value: 6 / 6,
                                minHeight: 10,
                                backgroundColor: Colors.grey,
                                semanticsLabel: "1",
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppTheme.verticalSpacing(mul: 2),
                  (ratingReview?.ratingComment.isNotEmpty ?? false)
                      ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "${ratingReview?.ratingComment.length ?? 0} Review",
                        textAlign: TextAlign.start,
                        style: context.textTheme.titleMedium?.copyWith(),
                      ),
                      AppTheme.verticalSpacing(),
                      Container(
                        height: 200.0 *
                            (ratingReview?.ratingComment.length ?? 0),
                        child: ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount:
                            ratingReview?.ratingComment.length ?? 0,
                            itemBuilder: (context, index) {
                              var review =
                              ratingReview?.ratingComment[index];
                              return Container(
                                height: 150.0,
                                padding: AppTheme.boxPadding,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(
                                        AppTheme.radius)),
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              review?.custName ?? "",
                                              style: context
                                                  .textTheme.labelLarge
                                                  ?.copyWith(
                                                  fontWeight:
                                                  FontWeight
                                                      .bold),
                                            ),
                                            RatingBarIndicator(
                                              itemCount: 5,
                                              unratedColor: Colors.grey,
                                              itemSize: 18,
                                              rating: double.parse(
                                                  review?.productStar ??
                                                      "0"),
                                              itemBuilder:
                                                  (context, index) =>
                                              const Icon(
                                                Icons.star,
                                               color: Color(0xFF2E5941),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const Spacer(),
                                        Text(
                                          '1 Jan 2024',
                                          style: context
                                              .textTheme.labelMedium
                                              ?.copyWith(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                    AppTheme.verticalSpacing(),
                                    Text(review?.productComment ?? ""),
                                  ],
                                ),
                              );
                            }),
                      ),
                    ],
                  )
                      : SizedBox(),
                ],
                // initiallyExpanded: true,
              ),
              AppTheme.verticalSpacing(mul: 2),
              ProductCardScreen(
                title: 'You can also like this',
                productList: provider.homeDataModel?.newArrival ?? [],
              ),
              AppTheme.verticalSpacing(mul: 2),
              ProductCardScreen(
                title: 'Recently Viewed',
                productList: provider.homeDataModel?.newArrival ?? [],
              ),
              AppTheme.verticalSpacing(mul: 10),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      // floatingActionButton: (userType == "JOY" && provider.userType == "JOY")
      floatingActionButton: true
          ? Container(
        padding: AppTheme.boxPadding,
        color: context.colorScheme.surface,
        height: 70,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: !provider.cache.isUserLoggedIn()
                  ? () {
                context.pushNamed(AppPages.customerSelection);
              }
                  : () async {
                isWish = !isWish;
                setState(() {});
                await provider.addToWishList(
                  productId: currentProduct.productDetails.first.productid.toString(),
                  isAdded: isWish ? "1" : "0",
                );
              },
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(AppTheme.radius),
                ),
                child: Icon(
                  isWish ? Icons.favorite : Icons.favorite_border,
                  color: isWish ? Colors.red : Colors.grey.shade400,
                ),
              ),
            ),
            AppTheme.horizontalSpacing(),
            Expanded(
              child:CustomElevatedIconBtn(
                onPressed: !provider.cache.isUserLoggedIn()
                    ? () {
                  context.pushNamed(AppPages.customerSelection);
                }
                    : () async {
                  try {
                    // ✅ Add product to cart
                    await provider.addCartItems(
                      currentProduct: currentProduct.productDetails.first,
                    );

                    // ✅ Immediately refresh cart quantity
                    await provider.getCartItems();

                    // ✅ Show confirmation to user
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Item added to cart'),
                        duration: Duration(seconds: 2),
                      ),
                    );

                    // ✅ Optionally navigate to cart screen for Apple review
                    context.pushNamed(AppPages.CartScreen);

                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Failed to add item to cart'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
                text: 'Add to cart',
                iconColor: Colors.white,
                icon: Icons.shopping_bag_outlined,
              ),


            ),
          ],
        ),
      )
          : null, // Hide FAB if userType is not "JOY"





    );
  }
}