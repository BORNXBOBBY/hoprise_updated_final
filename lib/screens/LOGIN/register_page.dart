import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../model/user_model.dart';
import '../../providers/loginProvider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/button.dart';
import '../../widgets/date_picker.dart';
import '../../widgets/error_utils.dart';
import '../../widgets/textfield.dart';
import 'package:http/http.dart' as http;

import 'register_successful_screen.dart';

class RegisterScreen extends StatefulWidget {
  final String mobile;
  final String email;
  final String mentorid;
  final String introducername;
  final String sponsorid;
  final String sponsorname;
  final String Placement;

  const RegisterScreen({super.key, required this.mobile, required this.email, required this.mentorid, required this.introducername, required this.sponsorid, required this.sponsorname, required this.Placement});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  Future<String?> getLocalIpAddress() async {
    for (var interface in await NetworkInterface.list()) {
      for (var addr in interface.addresses) {
        if (addr.type == InternetAddressType.IPv4) {
          return addr.address;
        }
      }
    }
    return null;
  }

  Future<String?> getPublicIpAddress() async {
    try {
      final response = await http.get(Uri.parse('https://api64.ipify.org?format=json'));
      if (response.statusCode == 200) {
        return json.decode(response.body)['ip'];
      }
    } catch (e) {
      print("Error fetching IP: $e");
    }
    return null;
  }
  TextEditingController countrycontroller = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  String country = "India";
  int selectedStateCode = 0;
  int  selectdistrictCode = 0;
  bool isLoading = false;
  bool isChecked = false;
  bool isCheckedValid = true;
  final TextEditingController dobdateController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  List districtList = List.empty(growable: true);


  @override
  void initState() {
    super.initState();
    context.read<LoginProvider>().getStateList().then((_) {
      var provider = context.read<LoginProvider>();
      // var profile = provider.distributorUserProfile;

      // State & District Codes


      // isEditable = profile?.idStatus != 'Green';




    });
  }

