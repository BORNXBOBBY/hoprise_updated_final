import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/distributor_provider.dart';
import '../../../providers/loginProvider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/button.dart';
import '../../../widgets/file_picker.dart';
import '../../../widgets/textfield.dart';

class ConsumerSaleScreen extends StatefulWidget {
  const ConsumerSaleScreen({super.key});

  @override
  State<ConsumerSaleScreen> createState() => _ConsumerSaleScreenState();
}

class _ConsumerSaleScreenState extends State<ConsumerSaleScreen> {
  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    final distributorProvider =
        Provider.of<DistributorProvider>(context, listen: false);

    distributorProvider.fetchProductList();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LoginProvider>(context);
    var profile = provider.distributorUserProfile;
    var distributorProvider = Provider.of<DistributorProvider>(context);

    var productView = distributorProvider.getProductListModel;
    return Scaffold(
      appBar: AppBar(
        title: const Text('CREATE NEW BILL'),
      ),
      body: Container(
        margin: AppTheme.boxPadding,
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  key: UniqueKey(),
                  hintText: 'Date',
                  enabled: false,
                  onChanged: (val) {
                    provider.distributorUserProfile?.dob = val;
                    setState(() {});
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: profile?.dob ?? "",
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  key: UniqueKey(),
                  hintText: 'Name',

                  onChanged: (val) {
                    setState(() {});
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: '',
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  key: UniqueKey(),
                  hintText: 'Mobile',

                  onChanged: (val) {
                    setState(() {});
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: '',
                ),
                AppTheme.verticalSpacing(),
                CustomDropDownButton(
                  items: productView.map((e) => e.displayName).toList(),
                  label: "Select Product",
                  initialSelection: distributorProvider.currentProductList,
                  onSelect: (val) async {
                    distributorProvider.currentProductList = val;
                    await context
                        .read<DistributorProvider>()
                        .fetchProductList();
                  },
                ),

                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  hintText: 'Sale Price*',
                  onChanged: (val) {
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: '',
                ),
                AppTheme.verticalSpacing(),
                CustomTextFormField(
                  key: UniqueKey(),
                  hintText: 'Quantity',

                  onChanged: (val) {
                    setState(() {});
                    print(val);
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Enter value';
                    }
                    return null;
                  },
                  value: '',
                ),
                AppTheme.verticalSpacing(mul: 3),
                CustomElevatedBtn(
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;
                  },
                  text: 'Add',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
