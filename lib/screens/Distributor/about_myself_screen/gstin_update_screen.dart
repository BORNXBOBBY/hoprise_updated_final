import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/file_picker.dart';
import '../../../widgets/textfield.dart';

class GstinUpdateScreen extends StatefulWidget {
  const GstinUpdateScreen({super.key});

  @override
  State<GstinUpdateScreen> createState() => _GstinUpdateScreenState();
}

class _GstinUpdateScreenState extends State<GstinUpdateScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController gstNoController = TextEditingController();
  final TextEditingController nameAsGstController = TextEditingController();

  Uint8List? selectedFileData;
  String gstImgUrl = '';
  bool isLoading = false;
  String gstStatus = '';
  bool isStatusPending = false;
  bool isImageLoading = true;

  @override
  void initState() {
    super.initState();
    fetchGstDetails();
  }

  Future<void> fetchGstDetails() async {
    setState(() {
      isImageLoading = true;
    });

    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);
    await distributorProvider.fetchGstRegistration();

    var gstRegistration = distributorProvider.gstRegistrationModel.isNotEmpty
        ? distributorProvider.gstRegistrationModel.first
        : null;

    if (gstRegistration != null) {
      setState(() {
        gstNoController.text = gstRegistration.gstNo;
        nameAsGstController.text = gstRegistration.nameAsGst;
        gstImgUrl = gstRegistration.gstImgUrl;
        gstStatus = gstRegistration.gstStatus;
        isStatusPending = gstStatus == "P";
        isImageLoading = false;
      });
    } else {
      setState(() {
        isImageLoading = false;
      });
    }
  }

  @override
  void dispose() {
    gstNoController.dispose();
    nameAsGstController.dispose();
    super.dispose();
  }

  Future<void> updateGstInfo() async {
    if (!formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    String base64Image =
        selectedFileData != null ? base64Encode(selectedFileData!) : gstImgUrl;
    var distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);

    bool success = await distributorProvider.updateGstWithImage(
      gstNo: gstNoController.text,
      nameAsGst: nameAsGstController.text,
      gstImageFile: base64Image,
    );

    setState(() {
      isLoading = false;
    });

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('🎉 GST information updated successfully!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('❌ GST update failed! Please try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GST REGISTRATION FORM'),
      ),
      body: Container(
        margin: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.verticalSpacing(),

                // ✅ GSTIN No Field
                CustomTextFormField(
                  hintText: 'GSTIN No*',
                  controller: gstNoController,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter GSTIN No';
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),

                // ✅ Name as in GST Certificate
                CustomTextFormField(
                  hintText: 'Name as in GST Certificate*',
                  controller: nameAsGstController,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter name as in GST Certificate';
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),

                // ✅ File Picker for GST Certificate
                ChooseFilePicker(
                  title: 'GST Certificate',
                  key: UniqueKey(),
                  onFileSelected: (file) {
                    setState(() {
                      selectedFileData = file as Uint8List?;
                      gstImgUrl =
                          ''; // ✅ Clear existing URL if new image selected
                    });
                  },
                  type: '',
                ),
                AppTheme.verticalSpacing(mul: 2),

                // ✅ Display selected image or fetch from URL
                if (selectedFileData != null)
                  Image.memory(
                    selectedFileData!,
                    height: 200,
                    fit: BoxFit.cover,
                  )
                else if (gstImgUrl.isNotEmpty)
                  isImageLoading
                      ? const Center(child: CircularProgressIndicator())
                      : Image.network(
                          gstImgUrl,
                          height: 200,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(
                                child: CircularProgressIndicator());
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return const Text('Failed to load image');
                          },
                        )
                else
                  const Text('No image available'),

                AppTheme.verticalSpacing(mul: 3),

                CustomElevatedBtn(
                  onPressed:
                      (isLoading || isStatusPending) ? null : updateGstInfo,
                  text: isLoading ? 'Please wait...' : 'UPDATE',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
