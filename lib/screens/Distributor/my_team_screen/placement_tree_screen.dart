import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart'; // Assuming you use go_router

import '../../../constants/assets.dart'; // Adjust this path as needed
import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart'; // Adjust this path as needed
import '../../../routing/app_pages.dart'; // Adjust this path for AppPages

class PlacementTreeScreen extends StatefulWidget {
  const PlacementTreeScreen({super.key});

  @override
  State<PlacementTreeScreen> createState() => _PlacementTreeScreenState();
}

class _PlacementTreeScreenState extends State<PlacementTreeScreen> {
  final TextEditingController searchController = TextEditingController();
  bool arrowTapped = false; // Flag to prevent main tile tap immediately after arrow tap

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final distributorProvider = context.read<DistributorProvider>();
      // Initial load of the placement tree, ensuring a clean start
      await distributorProvider.fetchPlacementTreeData(
        isDetailView: false,
        clearStackOnNewRoot: true,
      );
    });
  }

  // Handles the search functionality
  void handleSearch() async {
    final userId = searchController.text.trim();
    if (userId.isNotEmpty) {
      final distributorProvider = context.read<DistributorProvider>();

      final foundDistno = await distributorProvider.searchPlacementDistno(userId);

      if (foundDistno != null) {
        // When searching, we want to clear the existing navigation history
        // and start a new tree view from the found user's ID.
        distributorProvider.fetchPlacementTreeData(
          userId: foundDistno,
          isDetailView: false,
          clearStackOnNewRoot: true, // <-- SET TO TRUE FOR SEARCH
        );
        searchController.clear();
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('User ID not found or search failed.')),
          );
        }
      }
    }
  }

  // Widget to display summary information of a placement tree node
  Widget _summaryCard(PlacementTreeModel data) {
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
                      child: Text("Total Left side IDs: ${data.lSideTotalID}",
                          style: const TextStyle(fontSize: 13)),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text("Total Right side IDs: ${data.rSideTotalID}",
                          style: const TextStyle(fontSize: 13)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text("Total Left side green IDs: ${data.lSideGreen}",
                          style: const TextStyle(fontSize: 13)),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text("Total Right side green IDs: ${data.rSideGreen}",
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

  // Widget to display an individual user tile within the placement tree
  Widget _userTile(PlacementTreeModel model, String side) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Colors.white,
          backgroundImage: model.imgUrl.isNotEmpty
              ? NetworkImage(model.imgUrl)
              : const AssetImage('assets/cat.png') as ImageProvider, // Default image
          radius: 25,
        ),
        title: Text(model.name),
        subtitle: Text('${model.username} - $side'),
        trailing: IconButton(
          icon: const Icon(Icons.arrow_forward_ios, size: 16),
          onPressed: () {
            // Set flag to prevent double tap if user quickly taps arrow then tile
            arrowTapped = true;
            // Fetch data for the detail view of this user
            context.read<DistributorProvider>().fetchPlacementTreeData(
              userId: model.distno.toString(),
              isDetailView: true,
              clearStackOnNewRoot: false, // Detail view doesn't affect tree history
            );
            searchController.clear();
            // Reset flag after a small delay
            Future.delayed(const Duration(milliseconds: 200), () {
              arrowTapped = false;
            });
          },
        ),
        onTap: () {
          // If arrow was just tapped, skip this tap to avoid conflicts
          if (arrowTapped) {
            print('Tap skipped because arrow was just tapped.');
            return;
          }
          print('Main tile tapped for ${model.name}. Navigating to tree view.');
          // Fetch data for a new tree view, with this user as the root
          context.read<DistributorProvider>().fetchPlacementTreeData(
            userId: model.distno.toString(),
            isDetailView: false,
            clearStackOnNewRoot: false, // Don't clear stack when drilling down
          );
          searchController.clear();
        },
      ),
    );
  }

  // Widget to build the detailed information view of a distributor
  Widget _buildDetailView(PlacementTreeModel data) {
    final Map<String, String> distributorInfo = {
      "Distributor ID": data.username,
      "Distributor Name": data.name,
      "Date of Joining": data.joinDate,
      "Active Date": data.activeDate,
      "Sponsor ID": data.sponsorId,
      "Placement ID": data.placementId,
      // "Introducer ID": data.sponsorId, // Assuming Introducer ID is same as Sponsor ID
      "Total Left ID": data.lSideTotalID,
      "Total Right ID": data.rSideTotalID,
      "Total Left Green ID": data.lSideGreen,
      "Total Right Green ID": data.rSideGreen,
      "Self PV": data.selfPv,
      "Total PV": data.totalPv,
      "Total Left PV": data.lsideTotalPV,
      "Total Right PV": data.rsideTotalPV,
      // "Total RBV": data.totalRbv,
      // "Cur. Month RBV": data.curRbv,
    };
    return Column(
      children: distributorInfo.entries
          .map((entry) => InfoTile(label: entry.key, value: entry.value))
          .toList(),
    );
  }

  // Helper widget for displaying an info tile in the detail view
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

    // Get the current placement tree data for display
    var data = provider.placementTreeModel.isNotEmpty
        ? provider.placementTreeModel.first
        : null;

    final isWide = MediaQuery.of(context).size.width > 600;

    return PopScope(
      // canPop: Determines if the system back button/gesture should pop the route.
      // If provider.canGoBack() is true, we want to handle internal navigation,
      // so we set canPop to false to prevent the route from being popped by Flutter.
      canPop: !provider.canGoBack(),
      // onPopInvoked: Called when a pop event happens.
      // didPop is true if the system actually popped the route (because canPop was true).
      // didPop is false if the system did NOT pop the route (because canPop was false).
      onPopInvoked: (didPop) {
        if (!didPop && provider.canGoBack()) {
          // If the system didn't pop the route (because we prevented it with canPop: false)
          // AND the provider indicates it can go back internally,
          // then we manually tell the provider to go back one step in its history.
          provider.goBack();
        }
        // If didPop is true, the route was already popped by the system,
        // so no need to call provider.goBack() here.
      },
      child: Scaffold(
        backgroundColor: provider.currentDetailDistno != null ? const Color(0xFFEFEFEF) : null,
        appBar: AppBar(
          title: provider.currentDetailDistno != null
              ? Text(
            data != null ? '${data.name} (${data.username})' : 'Detail View',
            style: const TextStyle(fontWeight: FontWeight.bold),
          )
              : const Text('Placement Tree'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          leading: provider.canGoBack()
              ? IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              // This is for your custom app bar back button.
              // It also tells the provider to navigate back.
              provider.goBack();
            },
          )
              : null,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: isWide ? 600 : double.infinity),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Loading State ---
                  if (provider.isLoading && data == null && provider.errorMessage == null)
                    const Center(child: CircularProgressIndicator())
                  // --- Error State ---
                  else if (provider.errorMessage != null)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          Assets.noData, // Ensure this path is correct
                          width: MediaQuery.of(context).size.width * 0.7,
                          height: MediaQuery.of(context).size.height * 0.4,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          provider.errorMessage!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16, color: Colors.red),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            // On retry, try to fetch the initial data again
                            provider.fetchPlacementTreeData(isDetailView: false, clearStackOnNewRoot: true);
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    )
                  // --- No Data Available State (after loading, without error) ---
                  else if (data == null)
                      Center(
                        child: Column(
                          children: [
                            Image.asset(
                              Assets.noData, // Ensure this path is correct
                              width: 200,
                              height: 200,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'No placement tree data available. Search or refresh.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16, color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    // --- Detail View Display ---
                    else if (provider.currentDetailDistno != null)
                        _buildDetailView(data)
                      // --- Tree View Display ---
                      else
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Search Bar
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: searchController,
                                    decoration: const InputDecoration(
                                      labelText: 'Search User ID',
                                      hintText: 'Enter User ID',
                                      border: OutlineInputBorder(),
                                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Search Button
                            SizedBox(width: double.infinity,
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
                            // Summary Card
                            _summaryCard(data),
                            const SizedBox(height: 20),
                            // Placement Tiles
                            if (data.lSidePlacement.isEmpty && data.rSidePlacement.isEmpty)
                              const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Text('No further placements found for this user.'),
                                ),
                              )
                            else ...[
                              if (data.lSidePlacement.isNotEmpty)
                                ...data.lSidePlacement
                                    .map((e) => _userTile(e, 'Left side'))
                                    .toList(),
                              if (data.rSidePlacement.isNotEmpty)
                                ...data.rSidePlacement
                                    .map((e) => _userTile(e, 'Right side'))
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
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                context.push(AppPages.CustomBottomNavBar); // Navigate to dashboard
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1D794B),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.arrow_back_ios, size: 16),
              label: const Text('Go to Dashboard'),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }
}