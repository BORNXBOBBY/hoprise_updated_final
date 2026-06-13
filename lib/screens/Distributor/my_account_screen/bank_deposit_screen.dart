import 'dart:convert';
import 'dart:io';

import 'package:hoprise/widgets/date_utils.dart';
import 'package:hoprise/widgets/file_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/date_picker.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/textfield.dart';

import 'bank_deposit_table.dart';

class BankDepositScreen extends StatefulWidget {
  const BankDepositScreen({super.key});

  @override
  State<BankDepositScreen> createState() => _BankDepositScreenState();
}

class _BankDepositScreenState extends State<BankDepositScreen> {
  final formKey = GlobalKey<FormState>();

  // @override
  // void initState() {
  //   super.initState();
  //
  //   final distributorProvider =
  //   Provider.of<DistributorProvider>(context, listen: false);
  //
  //   distributorProvider.fetchPaymentMode().then((_) {
  //     if (distributorProvider.paymentModeList.isNotEmpty) {
  //       distributorProvider.currentpaymentMode;
  //     }
  //   });
  // }
  @override
  void initState() {
    super.initState();
    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);
    distributorProvider.fetchPaymentMode().then((_) {
      final currentMode = distributorProvider.currentpaymentMode;
      if (currentMode != null) {
        distributorProvider.fetchBankDepositViewTable(type: currentMode);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var distributorProvider = Provider.of<DistributorProvider>(context);
    var paymentModeList = distributorProvider.paymentModeList;

    return Scaffold(
        appBar: AppBar(
          title: const Text('PAYMENT MADE FORM'),
        ),
        body: Container(
          padding: AppTheme.boxPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // CustomDropDownButton(
              //   items: paymentModeList.map((e) => e.modeId).toList(),
              //   label: "Payment Mode",
              //   // Pre-select the first item if it's not selected already
              //   initialSelection: distributorProvider.currentpaymentMode ??
              //       paymentModeList.first.name,
              //   onSelect: (val) async {
              //     setState(() {
              //       distributorProvider.currentpaymentMode = val;
              //     });
              //     await context.read<DistributorProvider>().fetchBankDepositViewTable(type: val);
              //   },
              //
              // ),

              CustomDropDownButton(
                items: paymentModeList.map((e) => e.modeId).toList(),
                label: "Payment Mode",
                initialSelection: distributorProvider.currentpaymentMode ??
                    paymentModeList.first.modeId,
                onSelect: (val) async {
                  await distributorProvider.setPaymentMode(val);
                  await distributorProvider.fetchBankDepositViewTable(
                      type: val);
                },
              ),
              AppTheme.verticalSpacing(),
              if (distributorProvider.currentpaymentMode != null)
                Expanded(
                  child: _getSelectedScreen(
                      distributorProvider.currentpaymentMode),
                ),
            ],
          ),
        ));
  }

  Widget _getSelectedScreen(String selectedMode) {
    switch (selectedMode) {
      case "NEFT":
        return NEFTScreen(paymentMode: selectedMode);
      case "Cheque":
        return ChequeScreen(paymentMode: selectedMode);
      case "UPI":
        return UPIScreen(paymentMode: selectedMode);
      case "Others":
        return OthersConentScreen(paymentMode: selectedMode);
      case "Cash":
      default:
        return CashDepositScreen(paymentMode: selectedMode);
    }
  }
}

class CashDepositScreen extends StatefulWidget {
  final String paymentMode;

  const CashDepositScreen({super.key, required this.paymentMode});

  @override
  State<CashDepositScreen> createState() => _CashDepositScreenState();
}

class _CashDepositScreenState extends State<CashDepositScreen> {
  TextEditingController depositAmountController = TextEditingController();
  TextEditingController utrNoController = TextEditingController();
  TextEditingController depositDescriptionController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController depositdateController = TextEditingController();
  TextEditingController ifsccodeController = TextEditingController();
  TextEditingController depositbranchnameController = TextEditingController();
  TextEditingController depositbanknameController = TextEditingController();

