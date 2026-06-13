import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../constants/assets.dart';
import 'package:hoprise/widgets/custom_shapes.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/routing/app_pages.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  late PageController _controller;
  int currentIndex = 0;

  final List<Map<String, String>> onboard = [
    {
      "image": Assets.onboard1,
      "title": 'Herbal Wellness Solutions',
      "subtitle":
          'Apni sehat aur immunity ko herbal products ke saath natural tarike se improve karein. 100% natural aur safe solutions ke saath apna lifestyle better banayein.',
    },
    {
      "image": Assets.onboard2,
      "title": 'Healthcare Knowledge & Training',
      "subtitle":
          'Herbal aur medicare products ke use aur benefits ke baare me complete training payein. Expert guidance ke saath apne business aur health dono ko grow karein.',
    },
    {
      "image": Assets.onboard3,
      "title": 'Financial Growth with Medicare',
      "subtitle":
          'Herbal aur medicare business ke saath flexible timing, unlimited earning potential aur apni health aur wealth dono ko secure karein.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: onboard.length,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    Positioned(
                      child: ClipPath(
                        clipper: OnboardCardClipper(),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: Image.asset(
                            onboard[index]['image']!,
                            height: MediaQuery.of(context).size.height / 1.7,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              onboard[index]['title']!,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            AppTheme.verticalSpacing(mul: 3),
                            Text(
                              onboard[index]['subtitle']!,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              onboard.length,
              (idx) => Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.all(4),
                height: 10,
                width: 10,
                decoration: BoxDecoration(
                  color: currentIndex == idx ? Color(0xFF2E5941) : Colors.grey,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          AppTheme.verticalSpacing(mul: 2),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: SizedBox(
              width: double.infinity,
              child: CustomElevatedBtn(
                onPressed: () {
                  if (currentIndex == onboard.length - 1) {
                    // context.go(AppPages.customerSelection);
                    context.go(AppPages.CustomBottomNavBar);
                  } else {
                    _controller.nextPage(
                      duration: Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                text: 'Get Started',
                isBigSize: true,
              ),
            ),
          ),
          AppTheme.verticalSpacing(mul: 3),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
