



import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../providers/loginProvider.dart';
import '../../../providers/shopping_provider.dart';
import '../../../routing/app_pages.dart';
import '../../../theme/app_theme.dart';

class SearchSectionsGroupOrder extends StatefulWidget {
  @override
  State<SearchSectionsGroupOrder> createState() => _SearchSectionsGroupOrderState();
}

class _SearchSectionsGroupOrderState extends State<SearchSectionsGroupOrder> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var loginProvider = Provider.of<LoginProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),

      // ✅ Main AppBar (PLACE YOUR ORDER)
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "SELECT PRODUCT",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          AppTheme.horizontalSpacing(),

          // ✅ Cart Icon with Notification Badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              GestureDetector(
                onTap: () {
                  context.pushNamed(AppPages.cartScreenGroupOrder);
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

              // ✅ Notification Badge for Cart Items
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
          AppTheme.horizontalSpacing(),
        ],
      ),

      // ✅ Body Section
      body:  SingleChildScrollView(
        child: Column(
          children: [
            AppTheme.verticalSpacing(),

            // ✅ Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: () {
                  context.pushNamed(AppPages.searchScreenQuickBuy).then((_) {
                    setState(() {});
                  });
                },
                child: Container(
                  height: 40,
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 8),
                      Text(
                        "Search Product",
                        style: TextStyle(color: Colors.grey[600], fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            AppTheme.verticalSpacing(),

            // ✅ Categories Grid
            CategorySectionsGroupOrder(),
          ],
        ),
      ),
    );
  }
}

class CategorySectionsGroupOrder extends StatelessWidget {
  const CategorySectionsGroupOrder({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var category = provider.homeDataModel?.productCateList ?? [];

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(), // ✅ Nested Scroll को रोकने के लिए
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // ✅ दो कॉलम में Categories Show होंगी
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9, // ✅ Card को लंबा करने के लिए Aspect Ratio कम किया
        ),
        itemCount: category.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () async {
              await provider.getCategoryProductList(catId: category[index].cateId);
              context.pushNamed(
                AppPages.CategoryScreenGroupOrder,
                pathParameters: {"name": category[index].cateName},
              );
            },
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 45, // ✅ Bigger Image Size
                      backgroundColor: const Color(0xFFF4F5F9),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: CachedNetworkImage(
                          imageUrl: category[index].iconImg,
                          fit: BoxFit.cover,
                          width: 80, // ✅ Bigger Image Width
                          height: 80, // ✅ Bigger Image Height
                          errorWidget: (context, url, error) => const Icon(
                            Icons.error,
                            color: Colors.black12,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 12), // ✅ More Space
                    Text(
                      category[index].cateName,
                      textAlign: TextAlign.center,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 14, // ✅ Bigger Text
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}