  String? selectedBankName;
  String? selectedImage;
  int? selectedBankCode;
  int? selecteddepositCode;
  bool isLoading = false; // Loader state
  String? companyBankError;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);
    distributorProvider.fetchBankName(userType: 'company');

    distributorProvider.fetchBankName(userType: 'personal');

    var loginProvider = Provider.of<LoginProvider>(context, listen: false);
    var profile = loginProvider.distributorUserProfile;
    selectedBankName = profile?.bankName;
    depositdateController.text =
        DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    // var profile = loginProvider.bankDepositDetail;
    var distributorProvider = Provider.of<DistributorProvider>(context);
    var bankList = distributorProvider.bankList;

    var companyBankList = distributorProvider.companyBankList;
    return Scaffold(
        body: Container(
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTheme.verticalSpacing(),
              DropDownSearch(
                textController: depositbanknameController,
                label: "Deposit Bank Name",
                items: bankList.map((e) => e.bankName).toList(),
                onSelect: (val) async {
                  distributorProvider.currentBank = val;
                  var bank = bankList.firstWhere((e) => e.bankName == val,
                      orElse: () => AllBankData(
                          bankCode: 0, bankName: '') // Default to bankCode = 0
                      );
                  await context
                      .read<DistributorProvider>()
                      .fetchBankName(userType: 'personal');

                  if (bank.bankCode != 0) {
                    setState(() {
                      selecteddepositCode = bank.bankCode;
                    });

                    // Debugging: Print the selected bank and its code
                    print(
                        "Selected Bank: ${bank.bankName}, Bank Code: $selecteddepositCode");
                  } else {
                    setState(() {
                      selecteddepositCode =
                          null; // Reset if no bank is selected or invalid bank
                    });
                    print("No valid bank selected. Resetting bank code.");
                  }
                },
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return "Please select a Deposit Bank Name";
                  }
                  return null;
                },
              ),

              AppTheme.verticalSpacing(),
              CustomTextFormField(
                controller: depositbranchnameController,
                hintText: 'Deposit Branch Name*',
                onChanged: (val) {
                  print(val);
                },
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'Please enter the Deposit Branch Name';
                  }

                  return null;
                },
              ),
              AppTheme.verticalSpacing(),
              CustomTextFormField(
                controller: ifsccodeController,
                hintText: 'Deposit Branch IFSC Code*',
                onChanged: (val) {
                  print(val);
                },
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'Please enter IFSC code';
                  }
                  return null;
                },
              ),
              AppTheme.verticalSpacing(),
              PickTimeWidget(
                  title: 'Deposit Date (DD/MM/YYYY)',
                  onPickedDate: (date) {
                    setState(() {
                      depositdateController.text =
                          DateFormat('yyyy-MM-dd').format(date);
                    });
                  },
                  isPreviousDate: true,
                  isFutureDate: false,
                  initialValue: DateTime.now()),
              AppTheme.verticalSpacing(),
              CustomTextFormField(
                inputType: TextInputType.number,
                controller: depositAmountController,
                hintText: 'Deposit Amount - (By Member)*',
                onChanged: (val) {
                  print(val);
                },
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Enter Deposit Amount';
                  }

                  final parsedValue = double.tryParse(val);
                  if (parsedValue == null) {
                    return 'Enter a valid number';
                  }

                  if (parsedValue <= 0) {
                    return 'Amount must be greater than 0';
                  }

                  return null;
                },
              ),
              AppTheme.verticalSpacing(),

              CustomDropDownButton(
                items: companyBankList.map((e) => e.bankName).toList(),
                label: "Paid To Company Bank Name*",
                initialSelection: distributorProvider.currentCompanyBank,
                onSelect: (val) async {
                  distributorProvider.currentBank = val;
                  var bank = companyBankList.firstWhere(
                      (e) => e.bankName == val,
                      orElse: () => CompanyBankName(
                          bankCode: 0, bankName: '') // Default to bankCode = 0
                      );

                  await context
                      .read<DistributorProvider>()
                      .fetchBankName(userType: 'company');

                  if (bank.bankCode != 0) {
                    setState(() {
                      selectedBankCode = bank.bankCode;
                      companyBankError =
                          null; // Reset error when valid bank is selected
                    });

                    print(
                        "Selected Bank: ${bank.bankName}, Bank Code: $selectedBankCode");
                  } else {
                    setState(() {
                      selectedBankCode = null;
                      companyBankError =
                          "Please select a valid Company Bank"; // Set error message
                    });
                  }
                },
              ),
              companyBankError != null
                  ? Padding(
                      padding: const EdgeInsets.only(left: 10, top: 5),
                      child: Text(
                        companyBankError!,
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    )
                  : SizedBox(), // Hide error text if no error
              AppTheme.verticalSpacing(),
              CustomTextFormField(
                controller: utrNoController,
                hintText: 'UTR / Payment Ref. No*',
                onChanged: (val) {
                  print(val);
                },
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'Please enter the UTR number';
                  }
                  if (val.contains(RegExp(r'\s'))) {
                    return 'Please remove any extra spaces';
                  }

                  return null;
                },
              ),
              AppTheme.verticalSpacing(),
              ChooseFilePicker(
                title: 'Deposit Slip/Receipt/Screenshot',
                onFileSelected: (file) async {
                  FilePickerResult? result =
                      await FilePicker.platform.pickFiles();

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
              AppTheme.verticalSpacing(),
              Container(
                height: 100,
                child: CustomTextFormField(
                  controller: depositDescriptionController,
                  hintText: 'Deposit Descriptions',
                  // key: UniqueKey(),
                  // expand: true,
                  maxline: 3,
                  onChanged: (val) {
                    setState(() {});
                    print(val);
                  },
                ),
              ),
              AppTheme.verticalSpacing(mul: 3),

              CustomElevatedBtn(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) {
                    for (var controller in [
                      depositbanknameController,
                      depositAmountController,
                      utrNoController,
                    ]) {
                      if (controller.text.isEmpty) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Validation Error"),
                            content: Text(
                                "Please fill all required fields correctly."),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("OK"),
                              ),
                            ],
                          ),
                        );
                        return;
                      }
                    }
                    return;
                  }

                  if (selectedBankCode == null || selectedBankCode == 0) {
                    setState(() {
                      companyBankError = "Please select a Company Bank";
                    });

                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text("Validation Error"),
                        content: Text("Please select a valid Company Bank."),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text("OK"),
                          ),
                        ],
                      ),
                    );
                    return;
                  }

                  setState(() => isLoading = true);

                  var depositAmount =
                      int.tryParse(depositAmountController.text) ?? 0;
                  var selectedDate = depositdateController.text.isEmpty
                      ? DateFormat('dd/MM/yyyy').format(DateTime.now())
                      : depositdateController.text;

                  var res = await provider.updateBankDepositDetail(
                    paymentMode: widget.paymentMode,
                    depositeDate: selectedDate,
                    depositeAmount: depositAmount,
                    paidToCompanyBankCode: selectedBankCode?.toString() ?? '0',
                    utrNo: utrNoController.text,
                    decription: depositDescriptionController.text,
                    slipImgData: selectedImage ?? "",
                    depositeBankCode: selecteddepositCode?.toString() ?? '0',
                    depositeBranchIfscCode: ifsccodeController.text,
                    depositeBranchName: depositbranchnameController.text,
                  );

                  if (res.statusCode == 200) {
                    ErrorUtils.showSuccessSnackBar('Update successful!');
                    await Future.delayed(Duration(seconds: 1));
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            BankDepositTable(paymentmode: widget.paymentMode),
                      ),
                    );
                  } else {
                    ErrorUtils.showErrorSnackBar('Failed to update data.');
                  }

                  setState(() => isLoading = false);
                },
                text: 'Add Fund',
              ),
            ],
          ),
        ),
      ),
    ));
  }
}

