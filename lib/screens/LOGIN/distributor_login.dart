import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:hoprise/providers/loginProvider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../constants/app_cache.dart';
import '../../fcm_service.dart';
import '../../providers/shopping_provider.dart';
import '../../widgets/button.dart';
import '../../widgets/textfield.dart';
import 'login_acceptpolicy_screen.dart';

class DistributorLoginScreen extends StatefulWidget {
  const DistributorLoginScreen({super.key});

  @override
  State<DistributorLoginScreen> createState() => _DistributorLoginScreenState();
}

  class _DistributorLoginScreenState extends State<DistributorLoginScreen> {
    final formKey = GlobalKey<FormState>();
    String name = "";
    String pass = "";
    bool isPasswordVisible = false;
    String captchaCode = ""; // Holds the CAPTCHA code
    bool isLoading = false;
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
        resizeToAvoidBottomInset: true,  // Ensures the screen adjusts when keyboard opens
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Container(
            height: MediaQuery.of(context).size.height, // Ensure full height
            child: Stack(
              children: [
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
                    decoration: BoxDecoration(
                      color: context.colorScheme.background,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(AppTheme.radius),
                        topRight: Radius.circular(AppTheme.radius),
                      ),
                    ),
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Welcome back !',
                            style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          AppTheme.verticalSpacing(mul: 1),
                          const Text('Sign in to your account'),
                          AppTheme.verticalSpacing(mul: 3),

                          CustomTextFormField(
                            hintText: 'Username',
                            value: name,
                            onChanged: (val) {
                              name = val;
                              setState(() {});
                            },
                            validator: (val) {
                              if (val!.isEmpty) {
                                return 'Please enter username';
                              }
                              // Regular expression to check alphanumeric input
                              // final RegExp alphanumericRegExp = RegExp(r'^[a-zA-Z0-9]+$');
                              // if (!alphanumericRegExp.hasMatch(val)) {
                              //   return 'Username must be alphanumeric';
                              // }
                              return null;
                            },

                            length: 10,
                          ),
                          AppTheme.verticalSpacing(mul: 1),

                          CustomTextFormField(
                            hintText: 'Password',
                            value: pass,
                            onChanged: (val) {
                              pass = val;
                              setState(() {});
                            },
                            validator: (val) => val!.isEmpty ? 'Enter password' : null,
                            obscureText: true, // Hide password
                          ),
                          AppTheme.verticalSpacing(mul: 2),
                          // Row(
                          //   children: [
                          //     Expanded(
                          //       flex: 2, // Adjust proportion for responsive design
                          //       child: Container(
                          //         height: 50,
                          //         decoration: BoxDecoration(
                          //           borderRadius: BorderRadius.circular(5),
                          //           gradient: LinearGradient(
                          //             begin: Alignment.topLeft,
                          //             end: Alignment.bottomRight,
                          //             colors: [
                          //               Color(0xFF2E5941).withOpacity(0.4),
                          //               Color(0xFF2E5941).withOpacity(0.4),
                          //               Color(0xFF2E5941).withOpacity(0.4),
                          //             ],
                          //           ),
                          //           boxShadow: [
                          //             BoxShadow(
                          //               color: Colors.white.withOpacity(0.5),
                          //               blurRadius: 10.0,
                          //               spreadRadius: 2.0,
                          //               offset: Offset(0, 0),
                          //             ),
                          //           ],
                          //         ),
                          //         alignment: Alignment.center,
                          //         child: Text(
                          //           captchaCode,
                          //           style: TextStyle(
                          //             fontSize: 20,
                          //             fontWeight: FontWeight.w500,
                          //             color: Colors.black,
                          //             letterSpacing: 2,
                          //           ),
                          //           textAlign: TextAlign.center,
                          //         ),
                          //       ),
                          //     ),
                          //     SizedBox(width: 10), // Spacing between elements
                          //     Expanded(
                          //       flex: 3, // More space for input field
                          //       child: TextFormField(
                          //         validator: (val) {
                          //           if (val!.isEmpty) {
                          //             return 'Please enter CAPTCHA';
                          //           }
                          //           if (val != captchaCode) {
                          //             return 'Incorrect CAPTCHA';
                          //           }
                          //           return null;
                          //         },
                          //         decoration: InputDecoration(
                          //           fillColor: Colors.white,
                          //           border: OutlineInputBorder(
                          //             borderSide: BorderSide(color: Color(0xFF8189B0)),
                          //             borderRadius: BorderRadius.circular(5),
                          //           ),
                          //           enabledBorder: OutlineInputBorder(
                          //             borderSide: BorderSide(color: Color(0xFF8189B0)),
                          //           ),
                          //           focusedBorder: OutlineInputBorder(
                          //             borderSide: BorderSide(color: Color(0xFF8189B0)),
                          //           ),
                          //           labelText: "Enter Captcha",
                          //           labelStyle: TextStyle(
                          //               color: Color(0xFF8189B0),fontSize: 14
                          //           ),
                          //           suffixIcon: IconButton(
                          //             icon: Icon(Icons.refresh, color: Colors.blue),
                          //             onPressed: () {
                          //               setState(() {
                          //                 captchaCode = generateCaptchaCode(5);
                          //               });
                          //             },
                          //           ),
                          //         ),
                          //       ),
                          //     ),
                          //   ],
                          // ),

                          AppTheme.verticalSpacing(mul: 2),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              CustomTextBtn(
                                onPressed: () {
                                  context.pushNamed(AppPages.forgotPassword);
                                },
                                text: 'Forgot Password',
                                color: Colors.blue,
                              ),
                            ],
                          ),


                            // CustomElevatedBtn(
                            //   onPressed: () async {
                            //     if (!formKey.currentState!.validate()) return;
                            //
                            //     // Step 1: Pehle app_status check karo
                            //     var homeResponse = await context.read<ShoppingProvider>().getHomeDataList();
                            //
                            //     if (homeResponse.statusCode == 200) {
                            //       final homeData = homeResponse.data;
                            //
                            //       if (homeData["AppInfo"] != null && homeData["AppInfo"].isNotEmpty) {
                            //         String appStatus = homeData["AppInfo"][0]["app_status"];
                            //         String appMessage = homeData["AppInfo"][0]["app_msg"];
                            //
                            //         if (appStatus == "I") {
                            //           // Agar app blocked hai, toh CheckAppstatusScreen dikhao
                            //           Navigator.push(
                            //             context,
                            //             MaterialPageRoute(
                            //               builder: (context) => CheckAppstatusScreen(),
                            //             ),
                            //           );
                            //           return; // Yahan se function exit ho jayega
                            //         }
                            //       }
                            //     }
                            //
                            //     // Step 2: Agar app_status "I" nahi hai, toh login attempt karo
                            //     var res = await context.read<LoginProvider>().distributorLogin(
                            //       name: name,
                            //       pass: pass,
                            //     );
                            //
                            //     if (res.statusCode == 200) {
                            //       if (provider.getlogindetailmodel.isNotEmpty) {
                            //         String acceptPolicy = provider.getlogindetailmodel[0].acceptPolicy;
                            //         String mobileno = provider.getlogindetailmodel[0].mobileNo;
                            //         String email = provider.getlogindetailmodel[0].emailId;
                            //         String username = provider.getlogindetailmodel[0].username;
                            //         await AppCache().setLoggedIn();
                            //         await AppCache().setAcceptPolicy(acceptPolicy);
                            //         if (acceptPolicy == 'N') {
                            //
                            //           Navigator.push(
                            //             context,
                            //             MaterialPageRoute(
                            //               builder: (context) => LoginAcceptPolicyScreen(
                            //                 mobile: mobileno,
                            //                 email: email,
                            //                 username: username,
                            //               ),
                            //             ),
                            //           );
                            //         } else if (acceptPolicy == 'Y') {
                            //           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Login Successful!",style: TextStyle(color: Colors.white,fontSize: 14),),backgroundColor: Colors.green,));
                            //           Future.delayed(Duration(seconds: 1));
                            //           context.pushNamed(AppPages.CustomBottomNavBar);
                            //         }
                            //       }
                            //     } else {
                            //       String errorMessage = 'Something went wrong';
                            //       if (res.statusCode == 401) {
                            //         errorMessage = 'Incorrect password';
                            //       } else if (res.statusCode == 404) {
                            //         errorMessage = 'Incorrect username';
                            //       }
                            //       ScaffoldMessenger.of(context).showSnackBar(
                            //         SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
                            //       );
                            //     }
                            //   },
                            //   text: 'Login',
                            //   isBigSize: true,
                            // ),

                          CustomElevatedBtn(
                            onPressed: isLoading
                                ? null
                                : () async {
                              if (!formKey.currentState!.validate()) return;

                              setState(() => isLoading = true); // Start loader

                              try {
                                // Step 1: Check app status
                                var homeResponse = await context.read<ShoppingProvider>().getHomeDataList();

                                if (homeResponse.statusCode == 200) {
                                  final homeData = homeResponse.data;
                                  if (homeData["AppInfo"] != null && homeData["AppInfo"].isNotEmpty) {
                                    String appStatus = homeData["AppInfo"][0]["app_status"];
                                    String appMessage = homeData["AppInfo"][0]["app_msg"];

                                    if (appStatus == "I") {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (_) => CheckAppstatusScreen()),
                                      );
                                      return;
                                    }
                                  }
                                }

                                // Step 2: Attempt login
                                var res = await context.read<LoginProvider>().distributorLogin(
                                  name: name,
                                  pass: pass,
                                );

                                if (res.statusCode == 200) {
                                  if (provider.getlogindetailmodel.isNotEmpty) {
                                    String acceptPolicy = provider.getlogindetailmodel[0].acceptPolicy;
                                    String mobileno = provider.getlogindetailmodel[0].mobileNo;
                                    String email = provider.getlogindetailmodel[0].emailId;
                                    String username = provider.getlogindetailmodel[0].username;

                                    await AppCache().setLoggedIn();
                                    await AppCache().setAcceptPolicy(acceptPolicy);

                                    if (acceptPolicy == 'N') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => LoginAcceptPolicyScreen(
                                            mobile: mobileno,
                                            email: email,
                                            username: username,
                                          ),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text("Login Successful!", style: TextStyle(color: Colors.white)),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                      await Future.delayed(Duration(seconds: 1));
                                      context.pushNamed(AppPages.CustomBottomNavBar);
                                    }
                                  }
                                } else {
                                  String errorMessage = 'Something went wrong';
                                  if (res.statusCode == 401) {
                                    errorMessage = 'Incorrect password';
                                  } else if (res.statusCode == 404) {
                                    errorMessage = 'Incorrect username';
                                  }

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
                                  );
                                }
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Login failed. Please try again.'), backgroundColor: Colors.red),
                                );
                              } finally {
                                setState(() => isLoading = false);
                              }
                            },
                            text: isLoading ? 'Please wait...' : 'Login',
                            isBigSize: true,
                          ),

                          AppTheme.verticalSpacing(mul: 2),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("Don't have an account ?"),
                              CustomTextBtn(
                                onPressed: () {
                                  context.pushNamed(AppPages.distributorSignUp);
                                },
                                text: 'Sign Up',
                              )
                            ],
                          ),
                          // CustomElevatedBtn(
                          //   text: "🔁 Test Push Navigation",
                          //   onPressed: () {
                          //     // Simulate a RemoteMessage
                          //     RemoteMessage testMessage = RemoteMessage(
                          //       notification: RemoteNotification(
                          //         title: "Test Notification",
                          //         body: "This is a simulated notification",
                          //       ),
                          //       data: {
                          //         "customKey": "customValue", // If your screen needs any data
                          //       },
                          //     );
                          //
                          //     FirebaseApi().handleMessage(testMessage); // Call your handleMessage function
                          //   },
                          // ),

                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
