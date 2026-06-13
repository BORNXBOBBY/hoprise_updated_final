// import 'dart:convert';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../../constants/api_config_distributor.dart';
// import '../../../constants/app_cache.dart';
// import '../../../providers/distributor_provider.dart';
// import '../../../providers/loginProvider.dart';
// import '../../../services/app_services.dart';
// import '../../../theme/app_theme.dart';
// import '../../../widgets/button.dart';
// import '../../../widgets/error_utils.dart';
// import '../../../widgets/file_picker.dart';
// import 'package:http/http.dart' as http;
//
// class PancardScreen extends StatefulWidget {
//   final VoidCallback onNext;
//
//   const PancardScreen({required this.onNext, super.key});
//
//   @override
//   State<PancardScreen> createState() => _PancardScreenState();
// }
//
// class _PancardScreenState extends State<PancardScreen> {
//   final GlobalKey<FormState> formKey = GlobalKey<FormState>();
//   bool isLoading = false;
//   bool isImageLoading = true;
//   String imgUrl = '';
//   String? base64Image;
//   final _apiClient = APIService.ApiClient();
//   final AppCache cache = AppCache();
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//       await loadKycData();
//     });
//   }
//
//   Future<void> loadKycData() async {
//     if (!mounted) return;
//     setState(() { isImageLoading = true; });
//
//     try {
//       var provider = context.read<DistributorProvider>();
//       await provider.fetchKycDocumentUpload();
//
//       var data = provider.getKycDocumentModel;
//       int documentId = 5;
//
//       for (var item in data) {
//         if (item.documentId == documentId) {
//           setState(() { imgUrl = item.imgUrl; });
//           break;
//         }
//       }
//     } catch (e) {
//       print("Error fetching KYC Data: $e");
//     } finally {
//       if (!mounted) return;
//       setState(() { isImageLoading = false; });
//     }
//   }
//
//   Future<String?> convertImageUrlToBase64(String imageUrl) async {
//     try {
//       final response = await http.get(Uri.parse(imageUrl));
//       if (response.statusCode == 200) {
//         return base64Encode(response.bodyBytes);
//       } else {
//         print("Error fetching image: ${response.statusCode}");
//         return null;
//       }
//     } catch (e) {
//       print("Exception while converting image to Base64: $e");
//       return null;
//     }
//   }
//
//   Future<bool> updateMultipleKycDocuments(List<Map<String, dynamic>> documents) async {
//     try {
//       var userId = await cache.getUserId();
//       if (userId == null || userId.isEmpty) {
//         print("User ID not found");
//         return false;
//       }
//
//       Map<String, dynamic> requestBody = {
//         "distno": userId,
//         "documentsList": documents,
//       };
//
//       print("Request Payload: ${jsonEncode(requestBody)}");
//
//       final response = await _apiClient.dio.post(
//         "https://hoperiseapi.hoprise.com/Dashboard/documents_update",
//         options: Options(
//           headers: {
//             'Content-Type': 'application/json',
//             'Authorization': ApiConfig.getBasicAuth(),
//           },
//         ),
//         data: requestBody,
//       );
//
//       print("API Response Status Code: ${response.statusCode}");
//       print("API Response Data: ${response.data}");
//
//       return response.statusCode == 200;
//     } catch (e, stackTrace) {
//       print("Exception: $e");
//       print("Stack Trace: $stackTrace");
//       return false;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var loginProvider = Provider.of<LoginProvider>(context);
//     var profile = loginProvider.distributorUserProfile;
//     var provider = Provider.of<DistributorProvider>(context);
//
//     return Scaffold(
//       body: Container(
//         margin: AppTheme.boxPadding,
//         child: SingleChildScrollView(
//           child: Form(
//             key: formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 AppTheme.verticalSpacing(),
//                 ChooseFilePicker(
//                   title: 'PAN Card',
//                   onFileSelected: (file) async {
//                     if (file != null) {
//                       base64Image = base64Encode(file);
//                       setState(() { imgUrl = ''; });
//                     }
//                   },
//                   type: imgUrl,
//                 ),
//                 AppTheme.verticalSpacing(mul: 2),
//
//                 isImageLoading
//                     ? const Center(child: CircularProgressIndicator())
//                     : base64Image != null
//                     ? Image.memory(base64Decode(base64Image!), height: 200, fit: BoxFit.cover)
//                     : imgUrl.isNotEmpty
//                     ? Image.network(imgUrl, height: 200, fit: BoxFit.cover)
//                     : const Text('No image available'),
//
//                 AppTheme.verticalSpacing(mul: 3),
//
//                 CustomElevatedBtn(
//                   onPressed: profile?.kycStatus == "Verified" || isLoading ? null : () async {
//                     if (!formKey.currentState!.validate()) return;
//                     if (base64Image == null && imgUrl.isEmpty) {
//                       ErrorUtils.showErrorSnackBar('Please select an image first.');
//                       return;
//                     }
//
//                     setState(() { isLoading = true; });
//
//                     try {
//                       if (base64Image == null && imgUrl.isNotEmpty) {
//                         base64Image = await convertImageUrlToBase64(imgUrl);
//                       }
//
//                       if (base64Image == null) {
//                         ErrorUtils.showErrorSnackBar('Failed to process image. Please try again.');
//                         return;
//                       }
//
//                       List<Map<String, dynamic>> documents = [
//                         {
//                           "document_id": 5,
//                           "document_name": "PAN Card",
//                           "document_no": "",
//                           "img_data": base64Image,
//                         }
//                       ];
//
//                       bool isUpdated = await updateMultipleKycDocuments(documents);
//
//                       if (isUpdated) {
//                         await provider.fetchKycDocumentUpload();
//                         await loadKycData();
//                         if (!mounted) return;
//                         widget.onNext();
//                         ErrorUtils.showSuccessSnackBar('PAN Card updated successfully!');
//                       } else {
//                         ErrorUtils.showErrorSnackBar('Update failed! Please try again.');
//                       }
//                     } catch (e) {
//                       print("Update Error: $e");
//                       ErrorUtils.showErrorSnackBar('Failed to update PAN Card. Please try again.');
//                     } finally {
//                       if (!mounted) return;
//                       setState(() { isLoading = false; });
//                     }
//                   },
//                   text: isLoading ? 'Please wait...' : 'Save & Next',
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'dart:typed_data';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/file_picker.dart';

