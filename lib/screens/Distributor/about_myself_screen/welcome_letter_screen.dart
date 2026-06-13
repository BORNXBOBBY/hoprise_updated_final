import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../constants/assets.dart';
import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_appbar.dart';

class WelcomeLetterScreen extends StatefulWidget {
  const WelcomeLetterScreen({super.key});

  @override
  State<WelcomeLetterScreen> createState() => _WelcomeLetterScreenState();
}

class _WelcomeLetterScreenState extends State<WelcomeLetterScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<DistributorProvider>().fetchMySelfDetails();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final dashboardDetails = distributorProvider.dashboardMyDetails;
    var provider = Provider.of<LoginProvider>(context);
    var profile = provider.distributorUserProfile;
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppbarWidget(
          context: context,
          title: 'Welcome Letter',
          onPressed: () {
            context.pop();
          },
        ),
        body: Container(
          margin: EdgeInsets.all(12),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  Assets.appLogo,
                  height: 60,
                  width: 200,
                ),
                AppTheme.verticalSpacing(mul: 2),
                Html(data: """
               <p style="text-align: justify;">To,</p>
      <p style="text-align: justify;"><strong>${profile?.distname}</strong></p>
      <p style="text-align: justify;">${profile?.address}</p>
      <p style="text-align: justify;"><strong>Dear Mr. / Mrs.</strong></p>
      
      
      <p style="text-align: justify;">Congratulations on becoming an Independent Distributor with <strong>Hoprise Wellness Private Limited</strong></p>
     
      <p style="text-align: justify;">We heartily welcome you to become a part of our Hoprise Family. We wish to assure you that you have taken the right decision to not only join the fastest but the most unique business opportunity in the world, which can be successfully accomplished at your own home.</p>
     
     
     
      <p style="text-align: justify;">Your login details are as mentioned below:</p>
      <p style="text-align: justify;"><strong>User ID : ${dashboardDetails?.username ?? 'Loading...'}</strong></p>
      <p style="text-align: justify;"><strong>Password : ${dashboardDetails?.password ?? 'Loading...'}</strong></p>
      
      <p style="text-align: justify;">Hoprise Wellness Private Limited is a company that offers a Revenue Sharing Program focusing on building customer relations.</p>
     
      <p style="text-align: justify;">We are confident that you will receive gratification for your involvement with Hoprise Wellness Private Limited, and we wish you success with us.</p>
     
      <p style="text-align: justify;">Let’s move towards building a successful story with Hoprise Wellness Private Limited.</p>
    
      <p style="text-align: justify;">Please Note: We are providing you an opportunity to earn money, which is optional. Your earnings will depend directly on the amount of effort you put into developing your own business with us.</p>
                    <p>With Regards,</p>
                    <p>Managing Director</p>
                    <p>Hoprise Wellness Private Limited</p>
                    
                   <p style="text-align: justify;">Acceptance & Declaration</p>
      <p style="text-align: justify;">I hereby solemnly declare that the business concept has been explained to me in my vernacular language by my sponsor. I further declare that I have myself read and understood the terms and conditions of membership and agree with them and shall abide by these on my registration as Independent Distributor.</p>
      
      
      <p style="text-align: justify;">For becoming a registered Independent Distributor in Hoprise Wellness Private Limited please print this letter and upload in your KYC section.</p>
      <p style="text-align: justify;">After verification you will become a registered Independent Distributor with Hoprise Wellness.</p>
      <p style="text-align: justify;">Welcome to our family. Let’s start your journey together.</p>
      
      <p style="text-align: right;"><strong>Admin Off:</strong> Hoprise Wellness Private Limited</p>
      <p style="text-align: right;">3/231 Sukhadiya Nagar, Bhilwara,RAJASTHAN</p>
     <p style="text-align:  right;">Rajasthan 311001</p>

                    
                    
                    
                 
                    
                """),
              ],
            ),
          ),
        ),
      ),
    );
  }
}