class CheckAppstatusScreen extends StatefulWidget {
  const CheckAppstatusScreen({super.key});

  @override
  State<CheckAppstatusScreen> createState() => _CheckAppstatusScreenState();
}

class _CheckAppstatusScreenState extends State<CheckAppstatusScreen> {
  String? appStatus;
  String? appMessage;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    checkAppStatus();
  }

  Future<void> checkAppStatus() async {
    setState(() {
      isLoading = true;
    });

    final response = await context.read<ShoppingProvider>().getHomeDataList();

    if (response.statusCode == 200) {
      final data = response.data;

      if (data["AppInfo"] != null && data["AppInfo"].isNotEmpty) {
        String status = data["AppInfo"][0]["app_status"];
        String message = data["AppInfo"][0]["app_msg"];

        setState(() {
          appStatus = status;
          appMessage = message;
          isLoading = false;
        });

        if (status != "I") {
          Future.microtask(() => context.goNamed(AppPages.CustomBottomNavBar));
        }
        return;
      }
    }

    setState(() {
      isLoading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white30, // Light Grey Background

      body: Center(
        child: isLoading
            ? CircularProgressIndicator()
            : (appStatus == "I"
            ? _buildBlockedAppScreen(context)
            : SizedBox()), // Agar "I" nahi hai toh empty widget
      ),
    );
  }

  Widget _buildBlockedAppScreen(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: Colors.black.withOpacity(0.6), // Dark Background Blur Effect
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8), // Smooth Corners
              ),
              color: Colors.white,
              elevation: 10,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, color: Colors.red, size: 50),
                    SizedBox(height: 16),
                    Text(
                      appMessage ?? "App is currently unavailable.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 20),
                    TextButton(
                      onPressed: () => checkAppStatus(), // API Ko Phir Se Call Karega
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.red, // Red Text
                      ),
                      child: Text(
                        "Try Again",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}