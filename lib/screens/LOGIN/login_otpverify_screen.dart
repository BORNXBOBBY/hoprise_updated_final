import 'dart:convert';
import 'dart:io';

import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/loginProvider.dart';
import '../../routing/app_pages.dart';
import '../../widgets/button.dart';
import '../../widgets/error_utils.dart';
import '../../widgets/textfield.dart';
import 'package:http/http.dart' as http;
class LoginOtpverifyScreen extends StatefulWidget {
  final String mobileno;
  final String email;
  final String status;
  final String username;

  const LoginOtpverifyScreen({super.key, required this.mobileno, required this.email, required this.status, required this.username});

  @override
  State<LoginOtpverifyScreen> createState() => _LoginOtpverifyScreenState();
}

class _LoginOtpverifyScreenState extends State<LoginOtpverifyScreen> {
  String otp = '';
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    sendOtp(); // Send OTP when screen loads
  }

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

  void sendOtp() async {
    var provider = Provider.of<LoginProvider>(context, listen: false);
    var response = await provider.sendOtp(mobile: widget.mobileno);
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
                  String? ipAddress = await getPublicIpAddress();
                  if (otp == provider.userOTP) {
                    print("OTP Verified Successfully!");
                    var res = await Provider.of<LoginProvider>(context, listen: false).UpdatedLoginVerifyData(
                        email: widget.email,
                        tagemail: widget.status,
                        ip_address:ipAddress.toString(),
                        username: widget.username
                    );
                    if(res.statusCode==200){
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Login successful!'))
                      );
                      await Future.delayed(Duration(seconds: 1));
                      context.pushNamed(AppPages.CustomBottomNavBar);
                    }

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
                      var res = await provider.sendOtp(mobile: widget.mobileno);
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