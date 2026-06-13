import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_html/flutter_html.dart';
import '../constants/api_urls.dart';
import '../constants/app_cache.dart';
import '../constants/assets.dart';
import '../model/order_list_model.dart';
import '../routing/app_pages.dart';
import '../services/app_services.dart';
import 'notification_show_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  NotificationModel? notificationData;
  bool isLoading = true;
  final _apiClient = APIService.ApiClient();
  final AppCache cache = AppCache();

  @override
  void initState() {
    super.initState();
    fetchNotification();
  }

  Future<void> fetchNotification() async {
    final rawId = await cache.getUserId();
    late final String distno;

    try {
      distno = double.parse(rawId.toString()).toInt().toString();
    } catch (e) {
      debugPrint("❌ Invalid userId: $rawId");
      setState(() => isLoading = false);
      return;
    }

    final uri = Uri.parse('${ApiUrls.getNotification}?distno=$distno');
    // const username = "test_api";
    // const password = "test#\$&api";
    const username = 'hoperise_apibhl';
    const password = 'hoperise\$forapibhl';
    final basicAuth = 'Basic ' + base64Encode(utf8.encode('$username:$password'));

    try {
      final response = await http.get(
        uri,
        headers: {
          'Authorization': basicAuth,
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );

      print("👉 REQUESTED URL: $uri");
      print("STATUS CODE: ${response.statusCode}");
      print("RESPONSE BODY: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        setState(() {
          notificationData = NotificationModel.fromJson(jsonData);
          isLoading = false;
        });
      } else {
        throw Exception("Failed to load data: ${response.statusCode}");
      }
    } catch (e) {
      setState(() => isLoading = false);
      debugPrint("❌ Error fetching notifications: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : notificationData == null || notificationData!.msgList.isEmpty
          ? Center(
        child: Image.asset(
          Assets.noData,
          width: 200,
          height: 200,
        ),
      )
          : ListView.builder(
        itemCount: notificationData!.msgList.length,
        itemBuilder: (context, index) {
          final msg = notificationData!.msgList[index];
          return InkWell(
            onTap: () {
              context.pushNamed(
                AppPages.NotificationShowScreen,
                pathParameters: {
                  'msgId': msg.msgId.toString(),
                },
              );
            },


            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🟢 Circular image with padding
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: ClipOval(
                        child: msg.titleImgUrl.isNotEmpty
                            ? Image.network(
                          msg.titleImgUrl,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image, size: 56),
                        )
                            : const Icon(Icons.notifications, size: 56),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // 🔵 Title and date
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            msg.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            msg.displayDate,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                          ),
                        ],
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


