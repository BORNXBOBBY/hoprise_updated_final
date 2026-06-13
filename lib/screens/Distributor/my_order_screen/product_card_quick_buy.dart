import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../model/home_data_model.dart';
import '../../../providers/shopping_provider.dart';
import '../../../routing/app_pages.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/error_utils.dart';

class ProductCardQuickBuy extends StatefulWidget {
  const ProductCardQuickBuy({required this.product, super.key});

  final ProductListModel product;

  @override
  State<ProductCardQuickBuy> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCardQuickBuy> {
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
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        var provider = context.read<ShoppingProvider>();
        userType = await provider.cache.getUserType();
        setState(() {});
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
        context.pushNamed(AppPages.productDetailScreenQuickBuy,
            pathParameters: {"id": "${widget.product.productid}"});
      },
    child: Container(
      padding: AppTheme.boxPadding,
      width: context.screenWidth / 2.2,
      margin: AppTheme.boxPadding / 2,
      height: context.screenHeight / 3, // Increased height
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.radius),
        color: Colors.white,
      ),
      child: SingleChildScrollView( // FIX: Added ScrollView to prevent overflow
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  alignment: Alignment.center,
                  height: 160, // Increased for better image display
                  child: CachedNetworkImage(
                    imageUrl: widget.product.imgUrl,
                    fit: BoxFit.fill,
                    alignment: Alignment.center,
                    height: 160,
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
            AppTheme.verticalSpacing(),
            Text(widget.product.name,
                maxLines: 1,
                overflow: TextOverflow.clip,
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
                      color:Color(0xFF2E5941)),
                ),
                SizedBox(width: 5),
                provider.cache.isUserLoggedIn()
                    ? Text(
                  'Rs. ${widget.product.mrp}',
                  style: context.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.0,
                      decoration: TextDecoration.lineThrough,
                      color: Colors.grey),
                )
                    : SizedBox(),
              ],
            ),
            Row(
              children: [
                Text(
                  'RBV. ${widget.product.pv } ',
                  style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      color:Color(0xFF2E5941)),
                ),
                SizedBox(width: 5),
                provider.cache.isUserLoggedIn()
                    ? Text(
                  'PV. ${widget.product.bv}',
                  style: context.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.0,
                      color:Color(0xFF2E5941)),
                )
                    : SizedBox(),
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
                  context.pushNamed(AppPages.cartScreenQuickBuy);
                } else {
                  await provider.addCartItemsQuickBuy(
                      currentProduct: widget.product);
                  await provider.getCartItems();
                  setState(() {
                    isCart = true;
                  });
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
                  Text(isCart ? " Go to cart" : ' Add to cart'),
                ],
              ),
            ),
          ],
        ),
      ),
    ),

    );
  }
}
