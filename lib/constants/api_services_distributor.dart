import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../../constants/api_config_distributor.dart';
import '../model/api_response.dart';
import '../widgets/error_utils.dart';
import 'api_urls.dart';
import 'app_cache.dart';

class DistributorApiService {
  Future<Map<String, dynamic>> fetchDetails(int distNo, String endpoint) async {
    final String basicAuth = ApiConfig.getBasicAuth();
    final response = await http.get(
      Uri.parse('$endpoint?distno=$distNo'),
      headers: <String, String>{'Authorization': basicAuth},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      ErrorUtils.showSuccessSnackBar('Failed to load details');
      return {};
    }
  }

  Future<List<Map<String, dynamic>>> fetchWalletAccountSummary() async {
    final String basicAuth = ApiConfig.getBasicAuth();
    final AppCache cache = AppCache();

    var userId = await cache.getUserId();

    final response = await http.get(
      Uri.parse('${ApiUrls.getWalletDetails}?distno=$userId'),
      headers: <String, String>{'Authorization': basicAuth},
    );

    if (response.statusCode == 200) {
      return List<Map<String, dynamic>>.from(json.decode(response.body));
    } else {
      ErrorUtils.showSuccessSnackBar('Failed to load account summary');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> fetchPayoutAccountSummary() async {
    final String basicAuth = ApiConfig.getBasicAuth();
    final AppCache cache = AppCache();

    var userId = await cache.getUserId();

    final response = await http.get(
      Uri.parse('${ApiUrls.getPayoutDetails}?distno=$userId'),
      headers: <String, String>{'Authorization': basicAuth},
    );

    if (response.statusCode == 200) {
      return List<Map<String, dynamic>>.from(json.decode(response.body));
    } else {
      ErrorUtils.showSuccessSnackBar('Failed to load payout summary');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> fetchOrderHistory() async {
    final String basicAuth = ApiConfig.getBasicAuth();
    final AppCache cache = AppCache();

    var userId = await cache.getUserId();

    final response = await http.get(
      Uri.parse('${ApiUrls.getOrderHistory}?distno=$userId'),
      headers: <String, String>{'Authorization': basicAuth},
    );

    if (response.statusCode == 200) {
      final decodedBody = json.decode(response.body);

      if (decodedBody is List) {
        return decodedBody
            .map((item) => Map<String, dynamic>.from(item as Map))
            .toList();
      } else if (decodedBody is Map) {
        return [Map<String, dynamic>.from(decodedBody)];
      } else {
        throw Exception('Unexpected response format');
      }
    } else {
      // ErrorUtils.showSuccessSnackBar('Failed to load order history details');
      return [];
    }
  }

  /// Fetch distributor details
  Future<Map<String, dynamic>> fetchDistributorDetails(int distNo) async {
    return await fetchDetails(distNo, ApiUrls.getMyDetails);
  }

  ApiResponse noConnectionResponse = ApiResponse(
    message: "Not Connected To Internet",
    statusCode: 500,
  );
  bool isConnected = true;
  showSnackBar({String msg = ''}) {}

  /// Fetch carrier details
  Future<Map<String, dynamic>> fetchCarrierDetails(int distNo) async {
    return await fetchDetails(distNo, ApiUrls.getMyDetails);
  }

  Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiUrls.baseUrl,
      validateStatus: (status) => true,
      followRedirects: true,
      maxRedirects: 3,
      connectTimeout: const Duration(milliseconds: 30000),
      receiveTimeout: const Duration(milliseconds: 50000),
    ),
  );
  Future<ApiResponse> postRequestAPI({
    required String path,
    required dynamic data,
    bool isShowMessage = false,
  }) async {
    final ApiResponse apiResponse = noConnectionResponse;

    if (!isConnected) {
      showSnackBar(msg: 'Not Connected to internet');
      return noConnectionResponse;
    }

    try {
      final response = await dio.post(path, data: data);

      final res = checkingResponse(response, isShowMessage: isShowMessage);
      showLog(
        "POST REQUEST $path \n\n HEADER $header \n\nSUCCESS RESPONSE ${response.data.toString()}",
      );

      return res;
    } on DioException catch (e) {
      showLog(
        "POST REQUEST $path \n\n HEADER $header \n\nERROR RESPONSE ${e.toString()} ",
      );
      return apiResponse;
    }
  }

  Map<String, String> header = {"Content-type": "application/json"};

  ApiResponse checkingResponse(
    Response response, {
    bool isShowMessage = false,
  }) {
    ApiResponse apiResponse = noConnectionResponse;
    try {
      apiResponse = ApiResponse.fromJson((response.data));
      if (isShowMessage) {
        if (response.statusCode == 200) {
          showLog(
            "HEADER $header \n\nSuccess RESPONSE ${apiResponse.message ?? ""} ",
          );
          showSnackBar(msg: apiResponse.message!);
        } else {
          showLog(
            " \n\n HEADER $header \n\nERROR RESPONSE ${apiResponse.message ?? ""} ",
          );
          showSnackBar(msg: apiResponse.message!);
        }
      }
      return apiResponse;
    } catch (e) {
      return apiResponse;
    }
  }

  void showLog(String message) {
    if (kDebugMode) {
      print(message);
      print(
        "RESPONSE MESSAGE_____!!!!!!!!!__<<<<<<<<<____<<<<<<<<<<<<<<<<<<<<<",
      );
    }
  }
}
