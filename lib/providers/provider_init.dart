import 'package:hoprise/providers/shopping_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'distributor_provider.dart';
import 'loginProvider.dart';

class MultiProviderInitialise extends StatelessWidget {
  const MultiProviderInitialise({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ListenableProvider(
            create: (context) => LoginProvider(),
          ),
          ListenableProvider( // ✅ Yes, it's here
            create: (context) => ShoppingProvider(),
          ),
          ListenableProvider(
            create: (context) => DistributorProvider(),
          ),
        ],
        child: child,
      );
  }
}
