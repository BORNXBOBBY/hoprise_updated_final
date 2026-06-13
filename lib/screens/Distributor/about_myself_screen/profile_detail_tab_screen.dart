import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../model/user_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/date_picker.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/textfield.dart';

class ProfileDetailTabScreen extends StatefulWidget {
  final VoidCallback onNextTab;
  const ProfileDetailTabScreen({super.key, required this.onNextTab});

  @override
  State<ProfileDetailTabScreen> createState() => _ProfileDetailTabScreenState();
}

class _ProfileDetailTabScreenState extends State<ProfileDetailTabScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController stateController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  int selectedStateCode = 0;
  int selectdistrictCode = 0;


  TextEditingController districtcontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<LoginProvider>().getStateList().then((_) {
      var provider = context.read<LoginProvider>();
      var profile = provider.distributorUserProfile;

      int stateCode = int.tryParse(profile?.stateCode ?? "0") ?? 0;
      selectedStateCode = stateCode;
      int districtCode = int.tryParse(profile?.distCode ?? "0") ?? 0;
      selectdistrictCode = districtCode;

      stateController.text = profile?.stateName ?? "";
      districtController.text = profile?.distName ?? "";

      if (stateCode != 0) {
        print("🟢 Fetching districts dynamically for StateCode: $stateCode");
        context.read<LoginProvider>().getDistrictList(stateCode: stateCode);
      } else {
        print("❌ Invalid State Code: $stateCode");
      }
    });
  }

  bool isLoading = false;

  bool isFormValid() {
    var profile = context.read<LoginProvider>().distributorUserProfile;

    return (profile?.stateName ?? "").isNotEmpty &&
        selectedStateCode != 0 &&
        (profile?.distName ?? "").isNotEmpty &&
        selectdistrictCode != 0;
  }

  void validateAndSetState() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var profile = provider.distributorUserProfile;
    var states = provider.stateList;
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
                CustomTextFormField(
                  hintText: 'Name*',
                  onChanged: (val) {
                    provider.distributorUserProfile?.distname = val;
                  },
                  enabled: false,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: profile?.distname ?? "",
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Father/Husband*',
                  onChanged: (val) {
                    provider.distributorUserProfile?.fname = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    // if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(val)) {
                    //   return 'Please enter a valid relation';
                    // }
                    return null;
                  },
                  value: profile?.fname ?? "",
                ),
                AppTheme.verticalSpacing(),
                PickTimeWidget(
                  title: 'DOB*',
                  onPickedDate: (date) {
                    profile.dob = DateFormat("dd/MM/yyyy").format(date);
                    setState(() {});
                  },
                  isPreviousDate: true,
                  isFutureDate: false,
                  initialValue: profile!.dob.isEmpty
                      ? DateTime.now()
                      : DateFormat("dd/MM/yyyy").parse(profile!.dob),
                ),

                AppTheme.verticalSpacing(),
                CustomDropDownButton(
                  items: ['Male', 'Female'],
                  label: 'Gender*',
                  initialSelection: profile.gender,
                  onSelect: (val) {
                    setState(() {
                      provider.distributorUserProfile?.gender = val;
                    });
                  },
                ),
                // AppTheme.verticalSpacing(),
                // DropDownSearch(
                //   enable: true,
                //   label: 'Country*',
                //   textController:
                //   TextEditingController(text: profile.countryName),
                //   items: ['India'],
                //   onSelect: (val) {
                //     profile.countryName = val;
                //   },
                // ),
                AppTheme.verticalSpacing(),
                // State Selection with auto pre-selection
                DropDownSearch(
                  enable:profile?.idStatus == "Red" && profile?.kycStatus == "Unverifed",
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
                      print(
                          "🟢 Fetching districts for selected StateCode: ${state.stateCode}");

                      setState(() {
                        selectedStateCode = state.stateCode;
                      });

                      await provider.getDistrictList(
                          stateCode: state.stateCode);
                    } else {
                      print("❌ Invalid State Selected: $val");
                    }

                    // ✅ District field reset
                    districtController.text = "";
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
                        provider.distributorUserProfile?.distCode =
                            selectedDistrict.distCode.toString();
                        provider.distributorUserProfile?.distName =
                            selectedDistrict.distName;
                      });
                      print(
                          "🟢 District Selected: ${selectedDistrict.distName} (${selectedDistrict.distCode})");
                    } else {
                      setState(() {
                        selectdistrictCode = 0;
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
                  hintText: 'City*',
                  onChanged: (val) {
                    provider.distributorUserProfile?.city = val;
                    setState(() {});
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }

                    return null;
                  },
                  value: profile.city ?? "",
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Pincode*',
                  onChanged: (val) {
                    provider.distributorUserProfile?.pincode = val;
                    setState(() {});
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: profile?.pincode ?? "",
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Mobile Number*',
                  enabled: profile?.idStatus == "Red" && profile?.kycStatus == "Unverifed",
                  length: 10,
                  onChanged: (val) {
                    provider.distributorUserProfile?.mobile = val;
                    setState(() {});
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: profile?.mobile ?? "",
                  inputType: TextInputType.number,
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Email*',
                  enabled:profile?.idStatus == "Red" && profile?.kycStatus == "Unverifed",
                  onChanged: (val) {
                    provider.distributorUserProfile?.email = val;
                    setState(() {});
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: profile?.email ?? "",
                  inputType: TextInputType.emailAddress,
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Address*',
                  onChanged: (val) {
                    provider.distributorUserProfile?.address = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please Enter Address';
                    }

                    return null;
                  },
                  value: profile?.address ?? "",
                ),

                AppTheme.verticalSpacing(mul: 3),
                CustomElevatedBtn(
                  onPressed: isLoading || !isFormValid()
                      ? null
                      : () async {
                    if (!formKey.currentState!.validate()) return;

                    if (selectedStateCode == 0) {
                      ErrorUtils.showErrorSnackBar(
                          'Please select a valid state');
                      return;
                    }

                    if (selectdistrictCode == 0) {
                      ErrorUtils.showErrorSnackBar(
                          'Please select a valid district');
                      return;
                    }

                    setState(() {
                      isLoading = true;
                    });

                    var res = await provider.updateDisUserProfile(
                      address: profile.address,
                      statecode: selectedStateCode,
                      city: profile.city,
                      countrycode: int.tryParse(profile.countryCode) ?? 0,
                      dob: profile.dob,
                      name: profile.distname,
                      fatherName: profile.fname,
                      gender: profile.gender,
                      distcode: selectdistrictCode,
                      email: profile.email,
                      pincode: profile.pincode,
                      mobile: profile.mobile,
                    );

                    if (res != 200) {
                      ErrorUtils.showSuccessSnackBar(
                          'Update successful!');
                      await Future.delayed(Duration(seconds: 1));
                    } else {
                      ErrorUtils.showErrorSnackBar(
                          'Failed to update profile. Please try again.');
                    }

                    setState(() {
                      isLoading = false;
                    });
                    // widget.onNextTab();
                  },
                  text: isLoading ? 'Please Wait...' : 'UPDATE PROFILE',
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
    this.validator,
  });

  final String label;
  final TextEditingController? textController;
  final List<String> items;
  final ValueChanged<String> onSelect;
  final bool enable;
  final String? Function(String?)? validator;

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
                  .where((element) =>
                  element.toLowerCase().contains(val.toLowerCase()))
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
              borderSide: const BorderSide(color: Colors.red),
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
          validator: widget.validator,
        ),
        if (_isTapped)
          Container(
            height: 200.0,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: _filteredList.isEmpty
                ? Center(
              child: Image.asset('assets/no_Data.png'),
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
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w500),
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