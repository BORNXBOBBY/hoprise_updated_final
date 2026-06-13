// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../../../theme/app_theme.dart';
// import '../../../widgets/button.dart';
// import '../../../widgets/date_picker.dart';
// import '../../../widgets/error_utils.dart';
// import '../../../widgets/textfield.dart';
//
// class MeetingDetailScreen extends StatefulWidget {
//   final VoidCallback onNext;
//   const MeetingDetailScreen({super.key,required this.onNext,});
//
//   @override
//   State<MeetingDetailScreen> createState() => _MeetingDetailScreenState();
// }
//
// class _MeetingDetailScreenState extends State<MeetingDetailScreen> {
//   final GlobalKey<FormState> formKey = GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         margin: AppTheme.boxPadding,
//         child: SingleChildScrollView(
//           child: Form(
//             key: formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 AppTheme.verticalSpacing(mul: 3),
//                 PickTimeWidget(
//                   title: 'Meeting Date*',
//                   onPickedDate: (date) {},
//                   isPreviousDate: true,
//                   isFutureDate: false,
//                   initialValue: DateTime.now(),
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomDropDownButton(
//                     items: ['--Select Time--', '12.00 AM','12.30 AM','01.00 AM','01.30 AM','02.00 AM','02.30 AM','03.00 AM',
//                       '03.30 AM','04.00 AM', '04.30 AM','05.00 AM','05.30 AM','06.00 AM','06.30 AM','07.00 AM','07.30 AM','07.00 AM',
//                       '07.30 AM','08.00 AM','08.30 AM','09.00 AM','09.30 AM','10.00 AM','10.30 AM','11.00 AM','11.30 AM','12.00 PM',
//                       '12.30 PM','01.00 PM','01.30 PM','02.00 PM','02.30 PM','03.00 PM',
//                       '03.30 PM','04.00 PM', '04.30 PM','05.00 PM','05.30 PM','06.00 PM','06.30 PM','07.00 PM','07.30 PM','07.00 PM',
//                       '07.30 PM','08.00 PM','08.30 PM','09.00 PM','09.30 PM','10.00 PM','10.30 PM','11.00 PM','11.30 PM' ],
//                     label: 'Meeting Time',
//                     onSelect: (val) {}),
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   hintText: 'Location/City*',
//                   onChanged: (val) {
//                     print(val);
//                   },
//                   validator: (val) {
//                     if (val!.isEmpty) {
//                       return 'Enter value';
//                     }
//                     return null;
//                   },
//                   value: '',
//                 ),
//                 CustomTextFormField(
//                   hintText: 'Location/City*',
//                   onChanged: (val) {
//                     print(val);
//                   },
//                   validator: (val) {
//                     if (val!.isEmpty) {
//                       return 'Enter value';
//                     }
//                     return null;
//                   },
//                   value: '',
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   hintText: 'Total Participants*',
//                   onChanged: (val) {
//                     print(val);
//                   },
//                   validator: (val) {
//                     if (val!.isEmpty) {
//                       return 'Enter value';
//                     }
//                     return null;
//                   },
//                   value: '',
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   hintText: 'Total Distributor*',
//                   onChanged: (val) {
//                     print(val);
//                   },
//                   validator: (val) {
//                     if (val!.isEmpty) {
//                       return 'Enter value';
//                     }
//                     return null;
//                   },
//                   value: '',
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   hintText: 'Total Guest*',
//                   onChanged: (val) {
//                     print(val);
//                   },
//                   validator: (val) {
//                     if (val!.isEmpty) {
//                       return 'Enter value';
//                     }
//                     return null;
//                   },
//                   value: '',
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   hintText: 'When you last visited to this city*',
//                   onChanged: (val) {
//                     print(val);
//                   },
//                   validator: (val) {
//                     if (val!.isEmpty) {
//                       return 'Enter value';
//                     }
//                     return null;
//                   },
//                   value: '',
//                 ),
//
//                 AppTheme.verticalSpacing(),
//                 Container(
//                   height: 100,
//                   child: CustomTextFormField(
//                     hintText: 'Address*',
//                     expand: true,maxline: null,
//
//                     onChanged: (val) {
//                       print(val);
//                     },
//                     validator: (val) {
//                       if (val!.isEmpty) {
//                         return 'Enter value';
//                       }
//                       return null;
//                     },
//                     value: '',
//                   ),
//                 ),
//                 AppTheme.verticalSpacing(mul: 3),
//                 CustomElevatedBtn(
//                   onPressed: () {
//                     if (!formKey.currentState!.validate()) return;
//                     // Handle the form submission
//                     ErrorUtils.showSuccessSnackBar('Submit Successfully!');
//                   },
//                   text: 'Submit',
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'dart:convert';
import 'dart:io';

import 'package:hoprise/providers/distributor_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../constants/api_urls.dart';
import '../../../constants/app_cache.dart';
import '../../../providers/loginProvider.dart';
import '../../../services/app_services.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/date_picker.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/file_picker.dart';
import '../../../widgets/textfield.dart';
import '../menu_bar_screen.dart';

class MeetingDetailScreen extends StatefulWidget {
  final VoidCallback onNext;
  final String leaderName;
  final String leaderMobileNo;
  final String leaderUsername;

  const MeetingDetailScreen({super.key, required this.onNext, required this.leaderName, required this.leaderMobileNo, required this.leaderUsername});




  @override
  State<MeetingDetailScreen> createState() => _MeetingDetailScreenState();
}

class _MeetingDetailScreenState extends State<MeetingDetailScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final AppCache cache = AppCache();
  String? selectedImage;

  // Define TextEditingControllers
  final TextEditingController meetingdateController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController totalParticipantsController = TextEditingController();
  final TextEditingController totalDistributorsController = TextEditingController();
  final TextEditingController totalGuestsController = TextEditingController();
  final TextEditingController lastVisitController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  bool businessBuildingWorkshop = false;
  bool productTraining = false;
  bool ndop = false;
  bool ldp = false;
  bool paidTrainingByLeaders = false;
  bool highEndWorkshops = false;
  bool bop = false;
  bool isLoading = true;
  bool noDataFound = false;
  @override
  void dispose() {
    meetingdateController.dispose();
    locationController.dispose();
    totalParticipantsController.dispose();
    totalDistributorsController.dispose();
    totalGuestsController.dispose();
    lastVisitController.dispose();
    addressController.dispose();
    timeController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<DistributorProvider>().fetchMeetingViewTable();
      try {
        await context.read<DistributorProvider>().fetchMeetingViewTable();
        var provider = context.read<DistributorProvider>();
        if (provider.meetingViewModel == null ||
            provider.meetingViewModel.isEmpty) {
          setState(() {
            noDataFound = true; // No data was found
          });
        }
      } catch (e) {
        noDataFound = true;
      } finally {
        setState(() {
          isLoading = false; // Stop showing the loader after fetching data
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<DistributorProvider>(context);
    var data = provider.meetingViewModel;
    return Scaffold(
      body: Container(
        margin: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.verticalSpacing(mul: 3),

                /// Meeting Date Picker
                PickTimeWidget(
                  title: 'Meeting Date*',
                  onPickedDate: (date) {
                    setState(() {
                      meetingdateController.text
                      = DateFormat('yyyy-MM-dd').
                      format(date);
                    });
                  },
                  isPreviousDate: true,
                  isFutureDate: false,
                  initialValue: DateTime.now(),
                ),

                AppTheme.verticalSpacing(),

                /// Meeting Time Dropdown
                CustomDropDownButton(
                  items: ['--Select Time--', '12.00 AM', '12.30 AM', '01.00 AM', '01.30 AM', '02.00 AM', '02.30 AM',
                    '03.00 AM', '03.30 AM', '04.00 AM', '04.30 AM', '05.00 AM', '05.30 AM', '06.00 AM', '06.30 AM',
                    '07.00 AM', '07.30 AM', '08.00 AM', '08.30 AM', '09.00 AM', '09.30 AM', '10.00 AM', '10.30 AM',
                    '11.00 AM', '11.30 AM', '12.00 PM', '12.30 PM', '01.00 PM', '01.30 PM', '02.00 PM', '02.30 PM',
                    '03.00 PM', '03.30 PM', '04.00 PM', '04.30 PM', '05.00 PM', '05.30 PM', '06.00 PM', '06.30 PM',
                    '07.00 PM', '07.30 PM', '08.00 PM', '08.30 PM', '09.00 PM', '09.30 PM', '10.00 PM', '10.30 PM',
                    '11.00 PM', '11.30 PM'],
                  label: 'Meeting Time',
                  onSelect: (val) {
                    timeController.text = val;
                  },
                ),

                AppTheme.verticalSpacing(),

                /// Location
                CustomTextFormField(
                  hintText: 'Location/City*',
                  controller: locationController,
                  onChanged: (val) {},
                  validator: (val) {
                    if (val!.isEmpty) return 'Enter value';
                    return null;
                  },
                ),

                AppTheme.verticalSpacing(),

                /// Total Participants
                CustomTextFormField(
                  hintText: 'Total Participants*',
                  controller: totalParticipantsController,
                  onChanged: (val) {},
                  validator: (val) {
                    if (val!.isEmpty) return 'Enter value';
                    return null;
                  },
                ),

                AppTheme.verticalSpacing(),

                /// Total Distributors
                CustomTextFormField(
                  hintText: 'Total Distributor*',
                  controller: totalDistributorsController,
                  onChanged: (val) {},
                  validator: (val) {
                    if (val!.isEmpty) return 'Enter value';
                    return null;
                  },
                ),

                AppTheme.verticalSpacing(),

                /// Total Guests
                CustomTextFormField(
                  hintText: 'Total Guest*',
                  controller: totalGuestsController,
                  onChanged: (val) {},
                  validator: (val) {
                    if (val!.isEmpty) return 'Enter value';
                    return null;
                  },
                ),

                AppTheme.verticalSpacing(),

                /// Last Visit to City
                CustomTextFormField(
                  hintText: 'When you last visited this city*',
                  controller: lastVisitController,
                  onChanged: (val) {},
                  validator: (val) {
                    if (val!.isEmpty) return 'Enter value';
                    return null;
                  },
                ),

                AppTheme.verticalSpacing(),

                /// Address
                Container(
                  height: 100,
                  child: CustomTextFormField(
                    hintText: 'Address*',
                    maxline: 3,
                    controller: addressController,
                    onChanged: (val) {},
                    validator: (val) {
                      if (val!.isEmpty) return 'Enter value';
                      return null;
                    },
                  ),
                ),

                AppTheme.verticalSpacing(),
                Text("Please Tick*", style: TextStyle(fontSize: 16, color: Color(0xFF8189B0))),

                Row(
                  children: [
                    Checkbox(
                      checkColor: Colors.white,
                      fillColor: MaterialStateProperty.all(Colors.grey),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(side: BorderSide.none),
                      value: businessBuildingWorkshop,
                      onChanged: (bool? value) {
                        setState(() {
                          businessBuildingWorkshop = value!;
                        });
                      },
                    ),
                    Text('Business Building Workshop'),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      checkColor: Colors.white,
                      fillColor: MaterialStateProperty.all(Colors.grey),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(side: BorderSide.none),
                      value: productTraining,
                      onChanged: (bool? value) {
                        setState(() {
                          productTraining = value!;
                        });
                      },
                    ),
                    Text('Product Training'),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      checkColor: Colors.white,
                      fillColor: MaterialStateProperty.all(Colors.grey),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(side: BorderSide.none),
                      value: ndop,
                      onChanged: (bool? value) {
                        setState(() {
                          ndop = value!;
                        });
                      },
                    ),
                    Text('NDOP'),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      checkColor: Colors.white,
                      fillColor: MaterialStateProperty.all(Colors.grey),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(side: BorderSide.none),
                      value: ldp,
                      onChanged: (bool? value) {
                        setState(() {
                          ldp = value!;
                        });
                      },
                    ),
                    Text('LDP (Leader Specific)'),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      checkColor: Colors.white,
                      fillColor: MaterialStateProperty.all(Colors.grey),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(side: BorderSide.none),
                      value: paidTrainingByLeaders,
                      onChanged: (bool? value) {
                        setState(() {
                          paidTrainingByLeaders = value!;
                        });
                      },
                    ),
                    Text('Paid Training by Leaders'),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      checkColor: Colors.white,
                      fillColor: MaterialStateProperty.all(Colors.grey),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(side: BorderSide.none),
                      value: highEndWorkshops,
                      onChanged: (bool? value) {
                        setState(() {
                          highEndWorkshops = value!;
                        });
                      },
                    ),
                    Text('High End Workshops'),
                  ],
                ),
                Row(
                  children: [
                    Checkbox(
                      checkColor: Colors.white,
                      fillColor: MaterialStateProperty.all(Colors.grey),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(side: BorderSide.none),
                      value: bop,
                      onChanged: (bool? value) {
                        setState(() {
                          bop = value!;
                        });
                      },
                    ),
                    Text('BOP'),
                  ],
                ),

                AppTheme.verticalSpacing(),
                Text("Upload Meeting Image*", style: TextStyle(fontSize: 16, color: Color(0xFF8189B0))),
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

                /// Submit Button
                CustomElevatedBtn(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;

                    // Retrieve userId
                    var userId = await cache.getUserId();
                    if (userId == null || userId.isEmpty) {
                      ErrorUtils.showErrorSnackBar('User ID is not available.');
                      return;
                    }
                    int? distno = int.tryParse(userId.replaceAll(RegExp(r'[^0-9]'), ''));

                    if (distno == null) {
                      ErrorUtils.showErrorSnackBar('Invalid User ID format.');
                      return;
                    }
                    String mob = data[0].mobileNo.toString();
                    String baselocation = data[0].baseLocation.toString();
                    String totalActivatedId = data[0].totalActiveId.toString();
                    String lastMonthPayout = data[0].lastMonthPayout?.toStringAsFixed(1) ?? '';
                    String presentrank = data[0].presentRank.toString();
                    String formattedReqDate = data.isNotEmpty && data[0].reqDate != null
                        ? DateFormat('yyyy-MM-dd').format(data[0].reqDate!)
                        : '';
                    var selectedDate = meetingdateController.text.isEmpty
                        ? DateFormat('yyyy-MM-dd').format(DateTime.now()) // If no date selected, use current date
                        : meetingdateController.text;

                    // Update the checkbox values dynamically
                    var businessDevelopment = businessBuildingWorkshop ? "Yes" : "No";
                    var productTrainingValue = productTraining ? "Yes" : "No";
                    var BOPValue = bop ? "Yes" : "No";
                    var LDPValue = ldp ? "Yes" : "No";
                    var NDOPValue = ndop ? "Yes" : "No";
                    var paidTrainingValue = paidTrainingByLeaders ? "Yes" : "No";
                    var highEndWorkshopValue = highEndWorkshops ? "Yes" : "No";

                    // Send updated data
                    var res = await Provider.of<DistributorProvider>(context, listen: false)
                        .UpdateMeetingreqData(
                      distno: distno.toString(),
                      datereq: formattedReqDate,
                      presentrank: presentrank,
                      mobno: mob,
                      baseLocation: baselocation,
                      totalActiveId: totalActivatedId,
                      lastMonthPayout: lastMonthPayout,
                      leaderUsername: widget.leaderUsername,
                      leaderName: widget.leaderName,
                      leaderMobileNo: widget.leaderMobileNo,
                      tDate: selectedDate,
                      tTime: timeController.text,
                      tLocation: locationController.text,
                      tVenue: 'Venue',
                      totalExpected: totalParticipantsController.text,
                      totalDistributor: totalDistributorsController.text,
                      totalGuest: totalGuestsController.text,
                      lastVisitMonth: lastVisitController.text,
                      hallRent: "1000",   // Convert to integer
                      screenCharge: "200", // Convert to integer
                      soundSys: "300",     // Convert to integer
                      waterFacility: "100", // Convert to integer
                      totalAmount: "1600",
                      businessDevelopment: businessDevelopment,
                      productTraining: productTrainingValue,
                      BOP: BOPValue,
                      LDP: LDPValue,
                      NDOP: NDOPValue,
                      paidTraining: paidTrainingValue,
                      highEndWorkshop: highEndWorkshopValue,
                      imgList: [],
                    );
                    if (res.statusCode == 200) {
                      ErrorUtils.showSuccessSnackBar('Meeting Request From Submitted');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MenuBarScreen(),
                        ),
                      );
                    } else {
                      ErrorUtils.showErrorSnackBar('Failed to update data.');
                    }
                  },
                  text: 'Submit',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
