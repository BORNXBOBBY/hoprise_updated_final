import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../constants/api_urls.dart';
import '../constants/app_cache.dart';

import '../constants/constant_variables.dart';
import '../model/api_response.dart';
import '../model/order_list_model.dart';
import '../model/user_model.dart';
import '../services/app_services.dart';
import '../widgets/error_utils.dart';

class LoginProvider extends ChangeNotifier {
  String userOTP = '';
  String? userImagePath;

  bool loading = false;
  final _apiClient = APIService.ApiClient();
  final AppCache cache = AppCache();
  UserProfile? userModel;
  UserProfile? updateProfile;
  List<StateModel> stateList = List.empty(growable: true);
  List<DistrictModel> districtList = List.empty(growable: true);
  String currentState = "";
  String currentBankName = "";
  String currentDistrict = "";

  UserType _userType = UserType.customer;

  set userType(UserType value) {
    _userType = value;
    notifyListeners();
  }

  UserType get userType => _userType;

  Future<ApiResponse> sendOtp({
    required String mobile,
  }) async {
    loading = true;
    notifyListeners();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.sendOtp,
      params: {"mobile_no": mobile},
    );
    if (response.statusCode == 200) {
      userOTP = response.data;
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> getStateList() async {
    loading = true;
    notifyListeners();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getStateList,
    );
    if (response.statusCode == 200) {
      print(response.data);
      stateList = List.castFrom(response.data.map((e) {
        return StateModel.fromJson(e);
      }).toList());
      print(stateList);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  ApiResponse? _response;

  ApiResponse? get response => _response;

  Future<ApiResponse> getDistrictList({required int stateCode}) async {
    loading = true;
    districtList = [];
    notifyListeners();

    try {
      print("🔵 Fetching district list for stateCode: $stateCode");
      final response = await _apiClient.getRequestAPI(
        path: ApiUrls.getDistrictList,
        params: {"state_code": "$stateCode"},
      );

      print("🟢 API Response: ${response.data}");

      if (response.statusCode == 200 && response.data is List) {
        districtList = (response.data as List)
            .map<DistrictModel>((e) => DistrictModel.fromJson(e))
            .toList();
      } else {
        print("❌ Error: Invalid API Response");
        districtList = [];
      }
    } catch (e) {
      print("❌ Exception: $e");
      districtList = [];
    }

    loading = false;
    notifyListeners();

    return ApiResponse();
  }

  Future<ApiResponse> registerCustomer({
    required String mobile,
  }) async {
    loading = true;
    notifyListeners();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.registerCustomer,
      params: {"mobile_no": mobile},
    );
    if (response.statusCode == 200) {
      await cache.setLoggedIn();
      await cache.setUserId(response.data[0]['distno'].toString());
      await cache.setUserType(userType.name);
      await cache.setUserType(response.data[0]['user_type']);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> getUserProfile() async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getProfile,
      params: {"distno": userId},
    );
    if (response.statusCode == 200) {
      userModel = UserProfile.fromJson(response.data[0]);
      print(userModel);
    }
    loading = false;
    notifyListeners();
    return response;
  }
  Future<ApiResponse> getUserDeleteAccount({
    required String username,
  }) async {
    loading = true;
    notifyListeners();

    var userId = await cache.getUserId();
    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.deleteAccount,
      params: {
        "distno": userId,
        "username": username,
      },
      data: userModel,
    );

    if (response.statusCode == 200) {
      try {
        // Try parsing only if it's a map
        if (response.data is Map<String, dynamic>) {
          userModel = UserProfile.fromJson(response.data);
          print(userModel);
        } else {
          print("Delete success message: ${response.data}");
        }
      } catch (e) {
        print("Error parsing delete response: $e");
      }
    }

    loading = false;
    notifyListeners();
    return response;
  }

