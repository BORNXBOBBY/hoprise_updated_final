import 'dart:io';
import 'package:flutter/foundation.dart';
import 'dart:ui' as ui;
import 'package:hoprise/providers/distributor_provider.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../constants/assets.dart';
import '../../../providers/loginProvider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_appbar.dart';

class IDCardScreen extends StatefulWidget {
  const IDCardScreen({super.key});

  @override
  State<IDCardScreen> createState() => _IDCardScreenState();
}

class _IDCardScreenState extends State<IDCardScreen> {
  bool isBackCard = false;
  Uint8List? memoryImageData;

  static GlobalKey paintKey = GlobalKey();

  void takeScreenshot() async {
    RenderRepaintBoundary boundary =
    paintKey.currentContext?.findRenderObject() as RenderRepaintBoundary;
    ui.Image image = await boundary.toImage(pixelRatio: 3.0);
    ByteData? bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    memoryImageData = bytes!.buffer.asUint8List();
    setState(() {});
    print(memoryImageData);
    if (memoryImageData!.isNotEmpty) {
      final directory = await getApplicationDocumentsDirectory();
      final imagePath = await File('${directory.path}/image.png').create();
      await imagePath.writeAsBytes(memoryImageData!);
      await Share.shareXFiles([XFile(imagePath.path)]);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await context.read<DistributorProvider>().fetchMySelfDetails();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    var provider = Provider.of<LoginProvider>(context);
    final dashboardDetails = distributorProvider.dashboardMyDetails;
    final profile = provider.distributorUserProfile;

    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white54,
            appBar: CustomAppbarWidget(
              isBack: true,
              context: context,
              onPressed: () {
                context.pop();
              },
              title: 'ID Card',
            ),
            body: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isBackCard = !isBackCard;
                          });
                        },
                        child: Padding(
                          padding: EdgeInsets.all(10.0),
                          child: Column(
                            children: [
                              AppTheme.verticalSpacing(mul: 5),
                              Container(
                                child: Stack(
                                  fit: StackFit.loose,
                                  children: [
                                    Image.asset(
                                      Assets.idcard,
                                      fit: BoxFit.cover,
                                    ),
                                    Positioned.fill(
                                      child: Padding(
                                        padding: EdgeInsets.all(10),
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          children: [
                                            SizedBox(height: 10),
                                            Image.asset(
                                              Assets.appLogo,
                                              height: 50,
                                              width: 200,
                                            ),
                                            Column(
                                              children: [
                                                AppTheme.verticalSpacing(),
                                                Container(
                                                  height: 130,
                                                  width: 130,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                        color: Color(0xFFFB6B31),
                                                        width: 5),
                                                  ),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                    BorderRadius.circular(100),
                                                    child: Image.network(
                                                      dashboardDetails
                                                          ?.profilePhoto ??
                                                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQuALNZNOBleAkB5DNCKXvuDDER1pLckkLDb_v4pzDsshD_f3DKY1_PUpRG3vuM1faqrxo&usqp=CAU',
                                                      fit: BoxFit.fill,
                                                      errorBuilder: (context, error,
                                                          stackTrace) {
                                                        return Center(
                                                            child:
                                                            Icon(Icons.error));
                                                      },
                                                    ),
                                                  ),
                                                ),
                                                AppTheme.verticalSpacing(),
                                                Text(
                                                  dashboardDetails?.name ??
                                                      'Name not available',
                                                  style: context
                                                      .textTheme.headlineSmall
                                                      ?.copyWith(
                                                    color:
                                                    context.colorScheme.primary,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                                Text(
                                                  dashboardDetails?.username ??
                                                      'UserName not available',
                                                  style: context
                                                      .textTheme.titleMedium
                                                      ?.copyWith(
                                                    color: context
                                                        .colorScheme.secondary,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                                AppTheme.verticalSpacing(),
                                                Column(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Icon(Icons.call,
                                                            color:
                                                            Color(0xFF2E5941),
                                                            size: 20),
                                                        SizedBox(width: 5),
                                                        Text("${profile?.mobile}"),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        Icon(Icons.mail,
                                                            color:
                                                            Color(0xFF2E5941),
                                                            size: 20),
                                                        SizedBox(width: 5),
                                                        Text("info@hoprise.com"),
                                                      ],
                                                    ),
                                                    // Row(
                                                    //   children: [
                                                    //     Icon(Icons.verified,
                                                    //         color:
                                                    //             Color(0xFF2E5941),
                                                    //         size: 20),
                                                    //     SizedBox(width: 5),
                                                    //     Text(
                                                    //         "FSSAI: 10020013002442"),
                                                    //   ],
                                                    // ),
                                                    Row(
                                                      children: [
                                                        Icon(Icons.location_on,
                                                            color:
                                                            Color(0xFF2E5941),
                                                            size: 20),
                                                        SizedBox(width: 5),
                                                        Text(
                                                            "Hoprise Wellness Private Limited."),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        SizedBox(width: 25),
                                                        Expanded(
                                                          child: Text(
                                                              "3/231 Sukhadiya Nagar, Bhilwara,RAJASTHAN, Rajasthan 311001"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ))));
  }
}