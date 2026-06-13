import 'package:hoprise/screens/Distributor/about_myself_screen/pancard_screen.dart';
import 'package:hoprise/screens/Distributor/about_myself_screen/passbook_screen.dart';
import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/stepper.dart';
import 'aadhar_card_screen.dart';

class KycUpdateScreen extends StatefulWidget {
  const KycUpdateScreen({super.key});

  @override
  State<KycUpdateScreen> createState() => _KycUpdateScreenState();
}

class _KycUpdateScreenState extends State<KycUpdateScreen> {
  int curStep = 0;

  void updateStep(int step) {
    setState(() {
      curStep = step;
    });
  }

  void nextStep() {
    setState(() {
      curStep = (curStep + 1) % 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget currentDetail;
    switch (curStep) {
      case 0:
        currentDetail = PancardScreen(onNext: nextStep);
        break;
      case 1:
        currentDetail = PassbookScreen(onNext: nextStep);
        break;
      case 2:
        currentDetail = AadharCardScreen(onNext: nextStep);
        break;
      default:
        currentDetail = PancardScreen(onNext: nextStep);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('UPLOAD KYC DOCUMENT'),
      ),
      body: Column(
        children: [
          AppTheme.verticalSpacing(mul: 3),
          Stack(
            children: [
              StepProgressView(
                curStep: curStep + 1,
                titles: [
                  'PAN Card',
                  'Cancelled Cheque\nBank Passbook',
                  'Aadhar Card Front'
                ],
                width: MediaQuery.of(context).size.width,
                activeColor: Color(0xFF2E5941),
                onStepTap: updateStep,
                textStyle: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold), // 👈 Blue Text
              ),
              Positioned.fill(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(3, (index) {
                    return Expanded(
                      child: InkWell(
                        onTap: () => updateStep(index),
                        child: Container(
                          color: Colors.transparent, // Invisible touch area
                          height: 50, // Adjust height as per step indicator
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
          Expanded(
            child: currentDetail,
          ),
          AppTheme.verticalSpacing(mul: 3),
        ],
      ),
    );
  }
}
