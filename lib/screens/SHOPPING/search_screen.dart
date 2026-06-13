import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:provider/provider.dart';

import '../../providers/shopping_provider.dart';
import '../../routing/app_pages.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  void initState() {
    super.initState();
    // ✅ Default products should be visible when the screen opens
    Future.microtask(() => context.read<ShoppingProvider>().resetSearch());
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var search = provider.searchResults; // ✅ Use filtered or default product list

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: TextField(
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
            if (val.isEmpty) {
              provider.resetSearch(); // ✅ If empty, show all products
            } else {
              provider.filterSearchResults(val); // ✅ Otherwise, filter results
            }
          },
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.pop();
            },
            color: const Color(0xFF868889),
            icon: const Icon(Icons.clear),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: search.length,
        itemBuilder: (context, index) => GestureDetector(
          onTap: () async {
            await provider.getProductDetail(
                prodId: search[index].productid.toString());
            context.pushNamed(AppPages.productDetailScreen,
                pathParameters: {"id": "${search[index].productid}"});
          },
          child: Container(
            alignment: Alignment.centerLeft,
            margin: AppTheme.boxPadding / 2,
            padding: AppTheme.boxPadding,
            height: 60,
            color: Colors.white,
            child: Text(search[index].name),
          ),
        ),
      ),
    );
  }
}
