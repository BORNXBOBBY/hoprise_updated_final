import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;

import '../../../constants/api_urls.dart';
import '../../../services/app_services.dart';

class PriceListScreen extends StatefulWidget {
  const PriceListScreen({super.key});

  @override
  State<PriceListScreen> createState() => _PriceListScreenState();
}

class _PriceListScreenState extends State<PriceListScreen> {
  String? filePath;
  bool isLoading = true;
  final _apiClient = APIService.ApiClient();
  @override
  void initState() {
    super.initState();
    _fetchAndOpenPDF();
  }

  /// Fetch the PDF URL from the API
  Future<void> _fetchAndOpenPDF() async {
    try {
      // Call the fetchPriceList method to get the URL from API
      String? pdfUrl = await fetchPriceList();

      if (pdfUrl != null) {
        await _downloadAndOpenPDF(pdfUrl);
      } else {
        setState(() {
          isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to load PDF URL")),
        );
      }
    } catch (e) {
      print("Error fetching PDF URL: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  /// Fetch the Price List URL from API
  Future<String?> fetchPriceList() async {
    try {
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getPriceList,
      );

      if (response.statusCode == 200) {
        print('Response Data: ${response.data}');

        if (response.data is Map && response.data.containsKey('url')) {
          return response.data["url"];
        } else {
          print('Error: Expected a Map with key "url" but received ${response.data.runtimeType}');
        }
      } else {
        print('Error: Failed to fetch data with status code ${response.statusCode}');
      }
    } catch (e) {
      print('Failed to fetch price url data: $e');
    }

    return null;
  }

  /// Download the PDF file from the URL and display it
  Future<void> _downloadAndOpenPDF(String pdfUrl) async {
    try {
      final response = await http.get(Uri.parse(pdfUrl));

      if (response.statusCode == 200) {
        final dir = await getApplicationDocumentsDirectory();
        final file = File("${dir.path}/price_list.pdf");

        await file.writeAsBytes(response.bodyBytes);

        setState(() {
          filePath = file.path;
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to download PDF")),
        );
      }
    } catch (e) {
      print("Error downloading PDF: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Price List')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : filePath != null
          ? PDFView(filePath: filePath!)
          : const Center(child: Text("Failed to load PDF")),
    );
  }
}
