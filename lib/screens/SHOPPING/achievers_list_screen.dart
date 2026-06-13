import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'dart:ui';


import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:hoprise/constants/assets.dart';
import 'package:hoprise/providers/shopping_provider.dart';
import 'package:hoprise/routing/app_pages.dart';
import 'package:hoprise/theme/app_theme.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class AchieversListScreen extends StatefulWidget {
  const AchieversListScreen({this.id = "", super.key});

  final String id;

  @override
  State<AchieversListScreen> createState() => _AchieversListScreenState();
}

class _AchieversListScreenState extends State<AchieversListScreen> {
  @override
  void initState() {
    // TODO: implement initState
    context.read<ShoppingProvider>().getAchieversList(widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var list = provider.achieversDetailList;
    return Scaffold(
      body: Container(
          height: context.screenHeight,
          width: context.screenWidth,
          decoration: BoxDecoration(
              image: DecorationImage(
            image: AssetImage(
              Assets.achiever,
            ),
            fit: BoxFit.cover,
          )),
          child: Column(
            children: [
              AppTheme.verticalSpacing(mul: 3),
              Row(
                // mainAxisAlignment: MainAxisAlignment.s,
                children: [
                  IconButton(
                      onPressed: () {
                        context.pop();
                      },
                      icon: Icon(
                        Icons.adaptive.arrow_back_outlined,
                      )),
                  Text(
                    'Achievers',
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  )
                ],
              ),
              Container(
                height: context.screenHeight - 80,
                width: context.screenWidth,
                child: ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) => Container(
                    margin: AppTheme.boxPadding,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppTheme.radius),
                    ),
                    child: ListTile(
                        onTap: () {
                          provider.currentBannerUser = list[index];
                          context.pushNamed(AppPages.achieversListBanner);
                        },
                        leading: Container(
                          height: 30,
                          width: 30,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey),
                            // borderRadius: BorderRadius.circular(AppTheme.radius),
                          ),
                          child: Text('${index + 1}'),
                        ),
                        trailing: CircleAvatar(
                          backgroundColor: Colors.white,
                          child: ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(AppTheme.radius * 3),
                              child: Image.network(
                                list[index].profileImgUrl ?? "",
                                fit: BoxFit.contain,
                              )),
                        ),
                        title: Text(
                          list[index].name,
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        )),
                  ),
                ),
              ),
            ],
          )),
    );
  }
}

class AchieversListBanner extends StatefulWidget {
  const AchieversListBanner({super.key});

  @override
  State<AchieversListBanner> createState() => _AchieversListBannerState();
}

class _AchieversListBannerState extends State<AchieversListBanner> {
  GlobalKey<State<StatefulWidget>> widget1RenderKey =
      GlobalKey<State<StatefulWidget>>();

  void downloadTransactionReceipt() async {
    final boundary = widget1RenderKey.currentContext?.findRenderObject()
        as RenderRepaintBoundary?;
    final image = await boundary?.toImage();
    final byteData = await image?.toByteData(format: ImageByteFormat.png);
    final imageBytes = byteData?.buffer.asUint8List();
    if (imageBytes != null) {
      final directory = await getApplicationDocumentsDirectory();
      final imagePath =
          await File('${directory.path}/container_image.png').create();
      await imagePath.writeAsBytes(imageBytes);
      Share.shareXFiles([XFile(imagePath.path)]);
    }
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ShoppingProvider>(context);
    var banner = provider.currentBannerUser;
    return Scaffold(
      body: Stack(children: [
        RepaintBoundary(
          key: widget1RenderKey,
          child: Container(
            height: context.screenHeight,
            width: context.screenWidth,
            decoration: const BoxDecoration(
                image: DecorationImage(
              image: AssetImage(
                Assets.congratulations,
              ),
              fit: BoxFit.cover,
            )),
            child: Padding(
              padding: AppTheme.boxPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Assets.appLogo2,
                    height: 80,
                  ),
                  AppTheme.verticalSpacing(mul: 5),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        Assets.badge,
                        height: 350,
                        width: 350,
                      ),
                      Positioned(
                          bottom: 75,
                          left: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 100,
                            child: ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(AppTheme.radius * 14),
                                child: Image.network(
                                  banner?.profileImgUrl ?? '',
                                  fit: BoxFit.fill,
                                  height: 300,
                                  width: 200,
                                )),
                          )),
                      Positioned(
                        bottom: 50,
                        left: 0,
                        right: 0,
                        child: Image.asset(
                          Assets.ribbon,
                          width: context.screenWidth,
                          fit: BoxFit.fill,
                          height: 80,
                        ),
                      ),
                      Positioned(
                          bottom: 70,
                          left: 0,
                          right: 0,
                          child: Text(
                            '${banner?.name}',
                            textAlign: TextAlign.center,
                            style: context.textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                            ),
                          )),
                    ],
                  ),
                  Image.asset(
                    Assets.congratulationsText,
                    height: 60,
                  ),
                  AppTheme.verticalSpacing(mul: 3),
                  Text(
                    banner?.displayMessage ?? '',
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // AppTheme.verticalSpacing(mul: 3),
        Positioned(
          bottom: 0,
          right: 0,
          child: IconButton(
              alignment: AlignmentDirectional.bottomEnd,
              onPressed: () {
                downloadTransactionReceipt();
              },
              color: Colors.white,
              iconSize: 40,
              icon: Icon(Icons.download_for_offline)),
        ),
        Positioned(
          top: 10,
          left: 0,
          child: IconButton(
              alignment: AlignmentDirectional.bottomEnd,
              onPressed: () {
                context.pop();
              },
              color: Colors.black,
              // iconSize: 40,
              icon: Icon(Icons.adaptive.arrow_back_rounded)),
        )
      ]),
    );
  }
}

class Badge extends StatelessWidget {
  final String name;
  final String imageUrl;

  Badge({required this.name, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color:Color(0xFF2E5941) , width: 4),
          ),
          padding: EdgeInsets.all(4),
          child: CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage(imageUrl),
          ),
        ),
        SizedBox(height: 8),
        Text(
          name,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            "Flutter Developer",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
