import 'package:hoprise/providers/loginProvider.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:hoprise/widgets/button.dart';
import 'package:hoprise/widgets/date_picker.dart';
import 'package:hoprise/widgets/error_utils.dart';
import 'package:hoprise/widgets/textfield.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../widgets/date_utils.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  bool isEnabled = false;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var user = provider.userModel;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        // actions: [
        //   IconButton(
        //       onPressed: () {
        //         isEnabled = !isEnabled;
        //         setState(() {});
        //       },
        //       icon:
        //           isEnabled ? const Icon(Icons.close) : const Icon(Icons.edit))
        // ],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: AppTheme.boxPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Personal Details',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              AppTheme.verticalSpacing(mul: 3),
              CustomTextFormField(
                hintText: 'Name',
                enabled: isEnabled,
                iconData: Icons.person_2_outlined,
                value: user?.name ?? "",
                onChanged: (val) {
                  provider.userModel?.name = val;
                  setState(() {});
                },
              ),
              AppTheme.verticalSpacing(),

              CustomTextFormField(
                hintText: 'Email',
                enabled: false,
                value: user?.email ?? "",
                iconData: Icons.email_outlined,
                onChanged: (val) {
                  provider.userModel?.email = val;
                  setState(() {});
                },
              ),
              AppTheme.verticalSpacing(),

              CustomTextFormField(
                hintText: 'Mobile',
                enabled: false,
                iconData: Icons.call,
                value: user?.mobile ?? "",
                onChanged: (val) {
                  provider.userModel?.mobile = val;
                  setState(() {});
                },
              ),
              AppTheme.verticalSpacing(),
              CustomTextFormField(
                hintText: 'Date',
                enabled: false,
                iconData: Icons.date_range,
                value: user?.dob ?? "",
                onChanged: (val) {
                  provider.userModel?.dob = val;
                  setState(() {});
                },
              ),
              // PickTimeWidget(
              //   title: 'Date of Birth',
              //   enabled: isEnabled,
              //   isFutureDate: false,
              //   isPreviousDate: true,
              //   onPickedDate: (val) {
              //     DateTime dob = val; // 'val' contains the selected date
              //     provider.userModel?.dob = DateFormat("dd/MM/yyyy").format(dob);
              //     setState(() {});
              //   },
              //   initialValue:
              //   DatesUtils.convertDateTime(user?.dob) ?? DateTime.now(),
              // ),
              AppTheme.verticalSpacing(),
              isEnabled
                  ? CustomDropDownButton(
                items: const ['Male', 'Female'],
                label: 'Select Gender',
                initialSelection: user?.gender ?? "Female",
                onSelect: (val) {
                  provider.userModel?.gender = val;
                  setState(() {});
                },
              )
                  : CustomTextFormField(
                value: user?.gender ?? "Female",
                iconData: Icons.girl_rounded,
                hintText: "Gender",
                enabled: isEnabled,
              ),
              AppTheme.verticalSpacing(mul: 3),
              if (isEnabled)
                CustomElevatedBtn(
                  onPressed: () async {
                    await provider.updateUserProfile();
                    isEnabled = false;
                    setState(() {});
                  },
                  text: 'Save Changes',
                  isBigSize: true,
                ),
            ],
          ),
        ),
      ),

    );
  }
}
