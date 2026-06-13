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

class NomineeDetailTabScreen extends StatefulWidget {
  final VoidCallback onNextTab;
  const NomineeDetailTabScreen({super.key, required this.onNextTab});

  @override
  State<NomineeDetailTabScreen> createState() => _NomineeDetailTabScreenState();
}

class _NomineeDetailTabScreenState extends State<NomineeDetailTabScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController stateController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  int selectedStateCode = 0; // To store the selected state code
  bool isLoading = false; // ✅ Track loading state

  @override
  void initState() {
    super.initState();
    context.read<LoginProvider>().getStateList().then((_) {
      var provider = context.read<LoginProvider>();
      var profile = provider.distributorUserProfile;
      int stateCode = int.tryParse(profile!.stateCode) ?? 0;
      selectedStateCode = stateCode;

      stateController.text = profile?.nomineeStateName ?? "";
      districtController.text = profile?.distName ?? "";

      if (profile?.nomineeStateName != null) {
        var state = provider.stateList.firstWhere(
          (e) => e.stateName == profile!.nomineeStateName,
          orElse: () => StateModel(stateCode: 0, stateName: ''),
        );
        if (state.stateCode != 0) {
          context
              .read<LoginProvider>()
              .getDistrictList(stateCode: state.stateCode);
        }
      }
    });
  }

  bool isFormValid() {
    var profile = context.read<LoginProvider>().distributorUserProfile;

    return (profile?.stateName ?? "").isNotEmpty && selectedStateCode != 0;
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
                  hintText: 'Nominee Name*',
                  onChanged: (val) {
                    provider.distributorUserProfile?.nomineeName = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    // if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(val)) {
                    //   return 'Please enter a valid name';
                    // }
                    return null;
                  },
                  value: profile?.nomineeName ?? "",
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Nominee Relation*',
                  onChanged: (val) {
                    provider.distributorUserProfile?.nomineeRelation = val;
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
                  value: profile?.nomineeRelation ?? "",
                ),
                AppTheme.verticalSpacing(),
                PickTimeWidget(
                  title: 'Nominee DOB*',
                  onPickedDate: (date) {
                    profile.nomineeDob = DateFormat("dd/MM/yyyy").format(date);
                    setState(() {});
                  },
                  isPreviousDate: true,
                  isFutureDate: false,
                  initialValue: profile!.nomineeDob.isEmpty
                      ? DateTime.now()
                      : DateFormat("dd/MM/yyyy").parse(profile!.nomineeDob),
                ),
                AppTheme.verticalSpacing(),
                // DropDownSearch(
                //   enable: true,
                //   label: 'Country*',
                //   textController: TextEditingController(
                //       text: profile.nomineeCountryName), // Set initial value
                //   items: ['India'], // Only "India" without space
                //   onSelect: (val) {
                //     profile.nomineeCountryName = val; // Save selection
                //   },
                //   validator: (val) {
                //     if (val == null || val.isEmpty || selectedStateCode == 0) {
                //       return 'Please select a valid country';
                //     }
                //     return null;
                //   },
                // ),
                AppTheme.verticalSpacing(),
                DropDownSearch(
                  enable: true,
                  label: "State*",
                  textController: stateController,
                  items: states.map((e) => e.stateName).toList(),
                  onSelect: (val) async {
                    provider.currentState = val;

                    var state = provider.stateList.firstWhere(
                        (e) => e.stateName == val,
                        orElse: () => StateModel(stateCode: 0, stateName: ''));

                    provider.distributorUserProfile?.nomineeStateName = val;
                    selectedStateCode = state.stateCode;

                    if (state.stateCode != 0) {
                      await context
                          .read<LoginProvider>()
                          .getDistrictList(stateCode: state.stateCode);
                    }

                    districtController.text = "";

                    stateController.text = val;
                    validateAndSetState();
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty || selectedStateCode == 0) {
                      return 'Please select a valid state';
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'City*',
                  onChanged: (val) {
                    provider.distributorUserProfile?.nomineeCity = val;
                    setState(() {});
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    // if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(val)) {
                    //   return 'Please enter a valid city name';
                    // }
                    return null;
                  },
                  value: profile.nomineeCity ?? "",
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Address*',
                  onChanged: (val) {
                    provider.distributorUserProfile?.nomineeAddress = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please Enter Address';
                    }

                    return null;
                  },
                  value: profile?.nomineeAddress ?? "",
                ),
                AppTheme.verticalSpacing(mul: 3),
                CustomElevatedBtn(
                  onPressed: isLoading || !isFormValid()
                      ? null
                      : () async {
                          if (!formKey.currentState!.validate()) return;
                          if (profile.nomineeStateName.isEmpty) {
                            ErrorUtils.showErrorSnackBar(
                                'Please select a state');
                          }
                          if (profile.nomineeDob.isEmpty) {
                            profile.nomineeDob =
                                DateFormat("dd/MM/yyyy").format(DateTime.now());
                          }

                          setState(() {
                            isLoading = true;
                          });

                          int countryCode =
                              int.tryParse(profile.nomineeCountryCode) ?? 0;

                          var res = await provider.updateDisNomineeProfile(
                            nomineeAddress: profile.nomineeAddress,
                            nomineeStateCode: selectedStateCode ?? 0,
                            nomineeCity: profile.nomineeCity,
                            nomineeCountryCode: countryCode,
                            nomineeDob: profile.nomineeDob,
                            nomineeName: profile.nomineeName,
                            nomineeRelation: profile.nomineeRelation,
                          );

                          if (res != 200) {
                            ErrorUtils.showSuccessSnackBar('Nominee updated');
                          } else {
                            ErrorUtils.showErrorSnackBar(
                                'Failed to Nominee update profile. Please try again.');
                          }
                          setState(() {
                            isLoading = false;
                          });
                          // widget.onNextTab();
                        },
                  text: isLoading ? 'Please Wait...' : 'UPDATE NOMINEE',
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
                ?  Center(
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
