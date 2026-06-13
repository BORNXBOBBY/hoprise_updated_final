

import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/file_picker.dart';
import '../../../widgets/textfield.dart';

class DistributorSupportScreen extends StatefulWidget {
  const DistributorSupportScreen({super.key});

  @override
  State<DistributorSupportScreen> createState() =>
      _DistributorSupportScreenState();
}

class _DistributorSupportScreenState extends State<DistributorSupportScreen> {
  final formKey = GlobalKey<FormState>();
  bool isTableVisible = false;
  bool isLoading = false; // Tracks loading state
  bool noDataFound = false;
  int? selectedIndex;
  // Controllers to manage form input
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  String? selectedGrievanceType;
  String? selectedRelatedTo;
  String? selectedImage;

  @override
  void initState() {
    super.initState();

    final distributorProvider =
    Provider.of<DistributorProvider>(context, listen: false);
    distributorProvider.fetchNewTicketSupport();
    distributorProvider.fetchSupportViewTable();
  }

  @override
  Widget build(BuildContext context) {
    var distributorProvider = Provider.of<DistributorProvider>(context);
    var grievanceTypes = distributorProvider.grievanceType;
    var relatedToTypes = distributorProvider.relatedTo;
    var data = distributorProvider.getsupportviewtablemodel;
    var provider = Provider.of<LoginProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('NEW TICKET'),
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("We're Dedicated To Our Customers -",style: TextStyle(color: Color(0xFFE45D2A),fontSize:14,fontWeight: FontWeight.w600),),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Contact Us :",style: TextStyle(color: Colors.black,fontWeight: FontWeight.w600),),
                        AppTheme.horizontalSpacing(mul: 1),
                        Text("+91-8078684735",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.w600),)
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Email :",style: TextStyle(color: Colors.black,fontWeight: FontWeight.w600),),
                        AppTheme.horizontalSpacing(mul: 1),
                        Text("info@hoprise.com",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.w600),),
                      ],
                    )
                  ],
                ),
                AppTheme.verticalSpacing(mul:2),
                // Grievance Type Dropdown
                CustomDropDownButton(
                  items: grievanceTypes.map((e) => e.desc).toList(),
                  label: "Grievance Type:",
                  initialSelection: distributorProvider.currentNewTicketGrievance,
                  onSelect: (val) {
                    setState(() {
                      selectedGrievanceType =
                          grievanceTypes.firstWhere((e) => e.desc == val).id.toString();
                    });
                  },
                ),
                AppTheme.verticalSpacing(),
                // Related To Dropdown
                CustomDropDownButton(
                  items: relatedToTypes.map((e) => e.desc).toList(),
                  label: "Related To:",
                  initialSelection: distributorProvider.currentNewTicketRelated,
                  onSelect: (val) {
                    setState(() {
                      selectedRelatedTo =
                          relatedToTypes.firstWhere((e) => e.desc == val).id.toString();
                    });
                  },
                ),
                AppTheme.verticalSpacing(),
                // Subject Field
                CustomTextFormField(
                  hintText: 'Subject',
                  controller: subjectController,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter subject';
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                // Message Field
                Container(
                  height: 150,
                  child: CustomTextFormField(
                    hintText: 'Problem / Message*',
                    controller: messageController,
                   // expand: true,
                    maxline: 5,
                    validator: (val) {
                      if (val!.isEmpty) {
                        return 'Enter message';
                      }
                      return null;
                    },
                  ),
                ),
                AppTheme.verticalSpacing(),
                // File Picker
                ChooseFilePicker(
                  title: 'Upload Attachment',
                  onFileSelected: (file) async {
                    FilePickerResult? result = await FilePicker.platform.pickFiles();

                    if (result != null && result.files.single.path != null) {
                      File file = File(result.files.single.path!);
                      List<int> imageBytes = await file.readAsBytes();
                      String base64Image = base64Encode(imageBytes);

                      setState(() {
                        selectedImage = base64Image; // Store base64 string
                      });
                    } else {
                      setState(() {
                        selectedImage = null; // Reset if no file is selected
                      });
                    }
                  },
                  type: '',
                ),
                AppTheme.verticalSpacing(mul: 3),
                // Submit Button
                CustomElevatedBtn(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;

                    setState(() {
                      isLoading = true;
                      noDataFound = false; // Reset error state
                      isTableVisible = false; // Hide table initially
                    });

                    int grievanceTypeInt = int.tryParse(selectedGrievanceType ?? '') ?? 0;
                    int relatedToInt = int.tryParse(selectedRelatedTo ?? '') ?? 0;
                    var res = await provider.UpdateNewTicketSupport(
                      distno: provider.distributorUserProfile!.distno.toString(),
                      grievanceType: grievanceTypeInt.toString(),
                      relatedTo: relatedToInt.toString(),
                      subject: subjectController.text,
                      message: messageController.text,
                      image: selectedImage ?? '',
                    );

                    if (res.statusCode == 200) {
                      await distributorProvider.fetchSupportViewTable(); // Fetch updated data
                      if (distributorProvider.getsupportviewtablemodel.isNotEmpty) {
                        setState(() {
                          isTableVisible = true;
                          noDataFound = false;
                        });
                      } else {
                        // setState(() {
                        //   noDataFound = true;
                        //   isTableVisible = false;
                        // });
                      }
                      ErrorUtils.showSuccessSnackBar('Updated Success');
                    } else {
                      // setState(() {
                      //   noDataFound = true;
                      //   isTableVisible = false;
                      // });
                      ErrorUtils.showErrorSnackBar('Failed to update data.');
                    }

                    setState(() {
                      isLoading = false; // Stop loading
                    });
                  },
                  text: 'Send',
                ),

                AppTheme.verticalSpacing(mul: 3),
                // if (isLoading)
                //   Center(
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         const CircularProgressIndicator(),
                //         const SizedBox(width: 16),
                //         Text(
                //           'Please Wait...',
                //           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                //             fontWeight: FontWeight.bold,
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // if (noDataFound) ...[
                //   AppTheme.verticalSpacing(mul: 3),
                //   Center(
                //     child: Text(
                //       'No data found',
                //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                //         color: Colors.black,
                //         fontWeight: FontWeight.bold,
                //       ),
                //     ),
                //   ),
                // ],
                  ListView.builder(
                    shrinkWrap: true, // Allow the ListView to fit inside the SingleChildScrollView
                    physics: const NeverScrollableScrollPhysics(), // Prevent scrolling conflicts
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final voucher = data[index];
                      bool isSelected = selectedIndex == index; // Check if the current item is selected

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (selectedIndex == index) {
                              selectedIndex = null; // Collapse if the same item is clicked again
                            } else {
                              selectedIndex = index; // Expand the clicked item
                            }
                          });
                        },
                        child: Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppTheme.radius),
                          ),
                          child: Padding(
                            padding: AppTheme.boxPadding,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        'TICKET NO :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.ticketId}',
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        'DATE :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.ticketDate}',
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        'SUBJECT :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.subject}',
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        'MESSAGE :',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        '${voucher.message}',
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),
                                if (isSelected) ...[
                                  const SizedBox(height: 4),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          'RESPONSE :',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          '${voucher.messageResponse}', // Convert text to uppercase
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                    ],
                                  ),


                                  const SizedBox(height: 4),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          'RELATED TO :',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          '${voucher.relatedTo}',
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          'STATUS :',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          '${voucher.status}',
                                          style: Theme.of(context).textTheme.bodyMedium,
                                        ),
                                      ),
                                    ],
                                  ),

                                ]
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}