import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../constants/assets.dart';
import '../../../routing/app_pages.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../dashboard_screen.dart';

class UpifundSuccessfulscreen extends StatefulWidget {
  const UpifundSuccessfulscreen({super.key});

  @override
  State<UpifundSuccessfulscreen> createState() =>
      _UpifundSuccessfulscreenState();
}

class _UpifundSuccessfulscreenState extends State<UpifundSuccessfulscreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.teal.shade50,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ✅ App Logo
                  Image.asset(
                    Assets.appLogo,
                    height: 80,
                    width: 250,
                  ),
                  const SizedBox(height: 40),

                  // ✅ Animated Success Icon with Better UI
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Colors.green.shade400, Colors.teal.shade300],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.withOpacity(0.3),
                              blurRadius: 12,
                              spreadRadius: 2,
                              offset: const Offset(0, 5),
                            )
                          ],
                        ),
                        padding: const EdgeInsets.all(20),
                        child: const Icon(
                          Icons.check_circle,
                          color: Colors.white,
                          size: 80,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // ✅ Transaction Success Message with Better Typography
                  Text(
                    'Transaction Successful!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade800,
                    ),
                  ),
                  AppTheme.verticalSpacing(mul: 5),

                  // ✅ Custom Button with More Modern Look
                  SizedBox(
                    width: double.infinity,
                    child: CustomElevatedBtn(
                      onPressed: () {
                        context.pushNamed(AppPages.CustomBottomNavBar);
                      },
                      isBigSize: true,
                      text: 'Go To Dashboard',
                    ),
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