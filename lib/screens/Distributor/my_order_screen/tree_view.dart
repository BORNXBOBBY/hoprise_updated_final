import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart'; // Ensure this path is correct

class PlacementTreeScreen extends StatefulWidget {
  const PlacementTreeScreen({super.key});

  @override
  State<PlacementTreeScreen> createState() => _PlacementTreeScreenState();
}

class _PlacementTreeScreenState extends State<PlacementTreeScreen> {
  final TextEditingController searchController = TextEditingController();

  void handleSearch() {
    final userId = searchController.text.trim();
    if (userId.isNotEmpty) {
      // For search, we consider it a new root for the tree view, not a 'detail view'
      context
          .read<DistributorProvider>()
          .fetchPlacementTreeData(userId: userId, isDetailView: false);
      searchController.clear(); // Clear search after initiating search
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final distributorProvider = context.read<DistributorProvider>();
      await distributorProvider
          .fetchPlacementTreeData(); // Initial fetch for the main user
    });
  }

  // Widget to display individual user tiles in the tree
  Widget _userTile(PlacementTreeModel model, String side) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: CircleAvatar(
          backgroundImage: model.imgUrl.isNotEmpty
              ? NetworkImage(model.imgUrl)
              : const AssetImage('assets/cat.png') as ImageProvider,
          radius: 25,
        ),
        title: Text(model.name),
        subtitle: Text('${model.username} - $side'),
        // === IMPORTANT CHANGE: onTap on IconButton instead of ListTile ===
        trailing: IconButton(
          icon: const Icon(Icons.arrow_forward_ios, size: 16),
          onPressed: () {
            // This onTap will ONLY trigger when the arrow icon is pressed
            context.read<DistributorProvider>().fetchPlacementTreeData(
                  userId: model.distno.toString(),
                  isDetailView: true, // Mark this fetch as for detail view
                );
            searchController.clear(); // Clear search on tile tap
          },
        ),
        // Keep ListTile's onTap empty or remove it if no action is desired for the rest of the tile
        onTap: () {
          // This will execute if any part of the tile *other than* the IconButton is tapped.
          // You can leave it empty or add a different action here if needed.
          print(
              'Tapped on the main body of the tile for ${model.name}. Detail view is triggered by arrow.');
        },
      ),
    );
  }

  // Widget to display the summary card at the top (used in tree view)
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
          // Heading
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

          // Summary content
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
                      child: Text(
                          "Total Left side green IDs: ${data.lSideGreen}",
                          style: const TextStyle(fontSize: 13)),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                          "Total Right side green IDs: ${data.rSideGreen}",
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

  // New widget for the detailed view content (similar to your image)
  Widget _buildDetailView(PlacementTreeModel data) {
    // Map PlacementTreeModel properties to the desired display labels
    final Map<String, String> distributorInfo = {
      "Distributor ID": data.distno.toString(),
      "Distributor Name": data.name,
      "Date of Joining": data.joinDate,
      "Active Date": data.activeDate,
      "Sponsor ID": data.sponsorId,
      "Placement ID": data.placementId,
      // "Introducer ID": data.sponsorId, // Assuming Introducer ID is sponsor ID
      "Total Left ID": data.lSideTotalID,
      "Total Right ID": data.rSideTotalID,
      "Total Left Green ID": data.lSideGreen,
      "Total Right Green ID": data.rSideGreen,
      "Self PV": data.selfPv, // Assuming Self FBV corresponds to selfPv
      "Total PV": data.totalPv, // Assuming Total FBV corresponds to totalPv
      "Total Left PV": data.lsideTotalPV, // Assuming this maps
      "Total Right PV": data.rsideTotalPV, // Assuming this maps
      "Total PV":
          "N/A", // Not directly available in current model, use default or map if available
      "Cur. Month PV":
          "N/A", // Not directly available in current model, use default or map if available
    };

    return Column(
      children: distributorInfo.entries
          .map((entry) => InfoTile(label: entry.key, value: entry.value))
          .toList(),
    );
  }

  // Re-usable InfoTile widget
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
    // Use Provider.of to listen for changes in DistributorProvider
    var provider = Provider.of<DistributorProvider>(context);

    // Get the first item from the list, which represents the current 'root' of the tree being displayed
    // or the single item for the detail view.
    var data = provider.placementTreeModel.isNotEmpty
        ? provider.placementTreeModel.first
        : null;

    final isWide = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      backgroundColor: provider.currentDetailDistno != null
          ? const Color(0xFFEFEFEF)
          : null, // Background for detail view
      appBar: AppBar(
        title: provider.currentDetailDistno != null // If in detail view
            ? Text(
                data != null
                    ? '${data.name} (${data.distno.toInt()})'
                    : 'Detail View',
                style: const TextStyle(fontWeight: FontWeight.bold),
              )
            : const Text('Placement Tree'), // Normal tree view title
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: provider.currentDetailDistno !=
                null // Show back button if in detail view
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  // Go back to the main tree view
                  // provider.goBackToTree();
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
                // Display Loading, Error, or Data based on current state
                if (provider.isLoading &&
                    data == null &&
                    provider.errorMessage == null)
                  const Center(child: CircularProgressIndicator())
                else if (provider.errorMessage != null)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'Error: ${provider.errorMessage}',
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else if (data == null)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                          'No placement tree data available. Search or refresh.'),
                    ),
                  )
                else if (provider.currentDetailDistno !=
                    null) // Show Detail View
                  _buildDetailView(data)
                else // Show Tree View (Search, Summary, Left/Right Placements)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🔍 Search Section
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
                              : const Text('Search'),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 🟦 Summary
                      _summaryCard(data),
                      const SizedBox(height: 20),

                      // 👥 Left & Right Placements (Conditional display)
                      if (data.lSidePlacement.isEmpty &&
                          data.rSidePlacement.isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Text(
                                'No further placements found for this user.'),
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
    );
  }
}
