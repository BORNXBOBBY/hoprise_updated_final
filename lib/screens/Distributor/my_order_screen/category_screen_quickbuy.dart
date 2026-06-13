import 'package:hoprise/model/category_model.dart';
import 'package:hoprise/providers/shopping_provider.dart';

import 'package:hoprise/screens/SHOPPING/home_screen.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../routing/app_pages.dart';

class CategoryScreenQuickBuy extends StatefulWidget {
  const CategoryScreenQuickBuy({ required this.name ,super.key});

  final String name;

  @override
  State<CategoryScreenQuickBuy> createState() => _CategoryScreenQuickBuyState();
}

class _CategoryScreenQuickBuyState extends State<CategoryScreenQuickBuy> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var product= provider.currentCatProducts;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          widget.name,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              GestureDetector(
                onTap: () {
                  context.push(AppPages.cartScreenQuickBuy);
                },
                child: Container(
                  padding: EdgeInsets.all(10),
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

              // ✅ Cart Notification Badge
              Consumer<ShoppingProvider>(
                builder: (context, shoppingProvider, child) {
                  int cartCount = shoppingProvider.cartTotalQty.toInt();
                  if (cartCount == 0) return SizedBox.shrink();

                  return Positioned(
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
                  );
                },
              ),
            ],
          ),
          SizedBox(width: 16), // Right Padding for better spacing
        ],
      ),

      body: Container(
        margin: AppTheme.boxPadding / 2,
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: product.length,
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  mainAxisSpacing: 2,
                  maxCrossAxisExtent: context.screenWidth / 2,
                  mainAxisExtent: 280, // Ensure correct height
                  crossAxisSpacing: 2,
                ),
                itemBuilder: (context, index) => ProductCardQuickBuy(product: product[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
