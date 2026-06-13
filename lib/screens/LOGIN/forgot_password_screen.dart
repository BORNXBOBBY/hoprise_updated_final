import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/error_utils.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/loginProvider.dart';
import '../../routing/app_pages.dart';
import '../../widgets/button.dart';
import '../../widgets/textfield.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  String captchaCode = "";
  String username = '';
  final formKey = GlobalKey<FormState>();


  @override
  void initState() {
    super.initState();
    captchaCode = generateCaptchaCode(5); // Generate a random CAPTCHA code
  }

  // Function to generate random CAPTCHA code
  String generateCaptchaCode(int length) {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz';
    Random rand = Random();
    String captcha = '';
    for (int i = 0; i < length; i++) {
      captcha += characters[rand.nextInt(characters.length)];
    }
    return captcha;
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    return Scaffold(
      body: Container(
        height: context.screenHeight,
        // duration: Duration(milliseconds: 20),curve: Curves.linear,
        child: Stack(children: [
          Positioned(
            child: Container(
              // alignment: Alignment.center,
              // padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              width: context.screenWidth,

              child: CachedNetworkImage(
                imageUrl:
                'https://c8.alamy.com/comp/2B8W438/portrait-of-a-happy-woman-shopping-fresh-groceries-online-e-commerce-and-delivery-concept-colorful-vector-illustration-in-flat-cartoon-style-2B8W438.jpg',
                height: context.screenHeight / 1.4,
                // width: context.screenWidth,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: AppTheme.boxPadding * 2,
              height: context.screenHeight / 2.5,
              decoration: BoxDecoration(
                // color: Color(0xFFF2F4FF),
                color: context.colorScheme.background,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppTheme.radius),
                    topRight: Radius.circular(AppTheme.radius)),
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Forgot Password !',
                        textAlign: TextAlign.start,
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppTheme.verticalSpacing(mul: 1),
                      Text(
                        'Rediscover the key to your account with our password recovery.',
                        textAlign: TextAlign.start,
                        style: context.textTheme.labelLarge
                            ?.copyWith(color: Colors.grey),
                      ),
                      AppTheme.verticalSpacing(mul: 2),

                      // AppTheme.verticalSpacing(mul: 3),
                      CustomTextFormField(
                        hintText: 'Enter Your Username',
                        filledColor: Colors.white,
                        inputType: TextInputType.text, // Text input type rakhein
                        length: 10,
                        onChanged: (val) {
                          username = val;
                          setState(() {});
                        },

                        validator: (val) {
                          if (val!.isEmpty) {
                            return 'Please enter username';
                          }
                          // final RegExp alphanumericRegExp = RegExp(r'^[a-zA-Z0-9]+$');
                          // if (!alphanumericRegExp.hasMatch(val)) {
                          //   return 'Username must be alphanumeric';
                          // }
                          return null;
                        },
                      ),

                      AppTheme.verticalSpacing(mul: 2),
                      Row(
                        children: [
                          Expanded(
                            flex: 2, // Adjust proportion for responsive design
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFF2E5941).withOpacity(0.4),
                                    Color(0xFF2E5941).withOpacity(0.4),
                                    Color(0xFF2E5941).withOpacity(0.4),
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.5),
                                    blurRadius: 10.0,
                                    spreadRadius: 2.0,
                                    offset: Offset(0, 0),
                                  ),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                captchaCode,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                  letterSpacing: 2,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          SizedBox(width: 10), // Spacing between elements
                          Expanded(
                            flex: 3, // More space for input field
                            child: TextFormField(
                              validator: (val) {
                                if (val!.isEmpty) {
                                  return 'Please enter CAPTCHA';
                                }
                                if (val != captchaCode) {
                                  return 'Incorrect CAPTCHA';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Color(0xFF8189B0)),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Color(0xFF8189B0)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Color(0xFF8189B0)),
                                ),
                                labelText: "Enter Captcha",
                                labelStyle: TextStyle(
                                    color: Color(0xFF8189B0),fontSize: 14
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(Icons.refresh, color: Colors.blue),
                                  onPressed: () {
                                    setState(() {
                                      captchaCode = generateCaptchaCode(5);
                                    });
                                  },
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      AppTheme.verticalSpacing(mul: 3),
                      CustomElevatedBtn(
                        onPressed: () async {
                          if (!formKey.currentState!.validate()) return;
                          var res = await provider.forgotPass(name: username);
                          print(res);
                          if (res.statusCode == 200) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      AppTheme.verticalSpacing(mul: 2),
                                      CircleAvatar(
                                        backgroundColor: Colors.green
                                            .withOpacity(0.4),
                                        child: Icon(
                                          Icons.check_circle,
                                          // color: color,
                                          size: 30,
                                        ),
                                      ),
                                      AppTheme.verticalSpacing(mul: 2),
                                      const Divider(),
                                      AppTheme.verticalSpacing(),
                                      Text('${res.data}',
                                        style: Theme
                                            .of(context)
                                            .textTheme
                                            .bodyMedium,
                                        textAlign: TextAlign.center,),
                                    ],
                                  ),
                                  actions: <Widget>[
                                    TextButton(
                                      child: Text('OK'),
                                      onPressed: () {
                                        // Navigator.of(context).pop();  // Close the dialog
                                        Navigator.pop(context);
                                        // Close the current screen and go back to the previous screen
                                      },
                                    ),
                                  ],
                                );
                              },
                            );


                            context.pushNamed(AppPages.distributorLogin);
                          }
                          else {
                            // Show a Snackbar or error message if username is incorrect
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Incorrect username. Please try again.'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                        text: 'Next',
                        isBigSize: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        ]

        ),
      ),
    );
  }
}