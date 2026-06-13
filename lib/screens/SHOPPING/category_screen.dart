import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:provider/provider.dart';

import 'home_screen.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({ required this.name ,super.key});

final String name;

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var product= provider.currentCatProducts;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
      ),
      body: Container(
        margin: AppTheme.boxPadding/2,
        child: Column(
          children: [
            // Image.network(
            //   widget.category.bannerImg,
            //   width: context.screenWidth,
            //   height: 200,
            //   fit: BoxFit.fill,
            // ),
            Expanded(
              flex: 8,
              child: GridView.builder(
                itemCount: product.length,
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    // childAspectRatio: 1,
                    mainAxisSpacing: 2,
                    maxCrossAxisExtent: context.screenWidth / 2,

                    mainAxisExtent: 280,
                    crossAxisSpacing: 2),
                itemBuilder: (context, index) =>  ProductCard(product: product[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
