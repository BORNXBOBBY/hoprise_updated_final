import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:hoprise/widgets/textfield.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/loginProvider.dart';
import '../../widgets/error_utils.dart';
import 'register_page.dart';

class OTPScreen extends StatefulWidget {
  final String mobile;
  final String? email;
  final String mentorid;
  final String introducername;
  final String sponsorid;
  final String sponsorname;
  final String placement; // Fixed the parameter name

  const OTPScreen({
    super.key,
    required this.mobile,
    this.email,
    required this.mentorid,
    required this.introducername,
    required this.sponsorid,
    required this.sponsorname,
    required this.placement, // Fixed naming
  });

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  String otp = '';
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    sendOtp(); // Send OTP when screen loads
  }

  void sendOtp() async {
    var provider = Provider.of<LoginProvider>(context, listen: false);
    var response = await provider.sendOtp(mobile: widget.mobile);
    if (response.statusCode == 200) {
      print("OTP Sent Successfully: ${provider.userOTP}");
    } else {
      print("OTP Error: ${response.data}");
    }
  }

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
                hintText: 'Enter Otp',
                inputType: TextInputType.number,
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
                    print("OTP Verified Successfully!");
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RegisterScreen(
                          mobile: widget.mobile,
                          email: widget.email ?? '',
                          Placement: widget.placement, // Fixed naming
                          introducername: widget.introducername,
                          sponsorid: widget.sponsorid,
                          mentorid: widget.mentorid,
                          sponsorname: widget.sponsorname,
                        ),
                      ),
                    );
                  } else {
                    print("Invalid OTP!");
                    ErrorUtils.showErrorSnackBar('Invalid OTP');
                  }
                },
                text: 'Verify OTP',
                isBigSize: true,
              ),
              AppTheme.verticalSpacing(mul: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Didn’t receive the code?',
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