class PancardScreen extends StatefulWidget {
  final VoidCallback onNext;

  const PancardScreen({required this.onNext, super.key});

  @override
  State<PancardScreen> createState() => _PancardScreenState();
}

class _PancardScreenState extends State<PancardScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  Uint8List? selectedImageData;
  bool isLoading = false;
  bool isImageLoading = true;
  String imgUrl = '';
  String? base64OldImage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await loadKycData();
    });
  }

  Future<void> loadKycData() async {
    if (!mounted) return;
    setState(() {
      isImageLoading = true;
    });

    try {
      var provider = context.read<DistributorProvider>();
      await provider.fetchKycDocumentUpload();

      var data = provider.getKycDocumentModel;
      int documentId = 5;

      for (var item in data) {
        if (item.documentId == documentId) {
          setState(() {
            imgUrl = item.imgUrl;
          });
          await convertImageUrlToBase64(imgUrl);
          break;
        }
      }
    } catch (e) {
      print("Error fetching KYC Data: $e");
    } finally {
      if (!mounted) return;
      setState(() {
        isImageLoading = false;
      });
    }
  }

  /// *Convert Image URL to Base64*
  Future<void> convertImageUrlToBase64(String imageUrl) async {
    if (imageUrl.isEmpty) return;
    try {
      final response = await http.get(Uri.parse(imageUrl));
      if (response.statusCode == 200) {
        Uint8List imageBytes = response.bodyBytes;
        setState(() {
          base64OldImage = base64Encode(imageBytes);
        });
      }
    } catch (e) {
      print("Error converting image to base64: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    var loginProvider = Provider.of<LoginProvider>(context);
    var profile = loginProvider.distributorUserProfile;
    var provider = Provider.of<DistributorProvider>(context);

    return Scaffold(
      body: Container(
        margin: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.verticalSpacing(),
                ChooseFilePicker(
                  title: 'PAN Card',
                  onFileSelected: (file) {
                    if (file != null) {
                      setState(() {
                        selectedImageData = file as Uint8List?;
                        imgUrl = ''; // Reset previous image
                      });
                    }
                  },
                  type: imgUrl,
                ),
                AppTheme.verticalSpacing(mul: 2),

                isImageLoading
                    ? const Center(child: CircularProgressIndicator())
                    : selectedImageData != null
                    ? Image.memory(selectedImageData!, height: 200, fit: BoxFit.cover)
                    : imgUrl.isNotEmpty
                    ? Image.network(imgUrl, height: 200, fit: BoxFit.cover)
                    : const Text('No image available'),

                AppTheme.verticalSpacing(mul: 3),

                CustomElevatedBtn(
                  onPressed: profile?.kycStatus == "Verified" || isLoading
                      ? null
                      : () async {
                    if (!formKey.currentState!.validate()) return;
                    if (selectedImageData == null && imgUrl.isEmpty) {
                      ErrorUtils.showErrorSnackBar('Please select an image first.');
                      return;
                    }

                    setState(() {
                      isLoading = true;
                    });

                    try {
                      String imgData = selectedImageData != null
                          ? base64Encode(selectedImageData!)
                          : base64OldImage ?? "";

                      if (imgData.isEmpty) {
                        ErrorUtils.showErrorSnackBar('Failed to process image. Try again.');
                        return;
                      }

                      List<Map<String, dynamic>> documents = [
                        {
                          "document_id": 5,
                          "document_name": "PAN Card",
                          "document_no": "",
                          "img_data": imgData,
                        }
                      ];


                      bool isUpdated = await provider.updateMultipleKycDocuments(documents);
                      print("API Update Response: $isUpdated");

                      if (isUpdated) {
                        await provider.fetchKycDocumentUpload();
                        await loadKycData();

                        if (!mounted) return;
                        widget.onNext();

                        ErrorUtils.showSuccessSnackBar('PAN Card updated successfully!');
                      } else {
                        ErrorUtils.showErrorSnackBar('Update failed! Please try again.');
                      }
                    } catch (e) {
                      print("Update Error: $e");
                      ErrorUtils.showErrorSnackBar('Failed to update PAN Card. Please try again.');
                    } finally {
                      if (!mounted) return;
                      setState(() {
                        isLoading = false;
                      });
                    }
                  },
                  text: isLoading ? 'Please wait...' : 'Save & Next',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}