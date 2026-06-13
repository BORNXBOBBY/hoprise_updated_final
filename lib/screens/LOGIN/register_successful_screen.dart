import 'package:hoprise/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../constants/assets.dart';
import '../../model/user_model.dart';
import '../../routing/app_pages.dart';
import '../../widgets/button.dart';

class RegistrationSuccessScreen extends StatelessWidget {
  final List<RegisterSuccessfulModel> responseData;

  const RegistrationSuccessScreen({super.key, required this.responseData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Registration Successful'),
        centerTitle: true,
        // backgroundColor: Colors.teal,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Center(
                    child: Image.asset(
                      Assets.appLogo,
                      height: 80,
                      width: 250,
                    ),
                  ),
                  SizedBox(height: 30),
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.green.shade100,
                    child: Icon(Icons.check_circle, color: Colors.green, size: 60),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'You are successfully registered',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade700,
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.all(16),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),

                    ),
                    child: Column(
                      children: responseData.map((user) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Name : ${user.name}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Username : ${user.username}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Password : ${user.password}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.redAccent,
                              ),
                            ),
                            if (responseData.indexOf(user) != responseData.length - 1)
                              Divider(thickness: 1, color: Colors.grey.shade400),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  AppTheme.verticalSpacing(mul: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: CustomElevatedBtn(
                          onPressed: () {
                            context.pushNamed(AppPages.distributorLogin);
                          },
                          text: 'Login Now',
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: CustomElevatedBtn(
                          onPressed: () {
                            context.pushNamed(AppPages.distributorSignUp);
                          },
                          text: 'Sign up',
                        ),
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}