class NEFTScreen extends StatefulWidget {
  final String paymentMode;

  const NEFTScreen({super.key, required this.paymentMode});

  @override
  State<NEFTScreen> createState() => _NEFTScreenState();
}

class _NEFTScreenState extends State<NEFTScreen> {
  TextEditingController depositAmountController = TextEditingController();
  TextEditingController utrNoController = TextEditingController();
  TextEditingController depositDescriptionController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController depositdateController = TextEditingController();
  TextEditingController depositbanknameController = TextEditingController();
  String? selectedBankName;
  String? selectedImage;
  int? selectedBankCode;
  int? selecteddepositCode;
  bool isLoading = false; // Loading state
  String? companyBankError;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);
    distributorProvider.fetchBankName(userType: 'personal');
    distributorProvider.fetchBankName(userType: 'company');

    var loginProvider = Provider.of<LoginProvider>(context, listen: false);
    var profile = loginProvider.distributorUserProfile;
    selectedBankName = profile?.bankName;

    depositdateController.text =
        DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var loginProvider = Provider.of<LoginProvider>(context);
    // var profile = loginProvider.bankDepositDetail;
    var distributorProvider = Provider.of<DistributorProvider>(context);
    var bankList = distributorProvider.bankList;

    var companyBankList = distributorProvider.companyBankList;
    return Scaffold(
      body: Container(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.verticalSpacing(),
                CustomDropDownButton(
                  items: companyBankList.map((e) => e.bankName).toList(),
                  label: "Paid To Company Bank Name*",
                  initialSelection: distributorProvider.currentCompanyBank,
                  onSelect: (val) async {
                    distributorProvider.currentBank = val;
                    var bank = companyBankList.firstWhere(
                        (e) => e.bankName == val,
                        orElse: () => CompanyBankName(
                            bankCode: 0,
                            bankName: '') // Default to bankCode = 0
                        );

                    await context
                        .read<DistributorProvider>()
                        .fetchBankName(userType: 'company');

                    if (bank.bankCode != 0) {
                      setState(() {
                        selectedBankCode = bank.bankCode;
                        companyBankError =
                            null; // Reset error when valid bank is selected
                      });

                      print(
                          "Selected Bank: ${bank.bankName}, Bank Code: $selectedBankCode");
                    } else {
                      setState(() {
                        selectedBankCode = null;
                        companyBankError =
                            "Please select a valid Company Bank"; // Set error message
                      });
                    }
                  },
                ),
                companyBankError != null
                    ? Padding(
                        padding: const EdgeInsets.only(left: 10, top: 5),
                        child: Text(
                          companyBankError!,
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      )
                    : SizedBox(), // Hide error text if no error

                AppTheme.verticalSpacing(),
                DropDownSearch(
                  textController: depositbanknameController,
                  label: "Deposit Bank Name",
                  // textController: depositbanknameController,
                  items: bankList.map((e) => e.bankName).toList(),
                  onSelect: (val) async {
                    distributorProvider.currentBank = val;
                    var bank = bankList.firstWhere((e) => e.bankName == val,
                        orElse: () => AllBankData(
                            bankCode: 0,
                            bankName: '') // Default to bankCode = 0
                        );
                    await context
                        .read<DistributorProvider>()
                        .fetchBankName(userType: 'personal');

                    if (bank.bankCode != 0) {
                      setState(() {
                        selecteddepositCode = bank.bankCode;
                      });

                      // Debugging: Print the selected bank and its code
                      print(
                          "Selected Bank: ${bank.bankName}, Bank Code: $selecteddepositCode");
                    } else {
                      setState(() {
                        selecteddepositCode =
                            null; // Reset if no bank is selected or invalid bank
                      });
                      print("No valid bank selected. Resetting bank code.");
                    }
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return "Please select a Deposit Bank Name";
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                PickTimeWidget(
                    title: 'Deposit Date (DD/MM/YYYY)',
                    onPickedDate: (date) {
                      setState(() {
                        depositdateController.text =
                            DateFormat('yyyy-MM-dd').format(date);
                      });
                    },
                    isPreviousDate: true,
                    isFutureDate: false,
                    initialValue: DateTime.now()),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  inputType: TextInputType.number,
                  controller: depositAmountController,
                  hintText: 'Deposit Amount - (By Member)*',
                  onChanged: (val) {
                    print(val);
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Enter Deposit Amount';
                    }

                    final parsedValue = double.tryParse(val);
                    if (parsedValue == null) {
                      return 'Enter a valid number';
                    }

                    if (parsedValue <= 0) {
                      return 'Amount must be greater than 0';
                    }

                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  controller: utrNoController,
                  hintText: 'UTR / Payment Ref. No*',
                  onChanged: (val) {
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please enter the UTR number';
                    }
                    if (val.contains(RegExp(r'\s'))) {
                      return 'Please remove any extra spaces';
                    }
                    if (val.contains(RegExp(r'[^a-zA-Z0-9]'))) {
                      return 'Please use only letters and numbers';
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                ChooseFilePicker(
                  title: 'Deposit Slip/Receipt/Screenshot',
                  onFileSelected: (file) async {
                    FilePickerResult? result =
                        await FilePicker.platform.pickFiles();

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
                AppTheme.verticalSpacing(),
                Container(
                  height: 100,
                  child: CustomTextFormField(
                    controller: depositDescriptionController,
                    hintText: 'Deposit Descriptions',
                    // key: UniqueKey(),
                    // expand: true,
                    maxline: 3,
                    onChanged: (val) {
                      setState(() {});
                      print(val);
                    },
                  ),
                ),
                AppTheme.verticalSpacing(mul: 3),
                CustomElevatedBtn(
                  onPressed: () async {
                    // Validate form fields
                    if (!formKey.currentState!.validate()) {
                      // If form validation fails, show an alert dialog with the first error
                      for (var element in [
                        depositbanknameController,
                        depositAmountController,
                        utrNoController
                      ]) {
                        if (element.text.isEmpty) {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text("Validation Error"),
                              content: Text(
                                  "Please fill all required fields correctly."),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text("OK"),
                                ),
                              ],
                            ),
                          );
                          return;
                        }
                      }
                      return;
                    }

                    // Check Company Bank validation
                    if (selectedBankCode == null || selectedBankCode == 0) {
                      setState(() {
                        companyBankError = "Please select a Company Bank";
                      });

                      // Show AlertBox for company bank selection
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Validation Error"),
                          content: Text("Please select a valid Company Bank."),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                      );
                      return;
                    }

                    setState(() {
                      isLoading = true;
                    });

                    var depositAmount =
                        int.tryParse(depositAmountController.text) ?? 0;
                    var selectedDate = depositdateController.text.isEmpty
                        ? DateFormat('dd/MM/yyyy').format(DateTime.now())
                        : depositdateController.text;

                    var res = await provider.updateBankDepositDetail(
                      paymentMode: widget.paymentMode,
                      depositeDate: selectedDate,
                      depositeAmount: depositAmount,
                      paidToCompanyBankCode:
                          selectedBankCode?.toString() ?? '0',
                      utrNo: utrNoController.text,
                      decription: depositDescriptionController.text,
                      slipImgData: selectedImage ?? "",
                      depositeBankCode: selecteddepositCode?.toString() ?? '0',
                      depositeBranchIfscCode: "",
                      depositeBranchName: "",
                    );

                    if (res.statusCode == 200) {
                      ErrorUtils.showSuccessSnackBar('Update successful!');
                      await Future.delayed(Duration(seconds: 1));
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BankDepositTable(
                            paymentmode: widget.paymentMode,
                          ),
                        ),
                      );
                    } else {
                      ErrorUtils.showErrorSnackBar('Failed to update data.');
                    }

                    setState(() {
                      isLoading = false;
                    });
                  },
                  text: 'Add Fund',
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ChequeScreen extends StatefulWidget {
  final String paymentMode;

  const ChequeScreen({super.key, required this.paymentMode});

  @override
  State<ChequeScreen> createState() => _ChequeScreenState();
}

class _ChequeScreenState extends State<ChequeScreen> {
  TextEditingController depositAmountController = TextEditingController();
  TextEditingController chequController = TextEditingController();
  TextEditingController utrNoController = TextEditingController();
  TextEditingController depositDescriptionController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController depositdateController = TextEditingController();
  TextEditingController depositbanknameController = TextEditingController();
  String? selectedBankName;
  String? selectedImage;
  int? selectedBankCode;
  int? selecteddepositCode;
  bool isLoading = false; // Loading state
  String? companyBankError;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);
    distributorProvider.fetchBankName(userType: 'personal');
    distributorProvider.fetchBankName(userType: 'company');
    var loginProvider = Provider.of<LoginProvider>(context, listen: false);
    var profile = loginProvider.distributorUserProfile;
    selectedBankName = profile?.bankName;
    depositdateController.text =
        DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var loginProvider = Provider.of<LoginProvider>(context);
    // var profile = loginProvider.bankDepositDetail;
    var distributorProvider = Provider.of<DistributorProvider>(context);
    var bankList = distributorProvider.bankList;

    var companyBankList = distributorProvider.companyBankList;
    return Scaffold(
      body: Container(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.verticalSpacing(),

                CustomDropDownButton(
                  items: companyBankList.map((e) => e.bankName).toList(),
                  label: "Paid To Company Bank Name*",
                  initialSelection: distributorProvider.currentCompanyBank,
                  onSelect: (val) async {
                    distributorProvider.currentBank = val;
                    var bank = companyBankList.firstWhere(
                        (e) => e.bankName == val,
                        orElse: () => CompanyBankName(
                            bankCode: 0,
                            bankName: '') // Default to bankCode = 0
                        );

                    await context
                        .read<DistributorProvider>()
                        .fetchBankName(userType: 'company');

                    if (bank.bankCode != 0) {
                      setState(() {
                        selectedBankCode = bank.bankCode;
                        companyBankError =
                            null; // Reset error when valid bank is selected
                      });

                      print(
                          "Selected Bank: ${bank.bankName}, Bank Code: $selectedBankCode");
                    } else {
                      setState(() {
                        selectedBankCode = null;
                        companyBankError =
                            "Please select a valid Company Bank"; // Set error message
                      });
                    }
                  },
                ),
                companyBankError != null
                    ? Padding(
                        padding: const EdgeInsets.only(left: 10, top: 5),
                        child: Text(
                          companyBankError!,
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      )
                    : SizedBox(), // Hide error text if no error
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  inputType: TextInputType.number,
                  controller: depositAmountController,
                  hintText: 'Deposit Amount - (By Member)*',
                  onChanged: (val) {
                    print(val);
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Enter Deposit Amount';
                    }

                    final parsedValue = double.tryParse(val);
                    if (parsedValue == null) {
                      return 'Enter a valid number';
                    }

                    if (parsedValue <= 0) {
                      return 'Amount must be greater than 0';
                    }

                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  inputType: TextInputType.number,
                  controller: chequController,
                  hintText: 'Cheque No *',
                  onChanged: (val) {
                    print(val);
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Enter Deposit Amount';
                    }

                    final parsedValue = double.tryParse(val);
                    if (parsedValue == null) {
                      return 'Enter a valid number';
                    }

                    if (parsedValue <= 0) {
                      return 'Amount must be greater than 0';
                    }

                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                DropDownSearch(
                  textController: depositbanknameController,
                  label: "Cheque of Bank Name *",
                  // textController: depositbanknameController,
                  items: bankList.map((e) => e.bankName).toList(),
                  onSelect: (val) async {
                    distributorProvider.currentBank = val;
                    var bank = bankList.firstWhere((e) => e.bankName == val,
                        orElse: () => AllBankData(
                            bankCode: 0,
                            bankName: '') // Default to bankCode = 0
                        );
                    await context
                        .read<DistributorProvider>()
                        .fetchBankName(userType: 'personal');

                    if (bank.bankCode != 0) {
                      setState(() {
                        selecteddepositCode = bank.bankCode;
                      });

                      // Debugging: Print the selected bank and its code
                      print(
                          "Selected Bank: ${bank.bankName}, Bank Code: $selecteddepositCode");
                    } else {
                      setState(() {
                        selecteddepositCode =
                            null; // Reset if no bank is selected or invalid bank
                      });
                      print("No valid bank selected. Resetting bank code.");
                    }
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return "Please select a Cheque Bank Name";
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                PickTimeWidget(
                    title: 'Cheque Date (DD/MM/YYYY)*',
                    onPickedDate: (date) {
                      setState(() {
                        depositdateController.text =
                            DateFormat('yyyy-MM-dd').format(date);
                      });
                    },
                    isPreviousDate: true,
                    isFutureDate: false,
                    initialValue: DateTime.now()),
                AppTheme.verticalSpacing(),
                ChooseFilePicker(
                  title: 'Deposit Slip/Receipt/Screenshot',
                  onFileSelected: (file) async {
                    FilePickerResult? result =
                        await FilePicker.platform.pickFiles();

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
                AppTheme.verticalSpacing(),
                Container(
                  height: 100,
                  child: CustomTextFormField(
                    controller: depositDescriptionController,
                    hintText: 'Deposit Descriptions',
                    // key: UniqueKey(),
                    // expand: true,
                    maxline: 3,
                    onChanged: (val) {
                      setState(() {});
                      print(val);
                    },
                  ),
                ),
                AppTheme.verticalSpacing(mul: 3),
                CustomElevatedBtn(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) {
                      // Check each required controller manually
                      for (var element in [
                        depositbanknameController,
                        depositAmountController,
                        chequController, // Assuming cheque number is mandatory
                        utrNoController
                      ]) {
                        if (element.text.isEmpty) {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text("Validation Error"),
                              content: Text(
                                  "Please fill all required fields correctly."),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text("OK"),
                                ),
                              ],
                            ),
                          );
                          return;
                        }
                      }
                      return;
                    }

                    if (selectedBankCode == null || selectedBankCode == 0) {
                      setState(() {
                        companyBankError = "Please select a Company Bank";
                      });

                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Validation Error"),
                          content: Text("Please select a valid Company Bank."),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                      );
                      return;
                    }

                    setState(() {
                      isLoading = true;
                    });

                    var depositAmount =
                        int.tryParse(depositAmountController.text) ?? 0;
                    var selectedDate = depositdateController.text.isEmpty
                        ? DateFormat('dd/MM/yyyy').format(DateTime.now())
                        : depositdateController.text;

                    var res = await provider.updateBankDepositDetail(
                      paymentMode: widget.paymentMode,
                      depositeDate: selectedDate,
                      depositeAmount: depositAmount,
                      paidToCompanyBankCode:
                          selectedBankCode?.toString() ?? '0',
                      utrNo: utrNoController.text,
                      decription: depositDescriptionController.text,
                      slipImgData: selectedImage ?? "",
                      depositeBankCode: selecteddepositCode?.toString() ?? '0',
                      depositeBranchIfscCode: "",
                      depositeBranchName: "",
                    );

                    if (res.statusCode == 200) {
                      ErrorUtils.showSuccessSnackBar('Update successful!');
                      await Future.delayed(Duration(seconds: 1));
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BankDepositTable(
                            paymentmode: widget.paymentMode,
                          ),
                        ),
                      );
                    } else {
                      ErrorUtils.showErrorSnackBar('Failed to update data.');
                    }

                    setState(() {
                      isLoading = false;
                    });
                  },
                  text: 'Add Fund',
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class UPIScreen extends StatefulWidget {
  final String paymentMode;

  const UPIScreen({super.key, required this.paymentMode});

  @override
  State<UPIScreen> createState() => _UPIScreenState();
}

class _UPIScreenState extends State<UPIScreen> {
  TextEditingController depositAmountController = TextEditingController();
  TextEditingController utrNoController = TextEditingController();
  TextEditingController depositDescriptionController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController depositdateController = TextEditingController();
  String? selectedBankName;
  String? selectedImage;
  int? selectedBankCode;
  bool isLoading = false; // Loading state

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);
    distributorProvider.fetchBankName(userType: 'personal');
    distributorProvider.fetchBankName(userType: 'company');
    var loginProvider = Provider.of<LoginProvider>(context, listen: false);
    var profile = loginProvider.distributorUserProfile;
    selectedBankName = profile?.bankName;
    depositdateController.text =
        DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  String? companyBankError;
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var loginProvider = Provider.of<LoginProvider>(context);
    var profile = loginProvider.distributorUserProfile;
    var distributorProvider = Provider.of<DistributorProvider>(context);

    var companyBankList = distributorProvider.companyBankList;
    return Scaffold(
      body: Container(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.verticalSpacing(),

                CustomDropDownButton(
                  items: companyBankList.map((e) => e.bankName).toList(),
                  label: "Paid To Company Bank Name*",
                  initialSelection: distributorProvider.currentCompanyBank,
                  onSelect: (val) async {
                    distributorProvider.currentBank = val;
                    var bank = companyBankList.firstWhere(
                        (e) => e.bankName == val,
                        orElse: () => CompanyBankName(
                            bankCode: 0,
                            bankName: '') // Default to bankCode = 0
                        );

                    await context
                        .read<DistributorProvider>()
                        .fetchBankName(userType: 'company');

                    if (bank.bankCode != 0) {
                      setState(() {
                        selectedBankCode = bank.bankCode;
                        companyBankError =
                            null; // Reset error when valid bank is selected
                      });

                      print(
                          "Selected Bank: ${bank.bankName}, Bank Code: $selectedBankCode");
                    } else {
                      setState(() {
                        selectedBankCode = null;
                        companyBankError =
                            "Please select a valid Company Bank"; // Set error message
                      });
                    }
                  },
                ),
                companyBankError != null
                    ? Padding(
                        padding: const EdgeInsets.only(left: 10, top: 5),
                        child: Text(
                          companyBankError!,
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      )
                    : SizedBox(), // Hide error text if no error

                AppTheme.verticalSpacing(),
                PickTimeWidget(
                    title: 'Deposit Date (DD/MM/YYYY)*',
                    onPickedDate: (date) {
                      setState(() {
                        depositdateController.text =
                            DateFormat('yyyy-MM-dd').format(date);
                      });
                    },
                    isPreviousDate: true,
                    isFutureDate: false,
                    initialValue: DateTime.now()),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  inputType: TextInputType.number,
                  controller: depositAmountController,
                  hintText: 'Deposit Amount - (By Member)*',
                  onChanged: (val) {
                    print(val);
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Enter Deposit Amount';
                    }

                    final parsedValue = double.tryParse(val);
                    if (parsedValue == null) {
                      return 'Enter a valid number';
                    }

                    if (parsedValue <= 0) {
                      return 'Amount must be greater than 0';
                    }

                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  controller: utrNoController,
                  hintText: 'UTR / Payment Ref. No*',
                  onChanged: (val) {
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please enter the UTR number';
                    }
                    if (val.contains(RegExp(r'\s'))) {
                      return 'Please remove any extra spaces';
                    }
                    if (val.contains(RegExp(r'[^a-zA-Z0-9]'))) {
                      return 'Please use only letters and numbers';
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                ChooseFilePicker(
                  title: 'Deposit Slip/Receipt/Screenshot',
                  onFileSelected: (file) async {
                    FilePickerResult? result =
                        await FilePicker.platform.pickFiles();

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
                AppTheme.verticalSpacing(),
                Container(
                  height: 100,
                  child: CustomTextFormField(
                    controller: depositDescriptionController,
                    hintText: 'Deposit Descriptions',
                    // key: UniqueKey(),
                    // expand: true,
                    maxline: 3,
                    onChanged: (val) {
                      setState(() {});
                      print(val);
                    },
                  ),
                ),
                AppTheme.verticalSpacing(mul: 3),
                CustomElevatedBtn(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) {
                      // Check each required controller manually
                      for (var element in [
                        bankNameController,
                        depositAmountController,
                        utrNoController, // UTR is mandatory
                      ]) {
                        if (element.text.isEmpty) {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text("Validation Error"),
                              content: Text(
                                  "Please fill all required fields correctly."),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text("OK"),
                                ),
                              ],
                            ),
                          );
                          return;
                        }
                      }
                      return;
                    }

                    if (selectedBankCode == null || selectedBankCode == 0) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Validation Error"),
                          content: Text("Please select a valid Company Bank."),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                      );
                      return;
                    }

                    setState(() {
                      isLoading = true;
                    });

                    var depositAmount =
                        int.tryParse(depositAmountController.text) ?? 0;
                    var selectedDate = depositdateController.text.isEmpty
                        ? DateFormat('dd/MM/yyyy').format(DateTime.now())
                        : depositdateController.text;

                    var provider =
                        Provider.of<LoginProvider>(context, listen: false);
                    var res = await provider.updateBankDepositDetail(
                      paymentMode: widget.paymentMode,
                      depositeDate: selectedDate,
                      depositeAmount: depositAmount,
                      paidToCompanyBankCode:
                          selectedBankCode?.toString() ?? '0',
                      utrNo: utrNoController.text,
                      decription: depositDescriptionController.text,
                      slipImgData: selectedImage ?? "",
                      depositeBankCode: '0',
                      depositeBranchIfscCode: "",
                      depositeBranchName: "",
                    );

                    if (res.statusCode == 200) {
                      ErrorUtils.showSuccessSnackBar('Update successful!');
                      await Future.delayed(Duration(seconds: 1));
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BankDepositTable(
                            paymentmode: widget.paymentMode,
                          ),
                        ),
                      );
                    } else {
                      ErrorUtils.showErrorSnackBar('Failed to update data.');
                    }

                    setState(() {
                      isLoading = false;
                    });
                  },
                  text: 'Add Fund',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OthersConentScreen extends StatefulWidget {
  final String paymentMode;

  const OthersConentScreen({super.key, required this.paymentMode});

  @override
  State<OthersConentScreen> createState() => _OthersConentScreenState();
}

