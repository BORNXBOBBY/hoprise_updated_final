import 'package:hoprise/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/loginProvider.dart';
import '../../routing/app_pages.dart';
import '../../theme/app_theme.dart';
import '../../widgets/textfield.dart';

class UserDeleteScreen extends StatefulWidget {
  const UserDeleteScreen({super.key});

  @override
  State<UserDeleteScreen> createState() => _UserDeleteScreenState();
}

class _UserDeleteScreenState extends State<UserDeleteScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _showDeleteDialog() async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirm Deletion"),
        content: const Text("Are you sure you want to delete your account?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text("Yes"),
          ),
        ],
      ),
    );

    if (shouldDelete == true) {
      _handleDelete();
    }
  }

  Future<void> _handleDelete() async {
    final provider = Provider.of<LoginProvider>(context, listen: false);
    final username = _nameController.text.trim();

    setState(() => isLoading = true);

    try {
      final response = await provider.getUserDeleteAccount(username: username);

      // Show the response message using a toast/snackbar
      final message = response.message ?? response.data.toString();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      }

      // Navigate if status is 200
      if (response.statusCode == 200 && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Account deleted successfully')),
        );
        context.pushReplacement(AppPages.onboard);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error: Unable to process request')),
        );
      }
    }

    setState(() => isLoading = false);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Delete Profile')),
      body: SingleChildScrollView(
        padding: AppTheme.boxPadding,
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Delete Account',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              AppTheme.verticalSpacing(mul: 3),

              CustomTextFormField(
                hintText: 'Enter Username',
                iconData: Icons.person_2_outlined,
                controller: _nameController,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Please enter your username';
                  }
                  return null;
                },
              ),

              AppTheme.verticalSpacing(mul: 2),

              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : CustomElevatedBtn(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    _showDeleteDialog(); // Show alert before delete
                  }
                },
                text: 'Delete Account',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
