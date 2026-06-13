// import 'dart:convert';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../../constants/app_cache.dart';
// import '../../../providers/distributor_provider.dart';
// import '../../../providers/loginProvider.dart';
// import '../../../theme/app_theme.dart';
// import '../../../widgets/button.dart';
// import '../../../widgets/error_utils.dart';
// import '../../../widgets/file_picker.dart';
// import '../../../widgets/textfield.dart';
//
// class AadharCardScreen extends StatefulWidget {
//   final VoidCallback onNext;
//   const AadharCardScreen({required this.onNext, super.key});
//
//   @override
//   State<AadharCardScreen> createState() => _AadharCardScreenState();
// }
//
// class _AadharCardScreenState extends State<AadharCardScreen> {
//   final GlobalKey<FormState> formKey = GlobalKey<FormState>();
//   Uint8List? frontImageData;
//   Uint8List? backImageData;
//   String? frontBase64;
//   String? backBase64;
//   String aadharNumber = "";
//   bool isLoading = false;
//   final AppCache cache = AppCache();
//
//   @override
//   void initState() {
//     super.initState();
//     fetchAadharData();
//   }
//
//   void fetchAadharData() {
//     var provider = Provider.of<DistributorProvider>(context, listen: false);
//     var data = provider.getKycDocumentModel;
//
//     for (var item in data) {
//       if (item.documentId == 1 || item.documentId == 2) {
//         setState(() {
//           aadharNumber = item.documentNo ?? "";
//         });
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var loginProvider = Provider.of<LoginProvider>(context);
//     var profile = loginProvider.distributorUserProfile;
//     var provider = Provider.of<DistributorProvider>(context);
//     var data = provider.getKycDocumentModel;
//
//     String frontImgUrl = '';
//     String backImgUrl = '';
//
//     for (var item in data) {
//       if (item.documentId == 2) {
//         frontImgUrl = item.imgUrl;
//       } else if (item.documentId == 1) {
//         backImgUrl = item.imgUrl;
//       }
//     }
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
//
//                 // ✅ Aadhar Card Front Side (docId 2)
//                 ChooseFilePicker(
//                   title: 'Aadhar Card Front Side',
//                   onFileSelected: (file) {
//                     if (file != null) {
//                       setState(() {
//                         frontImageData = file as Uint8List?;
//                         frontBase64 = base64Encode(frontImageData!);
//                       });
//                     }
//                   },
//                   type: frontImgUrl,
//                 ),
//                 AppTheme.verticalSpacing(),
//                 _buildImagePreview(frontImageData, frontImgUrl),
//
//                 AppTheme.verticalSpacing(),
//
//                 // ✅ Aadhar Card Back Side (docId 1)
//                 ChooseFilePicker(
//                   title: 'Aadhar Card Back Side',
//                   onFileSelected: (file) {
//                     if (file != null) {
//                       setState(() {
//                         backImageData = file as Uint8List?;
//                         backBase64 = base64Encode(backImageData!);
//                       });
//                     }
//                   },
//                   type: backImgUrl,
//                 ),
//                 AppTheme.verticalSpacing(),
//                 _buildImagePreview(backImageData, backImgUrl),
//
//                 AppTheme.verticalSpacing(mul: 2),
//
//                 // ✅ Aadhar Number Field
//                 CustomTextFormField(
//                   hintText: 'Aadhar No*',
//                   enabled: true,
//                   value: aadharNumber,
//                   inputType: TextInputType.number,
//                   onChanged: (val) {
//                     setState(() {
//                       aadharNumber = val;
//                     });
//                   },
//                   validator: (val) {
//                     if (val == null || val.trim().isEmpty) {
//                       return 'Aadhar number is required';
//                     } else if (val.length != 12) {
//                       return 'Aadhar number must be 12 digits';
//                     } else if (!RegExp(r'^[0-9]{12}$').hasMatch(val)) {
//                       return 'Enter a valid 12-digit Aadhar number';
//                     }
//                     return null;
//                   },
//                 ),
//
//                 AppTheme.verticalSpacing(mul: 3),
//
//                 CustomElevatedBtn(
//                   onPressed: profile?.kycStatus == "Verified"
//                       ? null
//                       : () async {
//                           if (!formKey.currentState!.validate()) return;
//
//                           if (frontBase64 == null && frontImgUrl.isEmpty) {
//                             ErrorUtils.showErrorSnackBar(
//                                 'Please select front side image.');
//                             return;
//                           }
//
//                           if (backBase64 == null && backImgUrl.isEmpty) {
//                             ErrorUtils.showErrorSnackBar(
//                                 'Please select back side image.');
//                             return;
//                           }
//
//                           try {
//                             var userId = await cache.getUserId();
//                             if (userId == null || userId.isEmpty) {
//                               ErrorUtils.showErrorSnackBar(
//                                   'User ID not found.');
//                               return;
//                             }
//
//                             List<Map<String, dynamic>> documents = [
//                               {
//                                 "document_id": 1,
//                                 "document_name": "Aadhaar Card (Back Side)",
//                                 "document_no": aadharNumber,
//                                 "img_data": backBase64 ?? backImgUrl,
//                               },
//                               {
//                                 "document_id": 2,
//                                 "document_name": "Aadhaar Card (Front Side)",
//                                 "document_no": aadharNumber,
//                                 "img_data": frontBase64 ?? frontImgUrl,
//                               }
//                             ];
//
//                             bool isUpdated = await provider
//                                 .updateMultipleKycDocuments(documents);
//
//                             if (isUpdated) {
//                               await provider.fetchKycDocumentUpload();
//                               widget.onNext();
//                               ErrorUtils.showSuccessSnackBar(
//                                   'Aadhar Card updated successfully!');
//                             } else {
//                               ErrorUtils.showErrorSnackBar(
//                                   'Update failed! Please try again.');
//                             }
//                           } catch (e) {
//                             print("Update Error: $e");
//                             ErrorUtils.showErrorSnackBar(
//                                 'Failed to update Aadhar details. Please try again.');
//                           }
//                         },
//                   text: isLoading ? 'Please wait...' : 'Save',
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildImagePreview(Uint8List? imageData, String imgUrl) {
//     if (imageData != null) {
//       return Image.memory(imageData, height: 200, fit: BoxFit.cover);
//     } else if (imgUrl.isNotEmpty) {
//       return Image.network(imgUrl, height: 200, fit: BoxFit.cover);
//     } else {
//       return const Text('No image available');
//     }
//   }
// }


import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../../../constants/app_cache.dart';
import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/file_picker.dart';
import '../../../widgets/textfield.dart';

class AadharCardScreen extends StatefulWidget {
  final VoidCallback onNext;
  const AadharCardScreen({required this.onNext, super.key});

  @override
  State<AadharCardScreen> createState() => _AadharCardScreenState();
}

class _AadharCardScreenState extends State<AadharCardScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  Uint8List? frontImageData;
  Uint8List? backImageData;
  String? frontBase64;
  String? backBase64;
  String frontImgUrl = '';
  String backImgUrl = '';
  bool isLoading = false;
  final TextEditingController aadharController = TextEditingController();
  final AppCache cache = AppCache();

  @override
  void initState() {
    super.initState();
    fetchAadharData();
  }

  Future<String?> convertImageUrlToBase64(String imageUrl) async {
    try {
      final response = await http.get(Uri.parse(imageUrl));
      if (response.statusCode == 200) {
        return base64Encode(response.bodyBytes);
      }
    } catch (e) {
      print("Image conversion error: $e");
    }
    return null;
  }

  Future<void> fetchAadharData() async {
    var provider = Provider.of<DistributorProvider>(context, listen: false);
    var data = provider.getKycDocumentModel;

    for (var item in data) {
      if (item.documentId == 1) {
        backImgUrl = item.imgUrl;
        backBase64 = await convertImageUrlToBase64(backImgUrl);
      } else if (item.documentId == 2) {
        frontImgUrl = item.imgUrl;
        frontBase64 = await convertImageUrlToBase64(frontImgUrl);
      }
    }

    setState(() {
      aadharController.text = data.isNotEmpty ? data.first.documentNo ?? "" : "";
    });
  }

  @override
  Widget build(BuildContext context) {
    var loginProvider = Provider.of<LoginProvider>(context);
    var profile = loginProvider.distributorUserProfile;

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
                  title: 'Aadhar Card Front Side',
                  onFileSelected: (file) {
                    if (file != null) {
                      setState(() {
                        frontImageData = file as Uint8List?;
                        frontBase64 = base64Encode(frontImageData!);
                      });
                    }
                  },
                  type: frontImgUrl,
                ),
                AppTheme.verticalSpacing(),
                _buildImagePreview(frontImageData, frontImgUrl),
                AppTheme.verticalSpacing(),
                ChooseFilePicker(
                  title: 'Aadhar Card Back Side',
                  onFileSelected: (file) {
                    if (file != null) {
                      setState(() {
                        backImageData = file as Uint8List?;
                        backBase64 = base64Encode(backImageData!);
                      });
                    }
                  },
                  type: backImgUrl,
                ),
                AppTheme.verticalSpacing(),
                _buildImagePreview(backImageData, backImgUrl),
                AppTheme.verticalSpacing(mul: 2),
                CustomTextFormField(
                  hintText: 'Aadhar No*',
                  enabled: true,
                  controller: aadharController,
                  inputType: TextInputType.number,
                  onChanged: (val) => setState(() {}),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'Aadhar number is required';
                    } else if (val.length != 12) {
                      return 'Enter a valid 12-digit Aadhar number';
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(mul: 3),
                // CustomElevatedBtn(
                //   onPressed: profile?.kycStatus == "Verified"
                //       ? null
                //       : () async {
                //     if (!formKey.currentState!.validate()) return;
                //     if (frontBase64 == null && frontImgUrl.isNotEmpty) {
                //       frontBase64 = await convertImageUrlToBase64(frontImgUrl);
                //     }
                //     if (backBase64 == null && backImgUrl.isNotEmpty) {
                //       backBase64 = await convertImageUrlToBase64(backImgUrl);
                //     }
                //     if (frontBase64 == null || backBase64 == null) {
                //       ErrorUtils.showErrorSnackBar('Image conversion failed.');
                //       return;
                //     }
                //     try {
                //       var userId = await cache.getUserId();
                //       if (userId == null || userId.isEmpty) {
                //         ErrorUtils.showErrorSnackBar('User ID not found.');
                //         return;
                //       }
                //       List<Map<String, dynamic>> documents = [
                //         {
                //           "document_id": 1,
                //           "document_name": "Aadhaar Card (Back Side)",
                //           "document_no": aadharController.text,
                //           "img_data": backBase64,
                //         },
                //         {
                //           "document_id": 2,
                //           "document_name": "Aadhaar Card (Front Side)",
                //           "document_no": aadharController.text,
                //           "img_data": frontBase64,
                //         }
                //       ];
                //       bool isUpdated = await Provider.of<DistributorProvider>(context, listen: false)
                //           .updateMultipleKycDocuments(documents);
                //       if (isUpdated) {
                //         await Provider.of<DistributorProvider>(context, listen: false)
                //             .fetchKycDocumentUpload();
                //         fetchAadharData();
                //         // widget.onNext();
                //         ErrorUtils.showSuccessSnackBar('KYC Detail Update Sucessfully!');
                //         await Future.delayed(Duration(seconds: 1));
                //       } else {
                //         ErrorUtils.showErrorSnackBar('Update failed! Please try again.');
                //       }
                //     } catch (e) {
                //       print("Update Error: $e");
                //       ErrorUtils.showErrorSnackBar('Failed to update Aadhar details. Please try again.');
                //     }
                //   },
                //   text: isLoading ? 'Please wait...' : 'Save',
                // ),

                CustomElevatedBtn(
                  onPressed: profile?.kycStatus == "Verified"  || isLoading
                      ? null
                      : () async {
                    if (!formKey.currentState!.validate()) return;

                    setState(() => isLoading = true); // Show "Please wait..." text

                    if (frontBase64 == null && frontImgUrl.isNotEmpty) {
                      frontBase64 = await convertImageUrlToBase64(frontImgUrl);
                    }
                    if (backBase64 == null && backImgUrl.isNotEmpty) {
                      backBase64 = await convertImageUrlToBase64(backImgUrl);
                    }
                    if (frontBase64 == null || backBase64 == null) {
                      setState(() => isLoading = false);
                      ErrorUtils.showErrorSnackBar('Image conversion failed.');
                      return;
                    }

                    try {
                      var userId = await cache.getUserId();
                      if (userId == null || userId.isEmpty) {
                        setState(() => isLoading = false);
                        ErrorUtils.showErrorSnackBar('User ID not found.');
                        return;
                      }

                      List<Map<String, dynamic>> documents = [
                        {
                          "document_id": 1,
                          "document_name": "Aadhaar Card (Back Side)",
                          "document_no": aadharController.text,
                          "img_data": backBase64,
                        },
                        {
                          "document_id": 2,
                          "document_name": "Aadhaar Card (Front Side)",
                          "document_no": aadharController.text,
                          "img_data": frontBase64,
                        }
                      ];

                      bool isUpdated = await Provider.of<DistributorProvider>(context, listen: false)
                          .updateMultipleKycDocuments(documents);

                      if (isUpdated) {
                        await Provider.of<DistributorProvider>(context, listen: false).fetchKycDocumentUpload();
                        await fetchAadharData();
                        ErrorUtils.showSuccessSnackBar('KYC Detail Update Sucessfully!');
                        await Future.delayed(Duration(seconds: 1));
                      } else {
                        ErrorUtils.showErrorSnackBar('Update failed! Please try again.');
                      }
                    } catch (e) {
                      print("Update Error: $e");
                      ErrorUtils.showErrorSnackBar('Failed to update Aadhar details. Please try again.');
                    } finally {
                      setState(() => isLoading = false);
                    }
                  },

                  text: isLoading ? 'Please wait...' : 'Save',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImagePreview(Uint8List? imageData, String imgUrl) {
    if (imageData != null) {
      return Image.memory(imageData, height: 200, fit: BoxFit.cover);
    } else if (imgUrl.isNotEmpty) {
      return Image.network(imgUrl, height: 200, fit: BoxFit.cover);
    } else {
      return const Text('No image available');
    }
  }
}