// import 'package:dayjoyapp/screens/Distributor/meeting_request-screen/personal_details_screen.dart';
// import 'package:flutter/material.dart';
// import '../../../theme/app_theme.dart';
// import '../../../widgets/stepper.dart';
// import 'business_details_screen.dart';
// import 'local_leader_screen.dart';
// import 'meeting_detail_screen.dart';
//
// class AddNewRequestScreen extends StatefulWidget {
//   const AddNewRequestScreen({super.key});
//
//   @override
//   State<AddNewRequestScreen> createState() => _AddNewRequestScreenState();
// }
//
// class _AddNewRequestScreenState extends State<AddNewRequestScreen> {
//   int curStep = 0;
//
//   void updateStep(int step) {
//     setState(() {
//       curStep = step;
//     });
//   }
//
//   void nextStep() {
//     setState(() {
//       curStep = (curStep + 1) % 4;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     Widget currentDetail;
//     switch (curStep) {
//       case 0:
//         currentDetail = PersonalDetailScreen(onNext: nextStep);
//         break;
//       case 1:
//         currentDetail = BusinessDetailsScreen(onNext: nextStep);
//         break;
//       case 2:
//         currentDetail = LocalLeaderScreen(onNext: nextStep);
//         break;
//       case 3:
//         currentDetail = MeetingDetailScreen(onNext: nextStep);
//         break;
//       default:
//         currentDetail = PersonalDetailScreen(onNext: nextStep);
//     }
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('MEETING REQUISITION FORM'),
//       ),
//       body: Column(
//         children: [
//           AppTheme.verticalSpacing(mul: 3),
//           StepProgressView(
//             curStep: curStep + 1,
//             titles: ['Personal', 'Business', 'Local', 'Meeting'],
//             width: MediaQuery.of(context).size.width,
//             activeColor: Color(0xFF2E5941),
//             onStepTap: updateStep,
//           ),
//           Expanded(
//             child: currentDetail,
//           ),
//           AppTheme.verticalSpacing(mul: 3),
//         ],
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/stepper.dart';
import 'business_details_screen.dart';
import 'local_leader_screen.dart';
import 'meeting_detail_screen.dart';
import 'personal_details_screen.dart';

class AddNewRequestScreen extends StatefulWidget {
  const AddNewRequestScreen({super.key});

  @override
  State<AddNewRequestScreen> createState() => _AddNewRequestScreenState();
}

class _AddNewRequestScreenState extends State<AddNewRequestScreen> {
  int curStep = 0;

  // Variables to store leader details
  String leaderName = '';
  String leaderMobileNo = '';
  String leaderUsername = '';

  // Function to move to the next step with optional leader details
  void nextStep([String? name, String? mobile, String? username]) {
    setState(() {
      // If data is provided, update the state variables
      if (name != null) leaderName = name;
      if (mobile != null) leaderMobileNo = mobile;
      if (username != null) leaderUsername = username;

      curStep = (curStep + 1) % 4;
    });
  }

  // Function to update the step when clicking on Step Progress View
  void updateStep(int step) {
    setState(() {
      curStep = step;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Select the correct screen based on curStep
    Widget currentDetail;
    switch (curStep) {
      case 0:
        currentDetail = PersonalDetailScreen(onNext: nextStep);
        break;
      case 1:
        currentDetail = BusinessDetailsScreen(onNext: nextStep);
        break;
      case 2:
        currentDetail = LocalLeaderScreen(onNext: nextStep);
        break;
      case 3:
        currentDetail = MeetingDetailScreen(
          onNext: nextStep,
          leaderName: leaderName,
          leaderMobileNo: leaderMobileNo,
          leaderUsername: leaderUsername,
        );
        break;
      default:
        currentDetail = PersonalDetailScreen(onNext: nextStep);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('MEETING REQUISITION FORM'),
      ),
      body: Column(
        children: [
          AppTheme.verticalSpacing(mul: 3),
          StepProgressView(
            curStep: curStep + 1,
            titles: ['Personal', 'Business', 'Local', 'Meeting'],
            width: MediaQuery.of(context).size.width,
            activeColor: const Color(0xFF2E5941),
            onStepTap: updateStep,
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