  void validateAndSetState() {
    setState(() {});  // Force UI update for button disable
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var districts = provider.districtList;
    var states = provider.stateList;
    return Scaffold(
      appBar:
      AppBar(title: const Text('Register')),
      body: Container(
        margin: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Name*',
                  controller: nameController,
                  onChanged: (val) {
                    // provider.distributorUserProfile?.distName = val;
                  },
                  enabled: true,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  // value: profile?.distname ?? "",
                ),

                AppTheme.verticalSpacing(),
                PickTimeWidget(
                  title: 'DOB*',
                  onPickedDate: (date) {
                    final today = DateTime.now();
                    final age = today.year - date.year;
                    if (age < 18) {
                      ErrorUtils.showErrorSnackBar('You must be at least 18 years old.');
                      return;
                    }
                    dobdateController.text = DateFormat('yyyy-MM-dd').format(date);
                  },
                  isPreviousDate: true,
                  isFutureDate: false,
                  initialValue: DateTime.now(),

                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Mobile Number*',
                  length: 10,
                  onChanged: (val) {

                    setState(() {});
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  enabled: false,
                  value: widget.mobile,
                  inputType: TextInputType.number,
                ),

                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  enabled: false,
                  hintText: 'Email*',
                  onChanged: (val) {
                    // provider.distributorUserProfile?.email = val;
                    setState(() {});
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: widget.email,
                  inputType: TextInputType.emailAddress,
                ),
                AppTheme.verticalSpacing(),
                // CustomTextFormField(
                //   hintText: 'Country*',
                //   length: 10,
                //   onChanged: (val) {
                //
                //     setState(() {});
                //   },
                //   enabled: false,
                //   value: country,
                //
                // ),

                AppTheme.verticalSpacing(),
                // State Selection with auto pre-selection
                DropDownSearch(
                  enable: true,
                  label: "State*",
                  textController: stateController,
                  items: states.map((e) => e.stateName).toList(),
                  onSelect: (val) async {
                    provider.currentState = val;

                    var state = provider.stateList.firstWhere(
                          (e) => e.stateName == val,
                      orElse: () => StateModel(stateCode: 0, stateName: ''),
                    );

                    if (state.stateCode != 0) {
                      print("🟢 Fetching districts for selected StateCode: ${state.stateCode}");

                      // ✅ Dynamically update selected stateCode
                      setState(() {
                        selectedStateCode = state.stateCode;
                      });

                      await provider.getDistrictList(stateCode: state.stateCode);
                    } else {
                      print("❌ Invalid State Selected: $val");
                    }

                    // ✅ District field reset
                    districtController.text = "";
                    validateAndSetState();
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty || selectdistrictCode == 0) {
                      return 'Please select a valid state';
                    }
                    return null;
                  },

                ),


                AppTheme.verticalSpacing(),


                DropDownSearch(
                  enable: true,
                  label: "District*",
                  textController: districtController,
                  items: provider.districtList.map((e) => e.distName).toList(),
                  onSelect: (val) {
                    var selectedDistrict = provider.districtList.firstWhere(
                          (e) => e.distName == val,
                      orElse: () => DistrictModel(distCode: 0, distName: ''),
                    );

                    if (selectedDistrict.distCode != 0) {
                      setState(() {
                        selectdistrictCode = selectedDistrict.distCode.toInt();
                        provider.distributorUserProfile?.distCode = selectedDistrict.distCode.toString();
                        provider.distributorUserProfile?.distName = selectedDistrict.distName;
                      });
                      print("🟢 District Selected: ${selectedDistrict.distName} (${selectedDistrict.distCode})");
                    } else {
                      setState(() {
                        selectdistrictCode = 0; // ✅ Ensure invalid district is not allowed
                      });
                    }
                    validateAndSetState();
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty || selectdistrictCode == 0) {
                      return 'Please select a valid district';
                    }
                    return null;
                  },

                ),


                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  controller:cityController,
                  hintText: 'City*',
                  onChanged: (val) {

                    setState(() {});
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }

                    return null;
                  },

                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  inputType: TextInputType.number,
                  hintText: 'Pincode*',
                  controller: pincodeController,
                  onChanged: (val) {
                    setState(() {});
                  },
                  validator: (val) => val == null || val.length != 6 ? 'Pincode must be 6 digits' : null,
                ),


                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  controller: addressController,
                  hintText: 'Address*',
                  onChanged: (val) {
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please Enter Address';
                    }

                    return null;
                  },

                ),



                AppTheme.verticalSpacing(),
                // CustomTextFormField(
                //   enabled: false,
                //   hintText: 'Introducer ID*',
                //   value: widget.mentorid,
                //   onChanged: (val) {
                //   },
                //   validator: (val) {
                //     if (val!.isEmpty) {
                //       return 'Please Enter Introducer Id';
                //     }
                //
                //     return null;
                //   },
                //
                // ),
                //
                // AppTheme.verticalSpacing(),
                // CustomTextFormField(
                //   enabled: false,
                //   hintText: 'Introducer Name*',
                //   onChanged: (val) {
                //   },
                //   validator: (val) {
                //     if (val!.isEmpty) {
                //       return 'Please Enter Introducer Name';
                //     }
                //
                //     return null;
                //   },
                //   value: widget.introducername,
                // ),

                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  enabled: false,
                  hintText: 'Placement*',
                  onChanged: (val) {
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Required Fill';
                    }

                    return null;
                  },
                  value: widget.Placement,
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  enabled: false,
                  hintText: 'Sponsor ID*',
                  onChanged: (val) {
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please Enter Sponsor Id';
                    }

                    return null;
                  },
                  value: widget.mentorid,
                ),


                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  enabled: false,
                  hintText: 'Sponsor Name*',
                  onChanged: (val) {
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please Enter Address';
                    }

                    return null;
                  },
                  value: widget.sponsorname,
                ),

                Row(
                  children: [
                    Checkbox(
                      checkColor: Colors.white,
                      value: isChecked,
                      side: BorderSide.none,
                      shape: const RoundedRectangleBorder(side: BorderSide.none),
                      fillColor: MaterialStateProperty.all(Colors.grey),
                      onChanged: (value) {
                        setState(() {
                          isChecked = value!;
                          isCheckedValid = true;
                        });
                      },
                    ),
                    const Text("I've read and accept all the policy"),
                  ],
                ),

                // Show error message if checkbox is not checked
                if (!isCheckedValid)
                  const Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Please accept the policy to continue',
                        style: TextStyle(color: Colors.red, fontSize: 13),
                      ),
                    ),
                  ),



                AppTheme.verticalSpacing(mul: 3),
                CustomElevatedBtn(
                  onPressed: () async {

                    if (!formKey.currentState!.validate()) {
                      setState(() { isLoading = false; });
                      return;
                    }

                    String? ipAddress = await getPublicIpAddress();
                    if (!isChecked) {
                      setState(() {
                        isCheckedValid = false;
                        isLoading = false;
                      });
                      return;
                    }

                    if (dobdateController.text.isEmpty) {
                      ErrorUtils.showErrorSnackBar('Please select your Date of Birth.');
                      return;
                    }

                    var res = await Provider.of<LoginProvider>(context, listen: false).UpdateRegisterData(
                      name: nameController.text,
                      address: addressController.text,
                      city: cityController.text,
                      distCode: selectdistrictCode,
                      dob: dobdateController.text,
                      email: widget.email,
                      ipAddress: ipAddress.toString(),
                      mentorshipId: widget.sponsorid,
                      mobile: widget.mobile,
                      pincode: pincodeController.text,
                      placement: widget.Placement,
                      sponsorId: widget.sponsorid,
                      stateCode: selectedStateCode,
                    );

                    setState(() { isLoading = false; });
                    ErrorUtils.showSuccessSnackBar('Please Wait');
                    await Future.delayed(Duration(seconds: 1));
                    if (res.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegistrationSuccessScreen(responseData: res),
                        ),
                      );
                    } else {
                      ErrorUtils.showErrorSnackBar('Failed to update profile. Please try again.');
                    }
                  },
                  text: 'REGISTER',
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}



