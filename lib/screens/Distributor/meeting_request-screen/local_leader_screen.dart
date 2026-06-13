
import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/textfield.dart';

class LocalLeaderScreen extends StatefulWidget {
  final Function(String, String, String,) onNext;

  const LocalLeaderScreen({super.key, required this.onNext});

  @override
  State<LocalLeaderScreen> createState() => _LocalLeaderScreenState();
}

class _LocalLeaderScreenState extends State<LocalLeaderScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController leaderNameController = TextEditingController();
  final TextEditingController leaderMobileController = TextEditingController();
  final TextEditingController leaderUsernameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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

                /// ID No Input Field
                CustomTextFormField(
                  controller: leaderUsernameController,
                  hintText: 'ID No*',
                  onChanged: (val) => print("Leader Username: $val"),
                  validator: (val) {
                    // Check if the value is empty
                    if (val!.isEmpty) {
                      return 'Enter ID No';
                    }

                    // Regex to check if the value is alphanumeric
                    final alphanumericRegex = RegExp(r'^[a-zA-Z0-9]+$');
                    if (!alphanumericRegex.hasMatch(val)) {
                      return 'ID No must be alphanumeric';
                    }
                    return null;
                  },
                ),

                AppTheme.verticalSpacing(),

                /// Leader Name Input Field
                CustomTextFormField(
                  controller: leaderNameController,
                  hintText: 'Name*',
                  onChanged: (val) => print("Leader Name: $val"),
                  validator: (val) => val!.isEmpty ? 'Enter Name' : null,
                ),

                AppTheme.verticalSpacing(),

                /// Mobile Number Input Field
                CustomTextFormField(
                  controller: leaderMobileController,
                  inputType: TextInputType.number,
                  hintText: 'Mobile No*',
                  onChanged: (val) => print("Leader Mobile No: $val"),
                  validator: (val) {
                    if (val == null || val.isEmpty) return 'Enter Mobile No';
                    if (val.length != 10) return 'Mobile number must be 10 digits';
                    if (!RegExp(r'^\d+$').hasMatch(val)) return 'Only numbers are allowed';
                    return null;
                  },
                ),

                AppTheme.verticalSpacing(mul: 3),

                /// Continue Button
                CustomElevatedBtn(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      String leaderName = leaderNameController.text;
                      String leaderMobileNo = leaderMobileController.text;
                      String leaderUsername = leaderUsernameController.text;

                      // Pass data to parent screen and go to the next step
                      ErrorUtils.showSuccessSnackBar('Please Continue');
                      widget.onNext(leaderName, leaderMobileNo, leaderUsername,);
                    }
                  },
                  text: 'CONTINUE',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}