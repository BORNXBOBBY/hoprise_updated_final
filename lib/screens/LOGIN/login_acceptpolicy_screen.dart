import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../../constants/assets.dart';
import '../../providers/shopping_provider.dart';
import '../../services/app_services.dart';
import '../../theme/app_theme.dart';
import '../../widgets/button.dart';
import '../../widgets/textfield.dart';
import 'package:http/http.dart' as http;

import 'login_otpverify_screen.dart';
class LoginAcceptPolicyScreen extends StatefulWidget {
  final String mobile;
  final String email;
  final String username;

  const LoginAcceptPolicyScreen({super.key, required this.mobile, required this.email, required this.username});



  @override
  State<LoginAcceptPolicyScreen> createState() => _LoginAcceptPolicyScreenState();
}

class _LoginAcceptPolicyScreenState extends State<LoginAcceptPolicyScreen> {
  bool isChecked = false;
  bool isCheckedValid = true;
  bool isEmailEditable = false;
  bool isEmailUpdated = false; // Track email change
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController(text: widget.email);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ShoppingProvider>().getHomeDataList();
    });
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var policyLinks = provider.homeDataModel?.policyLink ?? [];

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Center(
                    child: Image.asset(
                      Assets.appLogo,
                      height: 60,
                      width: 200,
                    ),
                  ),
                  AppTheme.verticalSpacing(mul: 3),
                  Text("Mobile No & Email Id",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  AppTheme.verticalSpacing(mul: 4),
                  CustomTextFormField(
                    value: widget.mobile,
                    enabled: false,
                    hintText: ' Mobile No.',
                    validator: (val) {
                      if (val!.isEmpty) {
                        return 'Please Enter Mobile No';
                      }
                      if (val.length != 10) {
                        return 'Please enter a valid 10-digit mobile number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Email Input
                  CustomTextFormField(
                    enabled: isEmailEditable,
                    controller: emailController,
                    hintText: 'Email Id',
                    validator: (val) {
                      if (val!.isEmpty) {
                        return 'Please Enter Email Id';
                      }
                      String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
                      RegExp regex = RegExp(pattern);
                      if (!regex.hasMatch(val)) {
                        setState(() {
                          isEmailEditable = true; // Enable field if email format is incorrect
                        });
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                    onChanged: (val) {
                      setState(() {
                        isEmailUpdated = val != widget.email; // Check if email changed
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Checkbox
                  Row(
                    children: [
                      Checkbox(
                        checkColor: Colors.white,
                        value: isChecked,
                        side: BorderSide.none,
                        shape: const RoundedRectangleBorder(side: BorderSide.none),
                        fillColor: MaterialStateProperty.all(Colors.grey),
                        onChanged: (value) {
                          setState(() {
                            isChecked = value!;
                            isCheckedValid = true;
                          });
                        },
                      ),
                      const Text("I've read and accept all the policy"),
                    ],
                  ),

                  if (!isCheckedValid)
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Please accept the policy to continue',
                          style: TextStyle(color: Colors.red, fontSize: 13),
                        ),
                      ),
                    ),
                  AppTheme.verticalSpacing(mul: 1),

                  // Policy Links List
                  ...policyLinks.map((policy) {
                    return ListTile(
                      visualDensity: VisualDensity(vertical: -4),
                      contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                      leading: const Icon(Icons.arrow_circle_right, color: Colors.red),
                      title: Text(
                        policy.linkName,
                        style: const TextStyle(color: Colors.blue),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WebViewScreen(
                              url: policy.linkUrl,
                              title: policy.linkName,
                            ),
                          ),
                        );
                      },
                    );
                  }).toList(),

                  AppTheme.verticalSpacing(mul: 3),

                  // Next Button
                  CustomElevatedBtn(
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) return;
                      if (!isChecked) {
                        setState(() {
                          isCheckedValid = false;
                        });
                        return;
                      }

                      String emailStatus = isEmailUpdated ? 'Y' : 'N';

                      print("Email Updated: $emailStatus");
                      print("Form submitted successfully!");
                      Navigator.push(context,MaterialPageRoute(builder:(context)=>
                          LoginOtpverifyScreen(
                            email: widget.email,
                            mobileno: widget.mobile,
                            status: emailStatus,
                            username: widget.username,
                          )));
                    },
                    text: 'Next',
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



class WebViewScreen extends StatefulWidget {
  final String url;
  final String title;

  const WebViewScreen({super.key, required this.url, required this.title});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  String? filePath;
  bool isLoading = true;
  final _apiClient = APIService.ApiClient();
  @override
  void initState() {
    super.initState();
    _fetchAndOpenPDF();
  }

  /// Fetch the PDF URL from the API
  Future<void> _fetchAndOpenPDF() async {
    try {
      // Call the fetchPriceList method to get the URL from API
      String? pdfUrl = widget.url;

      if (pdfUrl != null) {
        await _downloadAndOpenPDF(pdfUrl);
      } else {
        setState(() {
          isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to load PDF URL")),
        );
      }
    } catch (e) {
      print("Error fetching PDF URL: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  /// Download the PDF file from the URL and display it
  Future<void> _downloadAndOpenPDF(String pdfUrl) async {
    try {
      final response = await http.get(Uri.parse(pdfUrl));

      if (response.statusCode == 200) {
        final dir = await getApplicationDocumentsDirectory();
        final file = File("${dir.path}/price_list.pdf");

        await file.writeAsBytes(response.bodyBytes);

        setState(() {
          filePath = file.path;
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to download PDF")),
        );
      }
    } catch (e) {
      print("Error downloading PDF: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : filePath != null
          ? PDFView(filePath: filePath!)
          : const Center(child: Text("Failed to load PDF")),
    );
  }
}