  uploadProfilePic({
    productId = 0,
  }) async {
    var userId = await cache.getUserId();
    final response = await _apiClient
        .postRequestAPI(path: ApiUrls.uploadProfilePic, params: {
      "customerId": userId,
      "username": userModel?.name,
    }, data: {
      "ImageData": userImagePath,
    });
    if (response.statusCode == 200) {
      print(response.data);
      getUserProfile();
    }
  }

  Future<ApiResponse> updateUserProfile() async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    print(userModel?.toJson());
    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.updateProfile,
      params: {
        "cust_id": userId,
      },
      data: userModel,
    );
    if (response.statusCode == 200) {
      // userModel = UserProfile.fromJson(response.data[0]);
      // print(userModel);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  ///DISTRIBUTOR
  List<LoginDetaileModel> getlogindetailmodel = List.empty(growable: true);

  ///DISTRIBUTOR
  Future<ApiResponse> distributorLogin({
    required String name,
    required String pass,
  }) async {
    loading = true;
    notifyListeners();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.disLogin,
      params: {
        "username": name,
        "password": pass,
      },
    );
    if (response.statusCode == 200) {
      await cache.setLoggedIn();
      await cache.setUserId(response.data['distno'].toString());
      await cache.setUserType(userType.name);
      getlogindetailmodel = [LoginDetaileModel.fromJson(response.data)];
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> distributorRegister({
    required String name,
    required String sponsorId,
    required String mentorId,
    required String placement,
  }) async {
    loading = true;
    notifyListeners();
    final response =
        await _apiClient.postRequestAPI(path: ApiUrls.disLogin, data: {
      "Name": name,
      "DOB": "",
      "Mobile": "",
      "Email": "",
      "StateCode": 5,
      "DistCode": 6,
      "City": "",
      "Pincode": "",
      "Address": "",
      "sponsorid": sponsorId,
      "mentorship_id": mentorId,
      "Placement": placement
    });
    if (response.statusCode == 200) {
      // await cache.setLoggedIn();
      // await cache.setUserId(response.data['distno'].toString());
      // // await cache.saveUserPass(pass);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> forgotPass({
    required String name,
  }) async {
    loading = true;
    notifyListeners();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.forgotPass,
      params: {
        "username": name,
      },
    );
    if (response.statusCode == 200) {}
    loading = false;
    notifyListeners();
    return response;
  }

  DistributorUserProfile? distributorUserProfile;
  UpdateBankDetailScreen? updateBankDetailScreen;
  BankDepositDetail? _bankDepositDetail;

  BankDepositDetail? get bankDepositDetail => _bankDepositDetail;
  List<NewTicketSupportModel> newTicketSupportModel =
      List.empty(growable: true);
  set bankDepositDetail(BankDepositDetail? value) {
    _bankDepositDetail = value;
    notifyListeners();
  }

  ///Distributor
  Future<ApiResponse> getDisUserProfile() async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response = await _apiClient.getRequestAPI(
      path: ApiUrls.getDisProfile,
      params: {"distno": userId},
    );
    if (response.statusCode == 200) {
      distributorUserProfile = DistributorUserProfile.fromJson(response.data);
      print(distributorUserProfile);
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> updateDisUserProfile({
    String name = '',
    String fatherName = '',
    String dob = '',
    String gender = '',
    int countrycode = 0,
    int statecode = 0,
    int distcode = 0,
    String city = '',
    String pincode = '',
    String mobile = '',
    String email = '',
    String address = '',
    String GrandFatherName = '',
  }) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response = await _apiClient
        .postRequestAPI(path: ApiUrls.updateDisProfile, params: {
      "distno": userId
    }, data: {
      "Name": name,
      "FatherName": fatherName,
      "DOB": dob,
      "Gender": gender,
      "CountryCode": countrycode,
      "StateCode": statecode,
      "DistCode": distcode,
      "City": city,
      "Pincode": pincode,
      "Mobile": mobile,
      "Email": email,
      "Address": address,
      "Grand_FatherName": GrandFatherName
    });
    if (response.statusCode == 200) {
      print("✅ Meeting request updated successfully!");
    } else {
      print("❌ Error: ${response.data}");
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> updateDisNomineeProfile({
    String nomineeName = '',
    String nomineeRelation = '',
    String nomineeDob = '',
    int nomineeCountryCode = 0,
    int nomineeStateCode = 0,
    String nomineeCity = '',
    String nomineeAddress = '',
  }) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    final response = await _apiClient
        .postRequestAPI(path: ApiUrls.updateNomineeProfile, params: {
      "distno": userId
    }, data: {
      "Name": nomineeName,
      "Relation": nomineeRelation,
      "DOB": nomineeDob,


      "CountryCode": '1',
      "StateCode": nomineeStateCode,
      "City": nomineeCity,
      "Address": nomineeAddress
    });
    if (response.statusCode == 200) {
      print("✅ Meeting request updated successfully!");
    } else {
      print("❌ Error: ${response.data}");
    }
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> updateDisBankDetailProfile({
    int? bankCode,
    String bankName = '',
    String branchName = '',
    String acctHolderName = '',
    String acctNo = '',
    String ifscCode = '',
    String panNo = '',
    String fssaiNo = '',
  }) async {
    loading = true;
    notifyListeners();

    var userId = await cache.getUserId();

    try {
      final response = await _apiClient.postRequestAPI(
        path: ApiUrls.updateBankProfile,
        params: {"distno": userId},
        data: {
          "bank_code": bankCode ?? 0,
          "bank_name": bankName.trim(),
          "branch_name": branchName.trim(),
          "acct_holder_name": acctHolderName.trim(),
          "acct_no": acctNo.trim(),
          "ifsc_code": ifscCode.trim(),
          "pan_no": panNo.trim(),
          "fssai_no": fssaiNo.trim(),
        },
      );

      if (response.statusCode == 200) {
        print("✅ Meeting request updated successfully!");
      } else {
        print("❌ Error: ${response.data}");
      }
      loading = false;
      notifyListeners();
      return response;
    } catch (e) {
      loading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<ApiResponse> updateBankDepositDetail({
    String paymentMode = '',
    String depositeBankCode = '',
    String depositeBranchName = '',
    String depositeBranchIfscCode = '',
    String depositeDate = '',
    int depositeAmount = 0,
    String paidToCompanyBankCode = '',
    String utrNo = '',
    String decription = '',
    String slipImgData = '',
  }) async {
    print("payment_mode: $paymentMode");
    print("deposite_bank_code: $depositeBankCode");
    print("deposite_branch_name: $depositeBranchName");
    print("deposite_branch_ifsc_code: $depositeBranchIfscCode");
    print("deposite_date: $depositeDate");
    print("deposite_amount: $depositeAmount");
    print("paid_to_company_bank_code: $paidToCompanyBankCode");
    print("utr_no: $utrNo");
    print("decription: $decription");
    print("slip_img_data: $slipImgData");

    loading = true;
    notifyListeners();

    var userId = await cache.getUserId();
    String formatDate(String? dateString) {
      if (dateString == null || dateString.isEmpty) return "";
      try {
        DateTime date = DateTime.parse(dateString);
        return DateFormat("dd/MM/yyyy").format(date);
      } catch (e) {
        print("⚠ Invalid date format: $dateString");
        return "";
      }
    }

    String formattedReqDate = formatDate(depositeDate);

    final response = await _apiClient
        .postRequestAPI(path: ApiUrls.updateBankDeposit, params: {
      "distno": userId,
    }, data: {
      "payment_mode": paymentMode,
      "deposite_date": formattedReqDate,
      "paid_to_company_bank_code": paidToCompanyBankCode,
      "utr_no": utrNo,
      "deposite_bank_code": depositeBankCode,
      "deposite_branch_name": depositeBranchName,
      "deposite_branch_ifsc_code": depositeBranchIfscCode,
      "deposite_amount": depositeAmount,
      "decription": decription,
      "slip_img_data": slipImgData,
    });

    if (response.statusCode == 200) {
      print("✅ Bank Deposit Data updated successfully!");
    } else {
      print("❌ Error: ${response.data}");
    }

    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> updateNewPassword(
      {String oldPassword = "", String newPassword = " "}) async {
    loading = true;
    notifyListeners();
    var userId = await cache.getUserId();
    print(userModel?.toJson());

    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.postChangeOldPassword,
      params: {
        "distno": '$userId',
        "old_password": oldPassword,
        "new_password": newPassword,
      },
      data: userModel,
    );
    loading = false;
    notifyListeners();
    return response;
  }

  Future<ApiResponse> UpdateNewTicketSupport({
    String distno = '',
    String grievanceType = '',
    String relatedTo = '',
    String subject = '',
    String message = '',
    String image = '',
  }) async {
    loading = true;
    notifyListeners();

    final response = await _apiClient.postRequestAPI(
      path: ApiUrls.postNewTicketSupport,
      data: {
        "distno": distno,
        "grievance_type": grievanceType,
        "related_to": relatedTo,
        "subject": subject,
        "message": message,
        "image": image,
      },
    );

    if (response.statusCode == 200) {
      getDisUserProfile();
    }

    loading = false;
    notifyListeners();
    return response;
  }

  UpdateMeetingViewRequestModel? updateMeetingViewRequestModel;

  UpdateMeetingViewRequestModel get meetingModel {
    if (updateMeetingViewRequestModel == null) {
      throw Exception("Meeting model is not initialized");
    }
    return updateMeetingViewRequestModel!;
  }

  Future<List<RegisterSuccessfulModel>> UpdateRegisterData({
    String name = '',
    String dob = '',
    String mobile = '',
    String email = '',
    int? stateCode,
    int? distCode,
    String city = '',
    String pincode = '',
    String address = '',
    String sponsorId = '',
    String mentorshipId = '',
    String placement = '',
    String ipAddress = '',
  }) async {
    loading = true;
    notifyListeners();

    String formatDate(String? dateString) {
      if (dateString == null || dateString.isEmpty) return "";
      try {
        DateTime date = DateTime.parse(dateString);
        return DateFormat("dd/MM/yyyy").format(date);
      } catch (e) {
        print("⚠ Invalid date format: $dateString");
        return "";
      }
    }

    String formattedobDate = formatDate(dob);
    try {
      final response = await _apiClient.postRequestAPI(
        path: ApiUrls.updatedRegisterUrl,
        data: {
          "Name": name.trim(),
          "DOB": formattedobDate.trim(),
          "Mobile": mobile.trim(),
          "Email": email.trim(),
          "StateCode": stateCode ?? 0,
          "DistCode": distCode ?? 0,
          "City": city.trim(),
          "Pincode": pincode.trim(),
          "Address": address.trim(),
          "sponsorid": sponsorId.trim(),
          "mentorship_id": mentorshipId.trim(),
          "Placement": placement.trim(),
          "ip_address": ipAddress.trim(),
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> responseData = response.data;
        List<RegisterSuccessfulModel> responsemodel = responseData
            .map((json) => RegisterSuccessfulModel.fromJson(json))
            .toList();

        print("✅ Register data updated successfully!");
        return responsemodel;
      } else {
        print("❌ Error: ${response.data}");
        return [];
      }
    } catch (e) {
      print("❌ Exception: $e");
      rethrow;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<ApiResponse> UpdatedLoginVerifyData({
    String tagemail = '',
    String username = '',
    String ip_address = '',
    String email = '',
  }) async {
    loading = true;
    notifyListeners();

    try {
      final response = await _apiClient.postRequestAPI(
        path: ApiUrls.updatedloginverify,
        data: {
          "tag_email": tagemail,
          "username": username,
          "ip_address": ip_address,
          "email": email,
        },
      );

      if (response.statusCode == 200) {
        print("✅Login Verify updated successfully!");
      } else {
        print("❌ Error: ${response.data}");
      }
      loading = false;
      notifyListeners();
      return response;
    } catch (e) {
      loading = false;
      notifyListeners();
      rethrow;
    }
  }
}