class _OthersConentScreenState extends State<OthersConentScreen> {
  // Create TextEditingController instances
  TextEditingController depositAmountController = TextEditingController();
  TextEditingController utrNoController = TextEditingController();
  TextEditingController depositDescriptionController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController depositdateController = TextEditingController();
  String? selectedBankName;
  String? selectedImage;
  int? selectedBankCode;
  bool isLoading = false; // Loading state
  String? companyBankError;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);
    distributorProvider.fetchBankName(userType: 'personal');
    distributorProvider.fetchBankName(userType: 'company');
    var loginProvider = Provider.of<LoginProvider>(context, listen: false);
    var profile = loginProvider.distributorUserProfile;
    selectedBankName = profile?.bankName;
    depositdateController.text =
        DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var loginProvider = Provider.of<LoginProvider>(context);
    var profile = loginProvider.distributorUserProfile;
    var distributorProvider = Provider.of<DistributorProvider>(context);
    var data = distributorProvider.companyBankList;

    var companyBankList = distributorProvider.companyBankList;
    return Scaffold(
      body: Container(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.verticalSpacing(),

                CustomDropDownButton(
                  items: companyBankList.map((e) => e.bankName).toList(),
                  label: "Paid To Company Bank Name*",
                  initialSelection: distributorProvider.currentCompanyBank,
                  onSelect: (val) async {
                    distributorProvider.currentBank = val;
                    var bank = companyBankList.firstWhere(
                        (e) => e.bankName == val,
                        orElse: () =>
                            CompanyBankName(bankCode: 0, bankName: ''));

                    await context
                        .read<DistributorProvider>()
                        .fetchBankName(userType: 'company');

                    if (bank.bankCode != 0) {
                      setState(() {
                        selectedBankCode = bank.bankCode;
                        companyBankError =
                            null; // Reset error when valid bank is selected
                      });

                      print(
                          "Selected Bank: ${bank.bankName}, Bank Code: $selectedBankCode");
                    } else {
                      setState(() {
                        selectedBankCode = null;
                        companyBankError =
                            "Please select a valid Company Bank"; // Set error message
                      });
                    }
                  },
                ),
                companyBankError != null
                    ? Padding(
                        padding: const EdgeInsets.only(left: 10, top: 5),
                        child: Text(
                          companyBankError!,
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      )
                    : SizedBox(), // Hide error text if no error

                AppTheme.verticalSpacing(),
                PickTimeWidget(
                    title: 'Deposit Date (DD/MM/YYYY)*',
                    onPickedDate: (date) {
                      setState(() {
                        depositdateController.text =
                            DateFormat('yyyy-MM-dd').format(date);
                      });
                    },
                    isPreviousDate: true,
                    isFutureDate: false,
                    initialValue: DateTime.now()),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  inputType: TextInputType.number,
                  controller: depositAmountController,
                  hintText: 'Deposit Amount - (By Member)*',
                  onChanged: (val) {
                    print(val);
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Enter Deposit Amount';
                    }

                    final parsedValue = double.tryParse(val);
                    if (parsedValue == null) {
                      return 'Enter a valid number';
                    }

                    if (parsedValue <= 0) {
                      return 'Amount must be greater than 0';
                    }

                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  controller: utrNoController,
                  hintText: 'UTR / Payment Ref. No*',
                  onChanged: (val) {
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please enter the UTR number';
                    }
                    if (val.contains(RegExp(r'\s'))) {
                      return 'Please remove any extra spaces';
                    }
                    if (val.contains(RegExp(r'[^a-zA-Z0-9]'))) {
                      return 'Please use only letters and numbers';
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                ChooseFilePicker(
                  title: 'Deposit Slip/Receipt/Screenshot',
                  onFileSelected: (file) async {
                    FilePickerResult? result =
                        await FilePicker.platform.pickFiles();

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
                AppTheme.verticalSpacing(),
                Container(
                  height: 100,
                  child: CustomTextFormField(
                    controller: depositDescriptionController,
                    hintText: 'Deposit Descriptions',
                    // key: UniqueKey(),
                    // expand: true,
                    maxline: 3,
                    onChanged: (val) {
                      setState(() {});
                      print(val);
                    },
                  ),
                ),
                AppTheme.verticalSpacing(mul: 3),
                // CustomElevatedBtn(
                //   onPressed: () async {
                //     if (!formKey.currentState!.validate()) return;
                //
                //     setState(() {
                //       isLoading = true; // Start loading
                //     });
                //
                //     if (selectedBankCode == null || selectedBankCode == 0) {
                //       setState(() {
                //         companyBankError = "Please select a Company Bank";
                //       });
                //       return;
                //     }
                //
                //     var depositAmount =
                //         int.tryParse(depositAmountController.text) ?? 0;
                //     var selectedDate = depositdateController.text.isEmpty
                //         ? DateFormat('dd/MM/yyyy').format(DateTime.now())
                //         : depositdateController.text;
                //
                //     var res = await provider.updateBankDepositDetail(
                //       paymentMode: widget.paymentMode,
                //       depositeDate: selectedDate,
                //       depositeAmount: depositAmount,
                //       paidToCompanyBankCode: selectedBankCode?.toString() ?? '0',
                //       utrNo: utrNoController.text,
                //       decription: depositDescriptionController.text,
                //       slipImgData: selectedImage ?? "",
                //       depositeBankCode: "0",
                //       depositeBranchIfscCode: "",
                //       depositeBranchName: "",
                //     );
                //
                //     if (res.statusCode == 200) {
                //       ErrorUtils.showSuccessSnackBar('Update successful!');
                //       await Future.delayed(Duration(seconds: 1));
                //       Navigator.push(
                //         context,
                //         MaterialPageRoute(
                //           builder: (context) => BankDepositTable(
                //             paymentmode: widget.paymentMode,
                //           ),
                //         ),
                //       );
                //     } else {
                //       ErrorUtils.showErrorSnackBar('Failed to update data.');
                //     }
                //
                //     setState(() {
                //       isLoading = false; // Stop loading
                //     });
                //   },
                //   text: 'Add Fund',
                // )

                CustomElevatedBtn(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) {
                      // Manual checks for required fields
                      for (var element in [
                        bankNameController,
                        depositAmountController,
                        utrNoController,
                      ]) {
                        if (element.text.isEmpty) {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text("Validation Error"),
                              content: Text(
                                  "Please fill all required fields correctly."),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text("OK"),
                                ),
                              ],
                            ),
                          );
                          return;
                        }
                      }
                      return;
                    }

                    if (selectedBankCode == null || selectedBankCode == 0) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Validation Error"),
                          content: Text("Please select a valid Company Bank."),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                      );
                      return;
                    }

                    setState(() {
                      isLoading = true;
                    });

                    var depositAmount =
                        int.tryParse(depositAmountController.text) ?? 0;
                    var selectedDate = depositdateController.text.isEmpty
                        ? DateFormat('dd/MM/yyyy').format(DateTime.now())
                        : depositdateController.text;

                    var provider =
                        Provider.of<LoginProvider>(context, listen: false);
                    var res = await provider.updateBankDepositDetail(
                      paymentMode: widget.paymentMode,
                      depositeDate: selectedDate,
                      depositeAmount: depositAmount,
                      paidToCompanyBankCode:
                          selectedBankCode?.toString() ?? '0',
                      utrNo: utrNoController.text,
                      decription: depositDescriptionController.text,
                      slipImgData: selectedImage ?? "",
                      depositeBankCode: '0',
                      depositeBranchIfscCode: "",
                      depositeBranchName: "",
                    );

                    if (res.statusCode == 200) {
                      ErrorUtils.showSuccessSnackBar('Update successful!');
                      await Future.delayed(Duration(seconds: 1));
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BankDepositTable(
                            paymentmode: widget.paymentMode,
                          ),
                        ),
                      );
                    } else {
                      ErrorUtils.showErrorSnackBar('Failed to update data.');
                    }

                    setState(() {
                      isLoading = false;
                    });
                  },
                  text: 'Add Fund',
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
    this.validator, // Validation function
  });

  final String label;
  final TextEditingController? textController;
  final List<String> items;
  final ValueChanged<String> onSelect;
  final String? Function(String?)? validator; // Validator function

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
    return FormField<String>(
      validator: widget.validator, // Use validator function
      builder: (FormFieldState<String> field) {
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
                field.didChange(val); // Notify field change
              },
              style: TextStyle(color: Colors.black, fontSize: 16.0),
              onTap: () => setState(() => _isTapped = true),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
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
                errorText: field.errorText, // Show validation error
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
                                widget.textController!.text =
                                    _filteredList[index];
                                field.didChange(
                                    _filteredList[index]); // Notify field
                              });
                              widget.onSelect(_filteredList[index]);
                            },
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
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
      },
    );
  }
}
