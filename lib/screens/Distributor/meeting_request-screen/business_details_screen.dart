import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/textfield.dart';

class BusinessDetailsScreen extends StatelessWidget {
  final Function( String, String) onNext;

  const BusinessDetailsScreen({super.key, required this.onNext});
  // final VoidCallback onNext;
  // const BusinessDetailsScreen({required this.onNext, super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController totalactivatedidController = TextEditingController();
    final TextEditingController lastpayoutController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return Scaffold(
      body: Container(
        margin: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: FutureBuilder<List<AddMeetingReqModel>>(
            // Here we call the method that now returns Future<List<AddMeetingReqModel>>
            future: Provider.of<DistributorProvider>(context, listen: false).getaddnewmeetingdata(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator()); // Loading indicator
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}')); // Handle error
              } else {
                // Check if there is no data
                var profile = snapshot.data ?? []; // Default to an empty list if no data
                return Form(
                  key: formKey,  // Attach formKey to the Form widget
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppTheme.verticalSpacing(mul: 3),
                      CustomTextFormField(
                      //  controller: totalactivatedidController,
                        hintText: 'Total Activated ID*',
                        enabled: false,
                        value: profile.isNotEmpty ? profile[0].totalActiveId.toString() : null, // Use the formatted date or empty if no data
                        validator: (val) {
                          if (val!.isEmpty) {
                            return 'Enter value';
                          }
                          return null;
                        },
                      ),
                      AppTheme.verticalSpacing(),
                      CustomTextFormField(
                       // controller: lastpayoutController,
                        hintText: 'Last Month Payout*',
                        enabled: false,
                        value: profile.isNotEmpty  ? profile[0].lastMonthPayout?.toStringAsFixed(1) : null, // Set to null if no data
                        validator: (val) {
                          if (val!.isEmpty) {
                            return 'Enter value';
                          }
                          return null;
                        },
                      ),

                      AppTheme.verticalSpacing(mul: 3),
                      CustomElevatedBtn(
                        onPressed: () {
                          // Validate the form
                          if (!formKey.currentState!.validate()) return;
                          String totalActivatedId = profile[0].totalActiveId.toString();
                          String lastMonthPayout = profile[0].lastMonthPayout?.toStringAsFixed(1) ?? '';
                          onNext(totalActivatedId, lastMonthPayout);
                          ErrorUtils.showSuccessSnackBar('Please Continue');
                        },
                        text: 'CONTINUE',
                      ),
                    ],
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
    // return const Placeholder();
  }
}