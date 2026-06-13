// import 'package:dayjoyapp/screens/MY_ACCOUNT/address_screen.dart';
// import 'package:dayjoyapp/theme/app_theme.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
//
// import '../../routing/app_pages.dart';
// import '../../widgets/button.dart';
//
// class PaymentScreens extends StatefulWidget {
//   const PaymentScreens({super.key});
//
//   @override
//   State<PaymentScreens> createState() => _PaymentScreensState();
// }
//
// class _PaymentScreensState extends State<PaymentScreens> {
//   int _index = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Container(
//         // margin: AppTheme.boxPadding,
//         child: Stepper(
//           type: StepperType.horizontal,
//           currentStep: _index,
//           onStepCancel: () {
//             if (_index > 0) {
//               setState(() {
//                 _index -= 1;
//               });
//             }
//           },
//           onStepContinue: () {
//             setState(() {
//               _index += 1;
//             });
//           },
//           controlsBuilder: (context, details) {
//             return Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // if (_index != 0)
//                   Expanded(
//                     child: CustomElevatedBtn(
//                       onPressed: _index != 0 ? details.onStepCancel : null,
//                       text: 'back'.toUpperCase(),
//                       isBigSize: true,
//                     ),
//                   ),
//                   AppTheme.horizontalSpacing(),
//                   Expanded(
//                     child: CustomElevatedBtn(
//                       onPressed: details.onStepContinue,
//                       text: _index == 4 ? 'Submit' : 'next'.toUpperCase(),
//                       isBigSize: true,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//           steps: [
//             Step(
//               label: Text('Billing address'),
//               state: StepState.indexed,
//               isActive: _index > 0,
//               title: Text(''),
//               content: Container(
//                   height: context.screenHeight, child: AddressScreen()),
//             ),
//             const Step(
//                 label: Text('Place Order'),
//                 title: Text(''),
//                 state: StepState.indexed,
//                 content: Text('')),
//           ],
//         ),
//       ),
//     );
//   }
// }
