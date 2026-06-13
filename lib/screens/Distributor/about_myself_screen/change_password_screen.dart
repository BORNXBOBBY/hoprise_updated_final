import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../routing/app_pages.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/textfield.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final formKey = GlobalKey<FormState>();
  String oldPassword = '';
  String newPassword = '';
  String confirmPassword = '';
  bool loading = false;
  final TextEditingController oldpassController = TextEditingController();
  final TextEditingController newpassController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('CHANGE LOGIN PASSWORD'),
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
                CustomTextFormField(
                  controller: oldpassController,
                  hintText: 'Old Password',
                  onChanged: (val) {
                    oldPassword = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please enter old password';
                    }

                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  controller: newpassController,
                  hintText: 'New Password',
                  onChanged: (val) {
                    newPassword = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please enter new password';
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Confirm Password',
                  onChanged: (val) {
                    confirmPassword = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please confirm new password';
                    }
                    if (val != newPassword) {
                      return "Incorrect Confirm Password";
                    }
                    return null;
                  },
                ),
                AppTheme.verticalSpacing(mul: 3),
                CustomElevatedBtn(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;

                    if (oldPassword.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('Please enter old password'),
                            backgroundColor: Colors.red),
                      );
                      return;
                    }

                    var res = await provider.updateNewPassword(
                      oldPassword: oldpassController.text,
                      newPassword: newpassController.text,
                    );

                    if (res.statusCode == 200) {
                      ErrorUtils.showSuccessSnackBar(
                          'Password Updated Successfully');
                      await Future.delayed(Duration(seconds: 1));
                      context.pushNamed(AppPages.distributorLogin);
                    } else {
                      ErrorUtils.showErrorSnackBar(
                          'Incorrect old password. Please try again.');
                    }
                  },
                  text: 'CHANGE LOGIN PASSWORD',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
