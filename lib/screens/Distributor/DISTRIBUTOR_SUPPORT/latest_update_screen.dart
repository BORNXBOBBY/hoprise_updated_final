import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';

class LatestUpdateScreen extends StatefulWidget {
  const LatestUpdateScreen({super.key});

  @override
  State<LatestUpdateScreen> createState() => _LatestUpdateScreenState();
}

class _LatestUpdateScreenState extends State<LatestUpdateScreen> {
  @override
  void initState() {
    super.initState();

    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);
    distributorProvider.fetchInfoDetails();
  }

  @override
  Widget build(BuildContext context) {
    var distributorProvider = Provider.of<DistributorProvider>(context);
    var latestUpdate = distributorProvider.infoDetails;

    return Scaffold(
      appBar: AppBar(
        title: const Text('LATEST UPDATES'),
      ),
      body: Container(
        padding: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (latestUpdate.isNotEmpty)
                ...latestUpdate.map((update) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title from infoDetails
                        Text(
                          update.title,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(color:Color(0xFF2E5941)),
                        ),
                        AppTheme.verticalSpacing(mul: 2),
                        // Description from infoDetails
                        Text(
                          update.desc,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        AppTheme.verticalSpacing(mul: 3),
                      ],
                    ),
                  );
                }).toList()
              else
                const Center(child: CircularProgressIndicator()),
            ],
          ),
        ),
      ),
    );
  }
}