class DropDownSearch extends StatefulWidget {
  const DropDownSearch({
    super.key,
    required this.label,
    required this.textController,
    required this.items,
    required this.onSelect,
    required this.enable,
    this.validator, // ✅ Validator parameter added
  });

  final String label;
  final TextEditingController? textController;
  final List<String> items;
  final ValueChanged<String> onSelect;
  final bool enable;
  final String? Function(String?)? validator; // ✅ Validator function added

  @override
  State<DropDownSearch> createState() => _DropDownSearchState();
}

class _DropDownSearchState extends State<DropDownSearch> {
  bool _isTapped = false;
  List<String> _filteredList = [];
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _filteredList = widget.items;
    _focusNode = FocusNode();

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        setState(() {
          _isTapped = false;
        });
      }
    });
  }

  @override
  void didUpdateWidget(DropDownSearch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.items != oldWidget.items) {
      setState(() {
        _filteredList = widget.items;
      });
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.textController,
          focusNode: _focusNode,
          onChanged: (val) {
            setState(() {
              _filteredList = widget.items
                  .where((element) => element.toLowerCase().contains(val.toLowerCase()))
                  .toList();
            });
          },
          style: const TextStyle(color: Colors.black, fontSize: 16.0),
          onTap: () {
            setState(() {
              _isTapped = true;
            });
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red), // ✅ Error border
            ),
            contentPadding: const EdgeInsets.only(bottom: 10, left: 10),
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(12),
            ),
            labelText: widget.label,
            labelStyle: const TextStyle(color: Color(0xFF8189B0)),
            enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
            ),
            suffixIcon: const Icon(Icons.arrow_drop_down, size: 20),
            suffixIconColor: const Color(0xFF8189B0),
            isDense: true,
            enabled: widget.enable,
          ),
          validator: widget.validator, // ✅ Use validator function
        ),
        if (_isTapped)
          Container(
            height: 200.0,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: _filteredList.isEmpty
                ? const Center(
              child: Text(
                'No data found',
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),
            )
                : ListView.builder(
              itemCount: _filteredList.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    setState(() {
                      _isTapped = false;
                      widget.textController!.text = _filteredList[index];
                    });
                    widget.onSelect(_filteredList[index]);
                    _focusNode.unfocus();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      _filteredList[index],
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}