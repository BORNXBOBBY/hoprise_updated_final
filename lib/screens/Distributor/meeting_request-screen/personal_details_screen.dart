import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../model/order_list_model.dart';
import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/error_utils.dart';
import '../../../widgets/textfield.dart';

class PersonalDetailScreen extends StatefulWidget {
  final VoidCallback onNext;

  const PersonalDetailScreen({super.key, required this.onNext});

  @override
  State<PersonalDetailScreen> createState() => _PersonalDetailScreenState();
}

class _PersonalDetailScreenState extends State<PersonalDetailScreen> {
  late Future<List<AddMeetingReqModel>> _futureData; // Cache the Future

  @override
  void initState() {
    super.initState();
    _futureData = _fetchMeetingData(); // Fetch data once
  }

  Future<List<AddMeetingReqModel>> _fetchMeetingData() async {
    try {
      return await Provider.of<DistributorProvider>(context, listen: false).getaddnewmeetingdata();
    } catch (e) {
      return []; // Return an empty list if there's an error
    }
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Scaffold(
      body: Container(
        margin: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: FutureBuilder<List<AddMeetingReqModel>>(
            future: _futureData,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator()); // Loading indicator
              } else if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Something went wrong. Please try again.',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                );
              }

              // Data handling
              var profile = snapshot.data ?? [];
              String formattedReqDate = profile.isNotEmpty && profile[0].reqDate != null
                  ? DateFormat('yyyy-MM-dd').format(profile[0].reqDate!)
                  : '';

              return Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTheme.verticalSpacing(mul: 3),
                    CustomTextFormField(
                      hintText: 'Date of Requisition*',
                      enabled: false,
                      value: formattedReqDate.isNotEmpty ? formattedReqDate : 'Not available',
                      validator: (val) => val!.isEmpty ? 'Enter value' : null,
                    ),
                    AppTheme.verticalSpacing(),
                    CustomTextFormField(
                      hintText: 'ID No*',
                      enabled: false,
                      value: profile.isNotEmpty ? profile[0].username : 'Not available',
                      validator: (val) => val!.isEmpty ? 'Enter value' : null,
                    ),
                    AppTheme.verticalSpacing(),
                    CustomTextFormField(
                      hintText: 'Name of Distributor*',
                      enabled: false,
                      value: profile.isNotEmpty ? profile[0].distname : 'Not available',
                      validator: (val) => val!.isEmpty ? 'Enter value' : null,
                    ),
                    AppTheme.verticalSpacing(),
                    CustomTextFormField(
                      hintText: 'Present Rank*',
                      enabled: false,
                      value: profile.isNotEmpty ? profile[0].presentRank : 'Not available',
                      validator: (val) => val!.isEmpty ? 'Enter value' : null,
                    ),
                    AppTheme.verticalSpacing(),
                    CustomTextFormField(
                      hintText: 'Mobile Number*',
                      enabled: false, // Allow editing of mobile number
                      value: profile.isNotEmpty ? profile[0].mobileNo : '',
                      onChanged: (val) {
                        if (profile.isNotEmpty) {
                          profile[0].mobileNo = val; // Update locally
                        }
                      },
                      validator: (val) => val!.isEmpty ? 'Enter value' : null,
                    ),
                    AppTheme.verticalSpacing(),
                    CustomTextFormField(
                      hintText: 'Base Location/City*',
                      enabled: false,
                      value: profile.isNotEmpty ? profile[0].baseLocation : 'Not available',
                      validator: (val) => val!.isEmpty ? 'Enter value' : null,
                    ),
                    AppTheme.verticalSpacing(mul: 3),
                    CustomElevatedBtn(
                      onPressed: () {
                        if (!formKey.currentState!.validate()) return;
                        widget.onNext();
                        ErrorUtils.showSuccessSnackBar('Please Continue');
                      },
                      text: 'CONTINUE',
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}