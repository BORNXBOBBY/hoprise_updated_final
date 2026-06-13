// import 'dart:typed_data';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../providers/distributor_provider.dart';
// import '../../../providers/loginProvider.dart';
// import '../../../theme/app_theme.dart';
// import '../../../widgets/button.dart';
// import '../../../widgets/error_utils.dart';
// import '../../../widgets/file_picker.dart';
//
// class PassbookScreen extends StatefulWidget {
//   final VoidCallback onNext;
//
//   const PassbookScreen({required this.onNext, super.key});
//
//   @override
//   State<PassbookScreen> createState() => _PassbookScreenState();
// }
//
// class _PassbookScreenState extends State<PassbookScreen> {
//   final GlobalKey<FormState> formKey = GlobalKey<FormState>();
//   Uint8List? selectedImageData;
//   bool isLoading = false;
//   bool isImageLoading = true;
//   String imgUrl = ''; // Image URL for PAN Card
//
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
//     setState(() {
//       isImageLoading = true;
//     });
//
//     try {
//       var provider = context.read<DistributorProvider>();
//       await provider.fetchKycDocumentUpload();
//
//       // Get the updated KYC document URL
//       var data = provider.getKycDocumentModel;
//       int documentId = 3;
//
//       for (var item in data) {
//         if (item.documentId == documentId) {
//           setState(() {
//             imgUrl = item.imgUrl;
//           });
//           break;
//         }
//       }
//     } catch (e) {
//       print("Error fetching KYC Data: $e");
//     } finally {
//       if (!mounted) return;
//       setState(() {
//         isImageLoading = false;
//       });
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
//                   title:  'Passbook',
//                   onFileSelected: (file) {
//                     if (file != null) {
//                       setState(() {
//                         selectedImageData = file as Uint8List?;
//                         imgUrl = ''; // Clear existing URL to refresh UI
//                       });
//                     }
//                   },
//                   type: imgUrl,
//                 ),
//                 AppTheme.verticalSpacing(mul: 2),
//
//                 // Show image preview
//                 isImageLoading
//                     ? const Center(child: CircularProgressIndicator())
//                     : selectedImageData != null
//                     ? Image.memory(selectedImageData!,
//                     height: 200, fit: BoxFit.cover)
//                     : imgUrl.isNotEmpty
//                     ? Image.network(imgUrl,
//                     height: 200, fit: BoxFit.cover)
//                     : const Text('No image available'),
//
//                 AppTheme.verticalSpacing(mul: 3),
//
//                 CustomElevatedBtn(
//                   onPressed:
//                   profile?.kycStatus == "Verified" || isLoading
//                       ? null
//                       :
//                       () async {
//                     if (!formKey.currentState!.validate()) return;
//                     if (selectedImageData == null && imgUrl.isEmpty) {
//                       ErrorUtils.showErrorSnackBar(
//                           'Please select an image first.');
//                       return;
//                     }
//
//                     setState(() {
//                       isLoading = true;
//                     });
//
//                     try {
//                       String imgData = selectedImageData != null
//                           ? base64Encode(selectedImageData!)
//                           : imgUrl;
//
//                       List<Map<String, dynamic>> documents = [
//                         {
//                           "document_id": 3,
//                           "document_name": "PAN Card",
//                           "document_no": "",
//                           "img_data": imgData,
//                         }
//                       ];
//
//                       bool isUpdated = await provider
//                           .updateMultipleKycDocuments(documents);
//
//                       print("API Update Response: $isUpdated");
//
//                       if (isUpdated) {
//                         await provider.fetchKycDocumentUpload();
//                         await loadKycData(); // Ensure latest data is fetched
//
//                         if (!mounted) return;
//                         widget.onNext();
//
//                         ErrorUtils.showSuccessSnackBar(
//                             'PAN Card updated successfully!');
//                       } else {
//                         ErrorUtils.showErrorSnackBar(
//                             'Update failed! Please try again.');
//                       }
//                     } catch (e) {
//                       print("Update Error: $e");
//                       ErrorUtils.showErrorSnackBar(
//                           'Failed to update PAN Card. Please try again.');
//                     } finally {
//                       if (!mounted) return;
//                       setState(() {
//                         isLoading = false;
//                       });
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
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/file_picker.dart';
import 'package:http/http.dart' as http;
class PassbookScreen extends StatefulWidget {
  final VoidCallback onNext;

  const PassbookScreen({required this.onNext, super.key});

  @override
  State<PassbookScreen> createState() => _PassbookScreenState();
}

class _PassbookScreenState extends State<PassbookScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  Uint8List? selectedImageData;
  bool isLoading = false;
  bool isImageLoading = true;
  String imgUrl = '';
  String? base64OldImage;// Image URL for PAN Card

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

      // Get the updated KYC document URL
      var data = provider.getKycDocumentModel;
      int documentId = 3;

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
                  title:  'Passbook',
                  onFileSelected: (file) {
                    if (file != null) {
                      setState(() {
                        selectedImageData = file as Uint8List?;
                        imgUrl = ''; // Clear existing URL to refresh UI
                      });
                    }
                  },
                  type: imgUrl,
                ),
                AppTheme.verticalSpacing(mul: 2),

                // Show image preview
                isImageLoading
                    ? const Center(child: CircularProgressIndicator())
                    : selectedImageData != null
                    ? Image.memory(selectedImageData!,
                    height: 200, fit: BoxFit.cover)
                    : imgUrl.isNotEmpty
                    ? Image.network(imgUrl,
                    height: 200, fit: BoxFit.cover)
                    : const Text('No image available'),

                AppTheme.verticalSpacing(mul: 3),

                CustomElevatedBtn(
                  onPressed:
                  profile?.kycStatus == "Verified" || isLoading
                      ? null
                      :
                      () async {
                    if (!formKey.currentState!.validate()) return;
                    if (selectedImageData == null && imgUrl.isEmpty) {
                      ErrorUtils.showErrorSnackBar(
                          'Please select an image first.');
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
                          "document_id": 3,
                          "document_name": "Bank Cancelled Cheque",
                          "document_no": "",
                          "img_data": imgData,
                        }
                      ];

                      bool isUpdated = await provider
                          .updateMultipleKycDocuments(documents);

                      print("API Update Response: $isUpdated");

                      if (isUpdated) {
                        await provider.fetchKycDocumentUpload();
                        await loadKycData(); // Ensure latest data is fetched

                        if (!mounted) return;
                        ErrorUtils.showSuccessSnackBar(
                            'PAN Card updated successfully!');
                        await Future.delayed(Duration(seconds: 1));
                        widget.onNext();


                      } else {
                        ErrorUtils.showErrorSnackBar(
                            'Update failed! Please try again.');
                      }
                    } catch (e) {
                      print("Update Error: $e");
                      ErrorUtils.showErrorSnackBar(
                          'Failed to update PAN Card. Please try again.');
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