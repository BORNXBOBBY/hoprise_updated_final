import 'package:cached_network_image/cached_network_image.dart';
import 'package:hoprise/providers/loginProvider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/textfield.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../social_login/google_login_screen.dart';
import '../../widgets/button.dart';
import 'customer_otpscrteen.dart';

class CustomerLoginScreen extends StatefulWidget {
  const CustomerLoginScreen({super.key});

  @override
  State<CustomerLoginScreen> createState() => _CustomerLoginScreenState();
}

class _CustomerLoginScreenState extends State<CustomerLoginScreen> {
  String mobile = '';
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    return Scaffold(
      body: Container(
        height: context.screenHeight,
        // duration: Duration(milliseconds: 20),curve: Curves.linear,
        child: Stack(children: [
          Positioned(
            child: CachedNetworkImage(
              imageUrl: 'https://c8.alamy.com/comp/2B8W438/portrait-of-a-happy-woman-shopping-fresh-groceries-online-e-commerce-and-delivery-concept-colorful-vector-illustration-in-flat-cartoon-style-2B8W438.jpg',
              height: MediaQuery.of(context).size.height / 1.3,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: AppTheme.boxPadding * 2,
              height: context.screenHeight / 2.1,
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
                        'Welcome back !',
                        textAlign: TextAlign.start,
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppTheme.verticalSpacing(mul: 1),
                      Text(
                        'Sign in to your account',
                        textAlign: TextAlign.start,
                        style: context.textTheme.labelLarge
                            ?.copyWith(color: Colors.grey),
                      ),
                      AppTheme.verticalSpacing(mul: 3),

                      // AppTheme.verticalSpacing(mul: 3),
                      CustomTextFormField(
                        hintText: 'Enter Your Mobile Number',
                        filledColor: Colors.white,
                        inputType: TextInputType.number,
                        length: 10,
                        onChanged: (val) {
                          mobile = val;
                          setState(() {});
                        },
                        validator: (val) {
                          if (val!.isEmpty) {
                            return 'Please enter mobile number';
                          }
                          return null;
                        },
                      ),
                      AppTheme.verticalSpacing(mul: 1),
                      CustomElevatedBtn(
                        onPressed: () async {
                          if (!formKey.currentState!.validate()) return;
                          var res = await provider.sendOtp(mobile: mobile);
                          print(res);
                          if (res.statusCode == 200) {
                            // context.pushNamed(AppPages.otp, pathParameters: {
                            //   "mobile": mobile,
                            // });
                            Navigator.push(context, MaterialPageRoute(builder:(context)=>CustomerOtpscrteen(mobile: mobile,)));
                          }
                        },
                        text: 'Next',
                        isBigSize: true,
                      ),
                      // AppTheme.verticalSpacing(mul: 3),
                      // Text(
                      //   'Or login With',
                      //   textAlign: TextAlign.center,
                      //   style: context.textTheme.labelLarge
                      //       ?.copyWith(color: Colors.grey),
                      // ),
                      // AppTheme.verticalSpacing(mul: 2),
                      //
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //   children: [
                      //     Expanded(
                      //       child: GestureDetector(
                      //         onTap: () {
                      //           // Navigator.push(context, MaterialPageRoute(builder: (context) => GoogleSignInScreen(),));
                      //         },
                      //         child: Container(
                      //           // height: 100,
                      //           decoration: BoxDecoration(
                      //               color: Colors.white,
                      //               borderRadius:
                      //                   BorderRadius.circular(AppTheme.radius)),
                      //           padding: AppTheme.boxPadding,
                      //           child: Row(
                      //             mainAxisAlignment: MainAxisAlignment.center,
                      //             children: [
                      //               Image.network(
                      //                 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/1200px-Google_%22G%22_logo.svg.png',
                      //                 height: 20,
                      //               ),
                      //               AppTheme.horizontalSpacing(),
                      //               Text(
                      //                 'Google',
                      //                 style: context.textTheme.labelLarge
                      //                     ?.copyWith(
                      //                         fontWeight: FontWeight.w700),
                      //               )
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //     AppTheme.horizontalSpacing(),
                      //     Expanded(
                      //       child: Container(
                      //         // height: 100,
                      //         decoration: BoxDecoration(
                      //             color: Color(0xFF4A66AC),
                      //             borderRadius:
                      //                 BorderRadius.circular(AppTheme.radius)),
                      //         padding: AppTheme.boxPadding,
                      //         child: Row(
                      //           mainAxisAlignment: MainAxisAlignment.center,
                      //           children: [
                      //             Image.network(
                      //               'https://e7.pngegg.com/pngimages/213/828/png-clipart-facebook-logo-facebook-messenger-logo-social-media-icon-facebook-icon-blue-text-thumbnail.png',
                      //               height: 20,
                      //             ),
                      //             AppTheme.horizontalSpacing(),
                      //             Text(
                      //               'Facebook',
                      //               style: context.textTheme.labelLarge
                      //                   ?.copyWith(
                      //                       fontWeight: FontWeight.w700,
                      //                       color: Colors.white),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      AppTheme.verticalSpacing(mul: 2),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account ?',
                            textAlign: TextAlign.center,
                            style: context.textTheme.labelSmall,
                          ),
                          Expanded(
                            flex: 2,
                            child: CustomTextBtn(
                              color: context.colorScheme.secondary,
                              onPressed: () {
                                context.pushNamed(AppPages.distributorSignUp);
                              },
                              text: 'Sign Up as Distributor',
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
