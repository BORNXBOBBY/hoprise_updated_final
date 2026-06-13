import 'package:collection/collection.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../widgets/button.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/textfield.dart';

class BankDetailTabScreen extends StatefulWidget {
  const BankDetailTabScreen({super.key});

  @override
  State<BankDetailTabScreen> createState() => _BankDetailTabScreenState();
}

class _BankDetailTabScreenState extends State<BankDetailTabScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? selectedBankName;
  TextEditingController depositbanknameController = TextEditingController();
  TextEditingController fssaiController = TextEditingController();
  int? selectedBankCode;

  @override
  void initState() {
    super.initState();

    final distributorProvider =
    Provider.of<DistributorProvider>(context, listen: false);
    distributorProvider.fetchBankName(userType: 'personal');

    var loginProvider = Provider.of<LoginProvider>(context, listen: false);
    var profile = loginProvider.distributorUserProfile;
    selectedBankName = profile?.bankName;
    if (selectedBankName != null) {
      depositbanknameController.text = selectedBankName!;
    }
  }

  void showToastMessages(Map<String, dynamic> modelState) {
    modelState.forEach((key, value) {
      if (value is List) {
        for (var message in value) {
          Fluttertoast.showToast(
            msg: message,
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 14.0,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var loginProvider = Provider.of<LoginProvider>(context);
    var profile = loginProvider.distributorUserProfile;
    selectedBankName = profile?.bankName;

    var distributorProvider = Provider.of<DistributorProvider>(context);
    var bankList = distributorProvider.bankList;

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
                DropDownSearch(
                  label: "Bank Name",
                  textController: depositbanknameController,
                  items: bankList.map((e) => e.bankName).toList(),
                  onSelect: (val) async {
                    distributorProvider.currentBank = val;
                    var bank = bankList.firstWhere((e) => e.bankName == val,
                        orElse: () => AllBankData(bankCode: 0, bankName: ''));
                    loginProvider.distributorUserProfile?.bankName = val;
                    setState(() {
                      selectedBankName = val;
                      selectedBankCode = bank?.bankCode;
                      depositbanknameController.text = val;
                    });
                    print("Selected Bank Name: $selectedBankName");
                    print(
                        "Deposit Bank Name Text: ${depositbanknameController.text}");
                  },
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  // key: UniqueKey(),
                  hintText: 'Branch Name*',
                  onChanged: (val) {
                    loginProvider.distributorUserProfile?.branchName = val;
                    setState(() {});
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: profile?.branchName ?? "",
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  // key: UniqueKey(),
                  hintText: 'Acc.Holder Name*',
                  onChanged: (val) {
                    loginProvider.distributorUserProfile?.acctHolderName = val;
                    setState(() {});
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: profile?.acctHolderName ?? "",
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  // key: UniqueKey(),
                  hintText: 'Bank Account No*',
                  onChanged: (val) {
                    loginProvider.distributorUserProfile?.acctNo = val;
                    setState(() {});
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: profile?.acctNo ?? "",
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  // key: UniqueKey(),
                  hintText: 'IFSC Code*',
                  onChanged: (val) {
                    loginProvider.distributorUserProfile?.ifscCode = val;
                    setState(() {});
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: profile?.ifscCode ?? "",
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  // key: UniqueKey(),
                  hintText: 'Pan No*',
                  onChanged: (val) {
                    loginProvider.distributorUserProfile?.panNo =
                        val.toUpperCase();
                    setState(() {});
                    print(val.toUpperCase());
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    final regex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');

                    if (!regex.hasMatch(val.toUpperCase())) {
                      return 'Please enter a valid PAN number';
                    }
                    return null;
                  },
                  value: profile?.panNo ?? "",
                ),
                // AppTheme.verticalSpacing(),
                // CustomTextFormField(
                //   controller: fssaiController,
                //   hintText: 'FSSAI No',
                //   onChanged: (val) {},
                //   validator: (val) {
                //     final regex = RegExp(r'^[A-Za-z0-9]+$');
                //
                //     return null;
                //   },
                //   // value: profile?.fssaiNo ?? "",
                // ),
                AppTheme.verticalSpacing(mul: 3),
                CustomElevatedBtn(
                  onPressed: profile?.kycStatus == "Verified"
                      ? null
                      : () async {
                    if (!formKey.currentState!.validate()) return;
                    try {
                      var res = await loginProvider.updateDisBankDetailProfile(
                        bankCode: selectedBankCode ?? 0,
                        bankName: depositbanknameController.text,
                        branchName: profile!.branchName,
                        acctHolderName: profile.acctHolderName,
                        acctNo: profile.acctNo,
                        ifscCode: profile.ifscCode,
                        panNo: profile.panNo,
                        fssaiNo: "0",
                      );

                      if (res == 200) {
                        ErrorUtils.showSuccessSnackBar('Update successful!');
                        await Future.delayed(Duration(seconds: 1));
                      } else {
                        ErrorUtils.showErrorSnackBar(
                            'Failed to update profile. Please try again.');
                      }
                    } catch (e) {
                      ErrorUtils.showErrorSnackBar('An error occurred: $e');
                    }
                  },
                  text: 'UPDATE BANK',
                  color: profile?.kycStatus == "Verified"
                      ? Colors.grey
                      : AppTheme.lightColorScheme.secondary,
                  isActive: profile?.kycStatus != "Verified",
                )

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
  });

  final String label;
  final TextEditingController? textController;
  final List<String> items;
  final ValueChanged<String> onSelect;

  @override
  State<DropDownSearch> createState() => _DropDownSearchState();
}

class _DropDownSearchState extends State<DropDownSearch> {
  bool _isTapped = false;
  List<String> _filteredList = [];

  @override
  void initState() {
    super.initState();
    _filteredList = widget.items;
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
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.textController,
          onChanged: (val) {
            setState(() {
              _filteredList = widget.items
                  .where((element) =>
                  element.toLowerCase().contains(val.toLowerCase()))
                  .toList();
            });
          },
          style: TextStyle(color: Colors.black, fontSize: 16.0),
          onTap: () => setState(() => _isTapped = true),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            errorStyle: const TextStyle(fontSize: 0.01),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.white),
            ),
            contentPadding: const EdgeInsets.only(bottom: 10, left: 10),
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(12),
            ),
            labelText: widget.label,
            labelStyle: TextStyle(color: Color(0xFF8189B0)),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
            ),
            suffixIcon: Icon(Icons.arrow_drop_down, size: 20),
            suffixIconColor: Color(0xFF8189B0),
            isDense: true,
          ),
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
                      widget.textController!.text = _filteredList[
                      index]; // Update the textController
                    });
                    widget.onSelect(_filteredList[index]);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      _filteredList[index],
                      style: TextStyle(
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