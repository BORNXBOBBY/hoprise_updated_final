import 'dart:math';

import 'package:hoprise/model/address_model.dart';
import 'package:hoprise/providers/loginProvider.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/screens/noData_screen.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:hoprise/widgets/textfield.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/assets.dart';
import '../../model/user_model.dart';
import '../../widgets/error_utils.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({required this.isShowAppBar, super.key});

  final bool isShowAppBar;

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        await context.read<ShoppingProvider>().getAllAddress();
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var address = provider.addressModel;
    return Scaffold(
      appBar: widget.isShowAppBar
          ? AppBar(
              title: const Text('Address'),
              actions: [
                IconButton(
                    onPressed: () {
                      context.pushNamed(AppPages.AddNewAddressScreen,
                          pathParameters: {
                            "edit": "add",
                            "model": ErrorUtils.convertJsonToBase64(
                                AddressModel().toJson())
                          });
                    },
                    icon: const Icon(Icons.add_circle_outline_rounded))
              ],
            )
          : null,
      body: address.isNotEmpty
          ? Container(
              margin: AppTheme.boxPadding / 2,
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: address.length,
                  itemBuilder: (context, index) {
                    var currentAddress = address[index];
                    return Container(
                      // padding: AppTheme.boxPadding,
                      margin: AppTheme.boxPadding / 2,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        boxShadow: [

                        ],
                      ),
                      child: Column(
                        children: [
                          Stack(children: [
                            ListTile(
                              contentPadding: const EdgeInsets.only(left: 10),
                              // crossAxisAlignment: CrossAxisAlignment.center,
                              // children: [
                              leading: Image.asset(
                                Assets.address,
                                height: 60,
                              ),
                              // AppTheme.horizontalSpacing(),
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                // mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // SizedBox(height: 8.0),
                                  AppTheme.verticalSpacing(mul: 2),
                                  Row(
                                    children: [
                                      Text(currentAddress.name,
                                          style: context.textTheme.titleMedium),
                                      IconButton(
                                        onPressed: () {
                                          context.pushNamed(
                                              AppPages.AddNewAddressScreen,
                                              pathParameters: {
                                                "edit": "edit",
                                                "model": ErrorUtils
                                                    .convertJsonToBase64(
                                                        address[index].toJson())
                                              });
                                        },
                                        icon: const Icon(Icons.edit),
                                        iconSize: 20,
                                        padding: EdgeInsets.zero,
                                      )
                                    ],
                                  ),
                                  AppTheme.verticalSpacing(mul: 0.5),
                                  Text(currentAddress.address,
                                      textAlign: TextAlign.start,
                                      softWrap: true,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: context.textTheme.labelMedium
                                          ?.copyWith(
                                        color: Colors.grey,
                                        // overflow: TextOverflow.fade,
                                      )),
                                  AppTheme.verticalSpacing(mul: 0.5),
                                  Text(
                                    currentAddress.mobile,
                                    style: context.textTheme.titleSmall,
                                  ),
                                  AppTheme.verticalSpacing(),

                                ],
                              ),

                              trailing: IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () {
                                  provider
                                      .removeAddress(currentAddress.addressId);
                                },
                              ),
                              // ],
                            ),
                            if (provider.currentSelectedAddress ==
                                currentAddress)
                              Positioned(
                                top: 0,
                                left: 0,
                                child: Container(
                                  padding: AppTheme.boxPadding / 2,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Colors.green.shade500,
                                    shape: BoxShape.rectangle,

                                  ),
                                  height: 25,
                                  width: 70,
                                  child: Text(
                                    'Default',
                                    textAlign: TextAlign.center,
                                    style:
                                        context.textTheme.labelSmall?.copyWith(
                                      fontSize: 9,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                          ]),
                          if (provider.currentSelectedAddress != currentAddress)
                            Divider(
                              color: Colors.grey.shade200,
                            ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              provider.currentSelectedAddress == currentAddress
                                  ? SizedBox()
                                  : CustomOutlinedBtn(
                                      onPressed: () {
                                        provider.currentSelectedAddress =
                                            currentAddress;
                                        setState(() {});
                                      },
                                      text: 'Set as Default',
                                      isBigSize: false,
                                    ),
                            ],
                          ),
                          AppTheme.verticalSpacing(),
                        ],
                      ),
                    );
                  }),
            )
          : NoDataScreen(
              title: 'No address yet!',
              subtitle:
                  'No address yet. Please add address for your better experience...',
              onPressed: () {
                context
                    .pushNamed(AppPages.AddNewAddressScreen, pathParameters: {
                  "edit": "add",
                  "model":
                      ErrorUtils.convertJsonToBase64(AddressModel().toJson())
                });
              },
              buttonText: 'Add Address',
              image: Assets.noAddress,
            ),
    );
  }
}
//
// class AddNewAddressScreen extends StatefulWidget {
//   const AddNewAddressScreen({this.address, this.isEdit = false, super.key});
//
//   final AddressModel? address;
//   final bool isEdit;
//
//   @override
//   State<AddNewAddressScreen> createState() => _AddNewAddressScreenState();
// }
//
// class _AddNewAddressScreenState extends State<AddNewAddressScreen> {
//   final formKey = GlobalKey<FormState>();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//
//     WidgetsBinding.instance.addPostFrameCallback(
//       (timeStamp) async {
//         context.read<LoginProvider>().getStateList();
//         if (widget.address != null) {
//           stateCode = widget.address?.stateCode ?? 0;
//           name = widget.address?.name ?? '';
//           email = widget.address?.email ?? "";
//           mobile = "${widget.address?.mobile}";
//           pinCode = '${widget.address?.pincode}';
//           address = '${widget.address?.address}';
//           city = '${widget.address?.city}';
//           context.read<LoginProvider>().currentState =
//               '${widget.address?.stateName}';
//           context.read<LoginProvider>().currentDistrict =
//               '${widget.address?.distName}';
//           state = context
//               .read<LoginProvider>()
//               .stateList
//               .where((element) => element.stateName
//                   .contains(context.read<LoginProvider>().currentState))
//               .map((e) => e)
//               .toList();
//           districtList = context
//               .read<LoginProvider>()
//               .districtList
//               .where((element) => element.distName
//                   .contains(context.read<LoginProvider>().currentDistrict))
//               .map((e) => e)
//               .toList();
//
//           context.read<LoginProvider>().getDistrictList(stateCode: stateCode);
//         }
//       },
//     );
//     super.initState();
//   }
//
//   String name = "";
//   String mobile = "";
//   String email = "";
//   String address = "";
//   String city = "";
//   String pinCode = "";
//   List state = List.empty(growable: true);
//   List districtList = List.empty(growable: true);
//   int stateCode = 0;
//   int distCode = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<LoginProvider>(context);
//     var shopProvider = Provider.of<ShoppingProvider>(context);
//     var states = provider.stateList;
//     var district = provider.districtList;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Add Address'),
//       ),
//       body: SingleChildScrollView(
//         child: Container(
//           margin: AppTheme.boxPadding,
//           child: Form(
//             key: formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 CustomTextFormField(
//                   // key: widget.isEdit ? UniqueKey() : null,
//                   onChanged: (val) {
//                     name = val;
//                     setState(() {});
//                   },
//                   hintText: "Name",
//                   value: name,
//                   validator: (val) {
//                     if (val!.isEmpty) return 'Enter name';
//                     return null;
//                   },
//                   iconData: Icons.person_2_outlined,
//                 ),
//
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   // key: widget.isEdit ? UniqueKey() : null,
//                   onChanged: (val) {
//                     mobile = val;
//                     setState(() {});
//                   },
//                   hintText: "Mobile",
//                   value: mobile,
//                   inputType: TextInputType.number,
//                   length: 10,
//                   validator: (val) {
//                     if (val!.isEmpty) return 'Enter mobile';
//                     return null;
//                   },
//                   iconData: Icons.call,
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   // key: widget.isEdit ? UniqueKey() : null,
//                   onChanged: (val) {
//                     email = val;
//                     setState(() {});
//                   },
//                   hintText: "Email",
//                   value: email,
//                   validator: (val) {
//                     if (val!.isEmpty) return 'Enter email';
//                     return null;
//                   },
//                   iconData: Icons.email_outlined,
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   // key: widget.isEdit ? UniqueKey() : null,
//                   onChanged: (val) {
//                     address = val;
//                     setState(() {});
//                   },
//                   hintText: "Address",
//                   value: address,
//                   validator: (val) {
//                     if (val!.isEmpty) return 'Enter address';
//                     return null;
//                   },
//                   iconData: Icons.location_on_outlined,
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   // key: widget.isEdit ? UniqueKey() : null,
//                   onChanged: (val) {
//                     city = val;
//                     setState(() {});
//                   },
//                   hintText: "City",
//                   value: city,
//                   validator: (val) {
//                     if (val!.isEmpty) return 'Enter city';
//                     return null;
//                   },
//                   iconData: Icons.map_outlined,
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomTextFormField(
//                   // key: widget.isEdit ? UniqueKey() : null,
//                   onChanged: (val) {
//                     pinCode = val;
//                     setState(() {});
//                   },
//                   hintText: "Pin Code",
//                   value: pinCode,
//                   inputType: TextInputType.number,
//                   validator: (val) {
//                     if (val!.isEmpty) return 'Enter pinCode';
//                     return null;
//                   },
//                   iconData: Icons.pin_outlined,
//                 ),
//                 AppTheme.verticalSpacing(),
//                 CustomDropDownButton(
//                     items: states
//                         .map(
//                           (e) => e.stateName,
//                         )
//                         .toList(),
//                     label: "State Code",
//                     initialSelection: provider.currentState,
//                     onSelect: (val) async {
//                       provider.currentState = val;
//
//                       state = provider.stateList
//                           .where((element) =>
//                               element.stateName.contains(provider.currentState))
//                           .map((e) => e)
//                           .toList();
//                       stateCode = state.first.stateCode;
//                       print(state.first.stateCode);
//                       print(state.first.stateName);
//                       setState(() {});
//                       await context
//                           .read<LoginProvider>()
//                           .getDistrictList(stateCode: stateCode);
//                       if (kDebugMode) {
//                         print(val);
//                       }
//                     }),
//
//                 AppTheme.verticalSpacing(),
//                 CustomDropDownButton(
//                     // key: widget.isEdit ? UniqueKey() : null,
//                     initialSelection: provider.currentDistrict,
//                     items: district
//                         .map(
//                           (e) => e.distName,
//                         )
//                         .toList(),
//                     label: "District Code",
//                     onSelect: (val) {
//                       provider.currentDistrict = val;
//
//                       districtList = provider.districtList
//                           .where((element) => element.distName
//                               .contains(provider.currentDistrict))
//                           .map((e) => e)
//                           .toList();
//                       distCode = districtList.first.distCode.toInt();
//                       print(districtList.first.distCode);
//                       print(districtList.first.distName);
//                       setState(() {});
//                       if (kDebugMode) {
//                         print(val);
//                       }
//                     }),
//
//                 AppTheme.verticalSpacing(mul: 3),
//                 CustomElevatedBtn(
//                   onPressed: () async {
//                     if (!formKey.currentState!.validate()) return;
//
//                     widget.isEdit
//                         ? await shopProvider.updateAddress(
//                             name: name,
//                             mobile: mobile,
//                             address: address,
//                             city: city,
//                             distCode: distCode,
//                             email: email,
//                             pincode: pinCode,
//                             stateCode: stateCode,
//                             id: widget.address?.addressId ?? 0.0)
//                         : await shopProvider.addAddress(
//                             name: name,
//                             mobile: mobile,
//                             address: address,
//                             city: city,
//                             distCode: distCode,
//                             email: email,
//                             pincode: pinCode,
//                             stateCode: stateCode,
//                           );
//                     context.pop();
//                   },
//                   text: 'Save',
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



class AddNewAddressScreen extends StatefulWidget {
  const AddNewAddressScreen({this.address, this.isEdit = false, super.key});

  final AddressModel? address;
  final bool isEdit;

  @override
  State<AddNewAddressScreen> createState() => _AddNewAddressScreenState();
}

class _AddNewAddressScreenState extends State<AddNewAddressScreen> {
  final formKey = GlobalKey<FormState>();

  // Controllers for TextFormFields
  TextEditingController nameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController districtController = TextEditingController();

  int stateCode = 0;
  int distCode = 0;

  @override
  void initState() {
    super.initState();

    if (widget.address != null) {
      nameController.text = widget.address?.name ?? '';
      mobileController.text = "${widget.address?.mobile}";
      emailController.text = widget.address?.email ?? "";
      addressController.text = widget.address?.address ?? '';
      cityController.text = widget.address?.city ?? '';
      pinCodeController.text = '${widget.address?.pincode}';

      stateCode = widget.address?.stateCode ?? 0;
      distCode = widget.address?.distCode ?? 0;

      stateController.text = widget.address?.stateName ?? '';
      districtController.text = widget.address?.distName ?? '';

      WidgetsBinding.instance.addPostFrameCallback((_) async {
        var provider = context.read<LoginProvider>();
        await provider.getStateList();
        await provider.getDistrictList(stateCode: stateCode);
      });
    }
  }

  void validateAndSetState() {
    setState(() {});  // Force UI update for button disable
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var shopProvider = Provider.of<ShoppingProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Address'),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: AppTheme.boxPadding,
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomTextFormField(
                  controller: nameController,
                  hintText: "Name",
                  validator: (val) => val!.isEmpty ? 'Enter name' : null,
                  iconData: Icons.person_2_outlined,
                ),
                AppTheme.verticalSpacing(),

                CustomTextFormField(
                  controller: mobileController,
                  hintText: "Mobile",
                  inputType: TextInputType.number,
                  length: 10,
                  validator: (val) {
                    if (val == null || val.isEmpty) return 'Enter mobile';
                    if (val.length != 10) return 'Please enter a valid 10-digit mobile number';
                    return null;
                  },
                  iconData: Icons.call,
                ),
                AppTheme.verticalSpacing(),

                CustomTextFormField(
                  controller: emailController,
                  hintText: "Email",
                  validator: (val) {
                    if (val == null || val.isEmpty) return 'Enter email';
                    String pattern =
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$'; // Basic email pattern
                    RegExp regex = RegExp(pattern);
                    if (!regex.hasMatch(val)) return 'Enter valid email';
                    return null;
                  },
                  iconData: Icons.email_outlined,
                ),
                AppTheme.verticalSpacing(),

                CustomTextFormField(
                  controller: addressController,
                  hintText: "Address",
                  validator: (val) => val!.isEmpty ? 'Enter address' : null,
                  iconData: Icons.location_on_outlined,
                ),
                AppTheme.verticalSpacing(),

                CustomTextFormField(
                  controller: cityController,
                  hintText: "City",
                  validator: (val) => val!.isEmpty ? 'Enter city' : null,
                  iconData: Icons.map_outlined,
                ),
                AppTheme.verticalSpacing(),

                CustomTextFormField(
                  controller: pinCodeController,
                  hintText: "Pin Code",
                  inputType: TextInputType.number,
                  validator: (val) {
                    if (val == null || val.isEmpty) return 'Enter pinCode';
                    if (val.length != 6) return 'Please enter a valid 6-digit pincode';
                    return null;
                  },
                  iconData: Icons.pin_outlined,
                ),
                AppTheme.verticalSpacing(),

                // State Selection
                DropDownSearch(
                  enable: true,
                  label: "State*",
                  textController: stateController,
                  items: provider.stateList.map((e) => e.stateName).toList(),
                  onSelect: (val) async {
                    provider.currentState = val;

                    var selectedState = provider.stateList.firstWhere(
                          (e) => e.stateName == val,
                      orElse: () => StateModel(stateCode: 0, stateName: ''),
                    );

                    if (selectedState.stateCode != 0) {
                      setState(() {
                        stateCode = selectedState.stateCode;
                        stateController.text = val;
                      });

                      await provider.getDistrictList(stateCode: selectedState.stateCode);
                    } else {
                      setState(() {
                        stateCode = 0;
                        stateController.text = '';
                      });
                    }

                    districtController.text = "";
                    validateAndSetState();
                  },
                  validator: (val) => (val == null || val.isEmpty || stateCode == 0) ? 'Please select a valid state' : null,
                ),
                AppTheme.verticalSpacing(),

                // District Selection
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
                        distCode = selectedDistrict.distCode.toInt();
                        districtController.text = val;
                      });
                    } else {
                      setState(() {
                        distCode = 0;
                        districtController.text = '';
                      });
                    }
                    validateAndSetState();
                  },
                  validator: (val) => (val == null || val.isEmpty || distCode == 0) ? 'Please select a valid district' : null,
                ),
                AppTheme.verticalSpacing(mul: 3),

                // Save Button
                CustomElevatedBtn(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;

                    if (widget.isEdit) {
                      await shopProvider.updateAddress(
                        name: nameController.text,
                        mobile: mobileController.text,
                        address: addressController.text,
                        city: cityController.text,
                        distCode: distCode,
                        email: emailController.text,
                        pincode: pinCodeController.text,
                        stateCode: stateCode,
                        id: widget.address?.addressId ?? 0.0,
                      );
                    } else {
                      await shopProvider.addAddress(
                        name: nameController.text,
                        mobile: mobileController.text,
                        address: addressController.text,
                        city: cityController.text,
                        distCode: distCode,
                        email: emailController.text,
                        pincode: pinCodeController.text,
                        stateCode: stateCode,
                      );
                    }

                    context.pop();
                  },
                  text: 'Save',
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

