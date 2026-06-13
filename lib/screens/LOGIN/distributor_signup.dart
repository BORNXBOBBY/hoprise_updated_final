import 'package:cached_network_image/cached_network_image.dart';

import 'package:hoprise/providers/loginProvider.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/distributor_provider.dart';
import '../../widgets/button.dart';
import '../../widgets/textfield.dart';
import 'accept_policy_signupscreen.dart';

class DistributorSignUpScreen extends StatefulWidget {
  const DistributorSignUpScreen({super.key});

  @override
  State<DistributorSignUpScreen> createState() =>
      _DistributorSignUpScreenState();
}

class _DistributorSignUpScreenState extends State<DistributorSignUpScreen> {
  String position = 'Left';
  String result = "";
  String mentorId = '';

  String sponsorId = '';
  String name = '';
  String sponsorName = '';
  String mobile = '';
  String email = '';



  final TextEditingController introducerNameController = TextEditingController();

  final TextEditingController sponsornameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var distributorProvider = Provider.of<DistributorProvider>(context);
    var data = distributorProvider.getdistno;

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
                height: context.screenHeight / 2,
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
              height: context.screenHeight / 1.5,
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
                        'Create account',
                        textAlign: TextAlign.start,
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppTheme.verticalSpacing(mul: 1),
                      const Text(
                        'Quickly create account',
                        textAlign: TextAlign.start,
                      ),
                      AppTheme.verticalSpacing(mul: 3),

                      // // AppTheme.verticalSpacing(mul: 3),
                      //
                      // CustomTextFormField(
                      //   hintText: 'Introducer ID (Mentorship)',
                      //   validator: (val) {
                      //     // val!.isEmpty ? 'Enter Mentor Id' : null,
                      //     if(val!.isEmpty){
                      //       return "Enter Introducer Id";
                      //     }
                      //     if (introducerNameController.text.isEmpty) {
                      //       return "Invalid Introducer ID";
                      //     }
                      //     return null;
                      //   } ,
                      //   value: mentorId,
                      //   onChanged: (val) async {
                      //     setState(() => mentorId = val);
                      //     await distributorProvider.fetchDistnodata(userId: val);
                      //     if (distributorProvider.getdistno.isNotEmpty) {
                      //       setState(() {
                      //         introducerNameController.text = distributorProvider.getdistno[0].distname;
                      //       });
                      //     } else {
                      //       setState(() {
                      //         introducerNameController.text =  '';
                      //       });
                      //     }
                      //   },
                      // ),
                      // AppTheme.verticalSpacing(mul: 1),
                      // CustomTextFormField(
                      //   enabled: false,
                      //   hintText: 'Introducer Name',
                      //   controller: introducerNameController,
                      //   // length: 10,
                      //   validator: (val) {
                      //     if (val!.isEmpty) {
                      //       return 'Enter Introducer Name';
                      //     }
                      //     return null;
                      //   },
                      //   // value: introducername,// Null safety check
                      //
                      // ),
                      AppTheme.verticalSpacing(mul: 1),
                      CustomTextFormField(
                        hintText: 'Sponsor ID (Placement)',
                        validator: (val) {
                          if (val!.isEmpty) {
                            return 'Enter Sponsor Id';
                          }
                          if (sponsornameController.text.isEmpty) {
                            return 'Invalid Sponsor ID';
                          }
                          return null;
                        },
                        value: sponsorId,
                        onChanged: (val)async{
                          sponsorId = val;
                          await distributorProvider.fetchDistnodata(userId: val);

                          // Update Introducer Name
                          if (distributorProvider.getdistno.isNotEmpty) {
                            setState(() {
                              sponsornameController.text = distributorProvider.getdistno[0].distname;

                            });
                          } else {
                            setState(() {
                              sponsornameController.text =  '';
                            });
                          }
                        },
                        // length: 10,
                      ),
                      AppTheme.verticalSpacing(mul: 1),
                      CustomTextFormField(
                        enabled: false,
                        hintText: 'Sponsor Name',
                        controller: sponsornameController,
                        // length: 10,
                        validator: (val) {
                          if (val!.isEmpty) {
                            return 'Enter Sponsor Name';
                          }
                          if(val==sponsornameController)

                            return null;
                        },
                        // value: sponsorName,
                        onChanged: (val) {
                          sponsorName = val;
                          setState(() {});
                        },
                      ),
                      AppTheme.verticalSpacing(mul: 1),
                      Container(
                        // height: 100,
                        padding:
                        EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(AppTheme.radius),

                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Placement',
                              style: context.textTheme.labelLarge?.copyWith(
                                color: Color(0xFF8189B0),
                              ),
                            ),
                            Row(
                              children: [
                                Radio(
                                  // title: Text('Left'),
                                  value: 'Left',
                                  groupValue: position,
                                  onChanged: (value) {
                                    setState(() {
                                      position = value!;
                                    });
                                  },
                                ),
                                Text('Left'),
                              ],
                            ),
                            Row(
                              children: [
                                Radio(
                                  value: 'Right',
                                  groupValue: position,
                                  onChanged: (value) {
                                    setState(() {
                                      position = value!;
                                    });
                                  },
                                ),
                                Text('Right'),
                              ],
                            ),
                          ],
                        ),
                      ),

                      CustomElevatedBtn(
                        onPressed: () async {
                          if (!formKey.currentState!.validate()) return;

                          // Fetch distno using Sponsor ID
                          await distributorProvider.fetchDistnodata(userId: sponsorId);
                          if (distributorProvider.getdistno.isNotEmpty) {
                            String distno = distributorProvider.getdistno[0].distno;
                            var res = await distributorProvider.fetchPlacementStatusdata(
                              joinside: position,
                              distno: distno,
                            );
                            if (res.statusCode == 200) {
                              // If success, pop the screen
                              Navigator.push(context,MaterialPageRoute(builder:(context)=>
                                  // AcceptPolicyScreen(
                                  //   sponsorid: sponsorId,
                                  //   mentorid:sponsorId ,
                                  //   mentorname: sponsornameController.text,
                                  //   sponsorname: sponsornameController.text,
                                  //   Placement:position ,
                                  // )
                              AcceptPolicyScreen(
                                sponsorid: sponsorId,
                                mentorid: sponsorId, // agar same hai, warna mentorId use karo
                                sponsorname: sponsornameController.text,
                                mentorname: sponsornameController.text,
                                placement: position,
                                mobile: mobile,
                                email: email,
                              )
                              ));
                            }
                            else if (res.statusCode == 404) {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text("Info"),
                                  content: Text("Already exists in ${position} side."),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text("OK"),
                                    ),
                                  ],
                                ),
                              );
                            }
                          }
                        },
                        text: 'Next',
                        isBigSize: true,
                      ),

                      AppTheme.verticalSpacing(mul: 2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Already have an account ?',
                            textAlign: TextAlign.center,
                          ),
                          CustomTextBtn(
                              onPressed: () {
                                context.pop();
                              },
                              text: 'Sign In')
                        ],
                      )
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