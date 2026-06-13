import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../constants/assets.dart';
import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../routing/app_pages.dart';

class DirectTreeScreen extends StatefulWidget {
  const DirectTreeScreen({super.key});

  @override
  State<DirectTreeScreen> createState() => _DirectTreeScreenState();
}

class _DirectTreeScreenState extends State<DirectTreeScreen> {
  final TextEditingController searchController = TextEditingController();
  bool arrowTapped = false;
  void handleSearch() async {
    final userId = searchController.text.trim();
    if (userId.isNotEmpty) {
      final distributorProvider = context.read<DistributorProvider>();

      final foundDistno = await distributorProvider.searchDirectDistno(userId);

      if (foundDistno != null) {
        distributorProvider.fetchDirectTreeData(
          userId: foundDistno,
          isDetailView: false,
          clearStackOnNewRoot: true,
        );
        searchController.clear();
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('User ID not found or search failed.')),
          );
        }
      }
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final distributorProvider = context.read<DistributorProvider>();
      // ✅ Initial load should also clear the stack and set the initial user as root
      await distributorProvider.fetchDirectTreeData(
        isDetailView: false,
        clearStackOnNewRoot: true, // <-- SET TO TRUE FOR INITIAL LOAD
      );
    });
  }

  Widget _userTile(DirectTreeDetails model) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Colors.white,
          backgroundImage: model.imgUrl.isNotEmpty
              ? NetworkImage(model.imgUrl)
              : const AssetImage('assets/cat.png') as ImageProvider,
          radius: 25,
        ),
        title: Text(model.name),
        // subtitle: Text('${model.username}'),
        trailing: IconButton(
          icon: const Icon(Icons.arrow_forward_ios, size: 16),
          onPressed: () {
            arrowTapped = true;
            context.read<DistributorProvider>().fetchDirectTreeData(
              userId: model.distno.toString(),
              isDetailView: true,
              clearStackOnNewRoot:
              false, // <-- Detail view never clears stack
            );
            searchController.clear();
            Future.delayed(const Duration(milliseconds: 200), () {
              arrowTapped = false;
            });
          },
        ),
        onTap: () {
          if (arrowTapped) {
            print('Tap skipped because arrow was just tapped.');
            return;
          }
          context.read<DistributorProvider>().fetchDirectTreeData(
            userId: model.distno.toString(),
            isDetailView: false,
            clearStackOnNewRoot: false, // <-- SET TO FALSE FOR DRILL-DOWN
          );
          searchController.clear();
        },
      ),
    );
  }

  Widget _summaryCard(DirectTreeModel data) {
    return Container(
      padding: const EdgeInsets.all(0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Text(
              "${data.name} (${data.username})",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text("Total Self PV: ${data.totalSelfBv}",
                          style: const TextStyle(fontSize: 13)),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text("Total Downline PV: ${data.totalDownBv}",
                          style: const TextStyle(fontSize: 13)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text("Current Self PV: ${data.curSelfBv}",
                          style: const TextStyle(fontSize: 13)),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text("Current Downline PV: ${data.curDownBv}",
                          style: const TextStyle(fontSize: 13)),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDetailView(DirectTreeModel data) {
    final Map<String, String> distributorInfo = {
      "Distributor ID": data.username,
      "Distributor Name": data.name,
      "Date of Joining": data.joinDate,
      "Active Date": data.activeDate,
      "Sponsor ID": data.sponsorId,
      "Progressive (%)": data.rank,
      // "Total Self RBV": data.totalSelfBv,
      "Current Self PV": data.curSelfBv,
      // "Current Down RBV": data.curDownBv,
      // "Total Down RBV": data.totalDownBv,
    };

    return Column(
      children: distributorInfo.entries
          .map((entry) => InfoTile(label: entry.key, value: entry.value))
          .toList(),
    );
  }

  Widget InfoTile({required String label, required String value}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<DistributorProvider>(context);

    var data = provider.directTreeModel.isNotEmpty
        ? provider.directTreeModel.first
        : null;

    final isWide = MediaQuery.of(context).size.width > 600;
    return PopScope(
      canPop: !provider.canGoBackDirect(),
      onPopInvoked: (didPop) {
        if (!didPop && provider.canGoBackDirect()) {
          provider.goBackDirect();
        }
      },
      child: Scaffold(
        backgroundColor: provider.currentDetailDistno != null
            ? const Color(0xFFEFEFEF)
            : null,
        appBar: AppBar(
          title: provider.currentDetailDistno != null
              ? Text(
            data != null
                ? '${data.name} (${data.username})'
                : 'Detail View',
            style: const TextStyle(fontWeight: FontWeight.bold),
          )
              : const Text('Direct Tree'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          leading: provider.canGoBackDirect()
              ? IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              provider.goBackDirect();
            },
          )
              : null,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints:
              BoxConstraints(maxWidth: isWide ? 600 : double.infinity),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (provider.isLoading &&
                      data == null &&
                      provider.errorMessage == null)
                    const Center(child: CircularProgressIndicator())
                  else if (provider.errorMessage != null)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          Assets.noData,
                          width: MediaQuery.of(context).size.width * 0.7,
                          height: MediaQuery.of(context).size.height * 0.4,
                          fit: BoxFit.contain,
                        ),
                      ],
                    )
                  else if (data == null)
                      Center(
                        child: Column(
                          children: [
                            Image.asset(
                              Assets.noData,
                              width: 200,
                              height: 200,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'No Direct tree data available. Search or refresh.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16, color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    else if (provider.currentDetailDistno != null)
                        _buildDetailView(data)
                      else
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: searchController,
                                    decoration: const InputDecoration(
                                      labelText: 'Search User ID',
                                      hintText: 'Enter User ID',
                                      border: OutlineInputBorder(),
                                      contentPadding:
                                      EdgeInsets.symmetric(horizontal: 12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: provider.isLoading ? null : handleSearch,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                ),
                                child: provider.isLoading
                                    ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                    : const Text(
                                  'Search',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            _summaryCard(data),
                            const SizedBox(height: 20),
                            if (data.directTreeDetails.isEmpty)
                              const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Text(
                                      'No direct downlines found for this user.'),
                                ),
                              )
                            else ...[
                              ...data.directTreeDetails
                                  .map((e) => _userTile(e,))
                                  .toList(),
                            ],
                          ],
                        ),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: 16.0), // Add horizontal padding
          child: SizedBox(
            width: double.infinity, // Make it take full width
            child: ElevatedButton.icon(
              onPressed: () {
                // Navigate to the dashboard page
                context.push(AppPages.CustomBottomNavBar);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1D794B),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.arrow_back_ios,
                  size: 16), // Right side arrow icon
              label: const Text('Go to Dashboard'),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }
}