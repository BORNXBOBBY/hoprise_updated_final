import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../constants/api_urls.dart';
import '../constants/assets.dart';

class NotificationShowScreen extends StatefulWidget {
  final String msgId;

  const NotificationShowScreen({super.key, required this.msgId});

  @override
  State<NotificationShowScreen> createState() => _NotificationShowScreenState();
}

class _NotificationShowScreenState extends State<NotificationShowScreen> {
  bool isLoading = true;
  Map<String, dynamic>? messageData;

  @override
  void initState() {
    super.initState();
    fetchMessageDetail();
  }

  Future<void> fetchMessageDetail() async {
   const  username = 'hoperise_apibhl';
   const password = 'hoperise\$forapibhl';
    // const username = "test_api";
    // const password = "test#\$&api";
    final basicAuth = 'Basic ' + base64Encode(utf8.encode('$username:$password'));

    final url = Uri.parse('${ApiUrls.getNotificationShow}?msg_id=${widget.msgId}');
    print("👉 FETCHING NOTIFICATION DETAIL FROM: $url");

    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': basicAuth,
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );

      print("STATUS CODE: ${response.statusCode}");
      print("RESPONSE BODY: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        if (decoded is List && decoded.isNotEmpty) {
          setState(() {
            messageData = decoded[0]; // ✅ Safely use first item from the list
            isLoading = false;
          });
        } else {
          throw Exception("Empty or unexpected response format");
        }
      } else {
        throw Exception("Failed to load message");
      }
    } catch (e) {
      debugPrint("❌ Error fetching message: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notification Details")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : messageData == null
          ? Center(
        child: Image.asset(
          Assets.noData,
          width: 200,
          height: 200,
        ),
      )
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                messageData!["title"] ?? "",
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                "Date: ${messageData!["display_date"] ?? ""}",
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 10),
              if (messageData!["title_img_url"] != null &&
                  messageData!["title_img_url"]
                      .toString()
                      .isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    messageData!["title_img_url"],
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              const SizedBox(height: 20),
              Html(data: messageData!["long_desc"] ?? ""),
            ],
          ),
        ),
      ),
    );
  }
}
