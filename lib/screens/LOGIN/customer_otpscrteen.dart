import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:hoprise/widgets/textfield.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/loginProvider.dart';

class CustomerOtpscrteen extends StatefulWidget {
  const CustomerOtpscrteen({this.mobile = '', super.key});

  final mobile;

  @override
  State<CustomerOtpscrteen> createState() => _CustomerOtpscrteenState();
}

class _CustomerOtpscrteenState extends State<CustomerOtpscrteen> {
  String otp = '';
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify OTP'),
      ),
      body: Container(
        padding: AppTheme.boxPadding * 2,
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Verify Your Code',
                textAlign: TextAlign.start,
                style: context.textTheme.headlineSmall,
              ),
              AppTheme.verticalSpacing(),
              Text(
                'We texted you a code, Please enter it below',
                textAlign: TextAlign.start,
                style:
                context.textTheme.labelLarge?.copyWith(color: Colors.grey),
              ),
              AppTheme.verticalSpacing(mul: 4),
              CustomTextFormField(

                hintText: 'Enter Otp',inputType: TextInputType.number,
                onChanged: (val) {
                  otp = val;
                  setState(() {});
                },
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'Enter OTP';
                  }
                  return null;
                },
              ),
              AppTheme.verticalSpacing(mul: 2),
              CustomElevatedBtn(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;

                  if (otp == provider.userOTP) {
                    var res =
                    await provider.registerCustomer(mobile: widget.mobile);
                    if (res.statusCode == 200) context.pushNamed(AppPages.CustomBottomNavBar);
                  }
                },
                text: 'Login',
                isBigSize: true,
              ),
              AppTheme.verticalSpacing(mul: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Did’nt receive the code ?',
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelSmall,
                  ),
                  CustomTextBtn(
                    onPressed: () async {
                      var res = await provider.sendOtp(mobile: widget.mobile);
                      print(res);
                    },
                    text: 'Resend Code',
                    color: context.colorScheme.secondary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}