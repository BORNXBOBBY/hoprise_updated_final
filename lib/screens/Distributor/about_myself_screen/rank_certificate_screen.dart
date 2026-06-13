import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../constants/assets.dart';
import '../../../providers/distributor_provider.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_appbar.dart';

class RankCertificateScreen extends StatefulWidget {
  const RankCertificateScreen({super.key});

  @override
  State<RankCertificateScreen> createState() => _RankCertificateScreenState();
}

class _RankCertificateScreenState extends State<RankCertificateScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<DistributorProvider>().getRankCertificateData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final data = distributorProvider.getrankcertificatemodel;

    // Check if data is available, and get the rank
    if (data.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.white60,
        appBar: CustomAppbarWidget(
          isBack: true,
          context: context,
          onPressed: () {
            context.pop();
          },
          title: 'RANK CERTIFICATE',
        ),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final rank = data[0].rank;

    Widget rankCertificate;

    switch (rank) {
      case 'Black Diamond':
        rankCertificate = const DiamondRankCertificate();
        break;
      case 'Gold Director':
        rankCertificate = const GoldRankCertificate();
        break;
      case 'Emerald Vice President':
        rankCertificate = const EmeraldRankCertificate();
        break;
      case 'Sapphire Vice President':
        rankCertificate = const SapphireRankCertificate();
        break;
      case 'Crown':
        rankCertificate = const CrownRankCertificate();
        break;
      case 'Ruby Director':
        rankCertificate = const RubyRankCertificate();
        break;
      case 'Platinum Director':
        rankCertificate = const PlatinumRankCertificate();
        break;
      case 'Blue Diamond':
        rankCertificate = const DiamondRankCertificate();
        break;
      case 'Diamond':
        rankCertificate = const DiamondRankCertificate();
        break;
      default:
        rankCertificate = const Center(child: Text("Not Applicable"));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppbarWidget(
        isBack: true,
        context: context,
        onPressed: () {
          context.pop();
        },
        title: 'RANK CERTIFICATE',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              rankCertificate,
            ],
          ),
        ),
      ),
    );
  }
}

class GoldRankCertificate extends StatefulWidget {
  const GoldRankCertificate({super.key});

  @override
  State<GoldRankCertificate> createState() => _GoldRankCertificateState();
}

class _GoldRankCertificateState extends State<GoldRankCertificate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<DistributorProvider>().getRankCertificateData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final data = distributorProvider.getrankcertificatemodel;
    final size = MediaQuery.of(context).size;

    if (data.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          AppTheme.verticalSpacing(mul: 7),
          Stack(
            fit: StackFit.loose,
            children: [
              Image.asset(
                Assets.goldpresident,
                fit: BoxFit.cover,
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTheme.verticalSpacing(mul: 11),
                      Row(
                        children: [
                          const Text(
                            "Name -",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 1),

                      // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Location -",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].stateName,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 3),
                      Align(
                        alignment: Alignment.centerRight,
                        child: CircleAvatar(
                          radius: 80,
                          // radius:89 ,
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage(data[0].profilePhoto),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class EmeraldRankCertificate extends StatefulWidget {
  const EmeraldRankCertificate({super.key});

  @override
  State<EmeraldRankCertificate> createState() => _EmeraldRankCertificateState();
}

class _EmeraldRankCertificateState extends State<EmeraldRankCertificate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<DistributorProvider>().getRankCertificateData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final data = distributorProvider.getrankcertificatemodel;
    final size = MediaQuery.of(context).size;

    if (data.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          AppTheme.verticalSpacing(mul: 7),
          Stack(
            fit: StackFit.loose,
            children: [
              Image.asset(
                Assets.vicepresident,
                fit: BoxFit.cover,
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTheme.verticalSpacing(mul: 11),

                      Row(
                        children: [
                          const Text(
                            "Name -",
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.2,
                                color: Colors.white),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].name,
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 1),

                      // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Location -",
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.2,
                                color: Colors.white),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].stateName,
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 3),
                      Align(
                        alignment: Alignment.centerRight,
                        child: CircleAvatar(
                          radius: 80,
                          //radius:89,
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage(data[0].profilePhoto),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class SapphireRankCertificate extends StatefulWidget {
  const SapphireRankCertificate({super.key});

  @override
  State<SapphireRankCertificate> createState() =>
      _SapphireRankCertificateState();
}

class _SapphireRankCertificateState extends State<SapphireRankCertificate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<DistributorProvider>().getRankCertificateData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final data = distributorProvider.getrankcertificatemodel;
    final size = MediaQuery.of(context).size;

    if (data.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          AppTheme.verticalSpacing(mul: 7),
          Stack(
            fit: StackFit.loose,
            children: [
              Image.asset(
                Assets.sapphirepersident,
                fit: BoxFit.cover,
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTheme.verticalSpacing(mul: 11),

                      // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Name -",
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.2,
                                color: Colors.white),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].name,
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 1),

                      // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Location -",
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.2,
                                color: Colors.white),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].stateName,
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 3),
                      Align(
                        alignment: Alignment.centerRight,
                        child: CircleAvatar(
                          radius: 80,
                          // radius:89,
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage(data[0].profilePhoto),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class RubyRankCertificate extends StatefulWidget {
  const RubyRankCertificate({super.key});

  @override
  State<RubyRankCertificate> createState() => _RubyRankCertificateState();
}

class _RubyRankCertificateState extends State<RubyRankCertificate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<DistributorProvider>().getRankCertificateData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final data = distributorProvider.getrankcertificatemodel;
    final size = MediaQuery.of(context).size;

    // ✅ Check if data is empty before building UI
    if (data.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          AppTheme.verticalSpacing(mul: 7),
          Stack(
            fit: StackFit.loose,
            children: [
              Image.asset(
                Assets.rubypersident,
                fit: BoxFit.cover,
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTheme.verticalSpacing(mul: 11), // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Name -",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                                color: Colors.white
                              // color: Colors.white
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                                color: Colors.white
                              // color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 1),

                      // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Location -",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                                color: Colors.white
                              //  color: Colors.white
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].stateName,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                                color: Colors.white
                              // color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 3),
                      Align(
                        alignment: Alignment.centerRight,
                        child: CircleAvatar(
                          radius: 80,
                          //radius:89,
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage(data[0].profilePhoto),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}



class CrownRankCertificate extends StatefulWidget {
  const CrownRankCertificate({super.key});

  @override
  State<CrownRankCertificate> createState() => _CrownRankCertificateState();
}

class _CrownRankCertificateState extends State<CrownRankCertificate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<DistributorProvider>().getRankCertificateData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final data = distributorProvider.getrankcertificatemodel;
    final size = MediaQuery.of(context).size;

    // ✅ Check if data is empty before building UI
    if (data.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          AppTheme.verticalSpacing(mul: 7),
          Stack(
            fit: StackFit.loose,
            children: [
              Image.asset(
                Assets.crown,
                fit: BoxFit.cover,
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTheme.verticalSpacing(mul: 11), // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Name -",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                              letterSpacing: 0.2,
                              // color: Colors.white
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                                color: Colors.white
                              // color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 1),

                      // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Location -",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                                color: Colors.white
                              //  color: Colors.white
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].stateName,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white
                              // color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 3),
                      Align(
                        alignment: Alignment.centerRight,
                        child: CircleAvatar(
                          radius: 80,
                          //radius:89,
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage(data[0].profilePhoto),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}




class DiamondRankCertificate extends StatefulWidget {
  const DiamondRankCertificate({super.key});

  @override
  State<DiamondRankCertificate> createState() => _DiamondRankCertificateState();
}

class _DiamondRankCertificateState extends State<DiamondRankCertificate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<DistributorProvider>().getRankCertificateData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final data = distributorProvider.getrankcertificatemodel;
    final size = MediaQuery
        .of(context)
        .size;

    // ✅ Check if data is empty before building UI
    if (data.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          AppTheme.verticalSpacing(mul: 7),
          Stack(
            fit: StackFit.loose,
            children: [
              Image.asset(
                Assets.diamondpresident,
                fit: BoxFit.cover,
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTheme.verticalSpacing(mul: 11), // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Name -",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                              // color: Colors.white
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              // color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 1),

                      // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Location -",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                              //  color: Colors.white
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].stateName,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              // color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 3),
                      Align(
                        alignment: Alignment.centerRight,
                        child: CircleAvatar(
                          radius: 80,
                          //radius:89,
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage(data[0].profilePhoto),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

}


class PlatinumRankCertificate extends StatefulWidget {
  const PlatinumRankCertificate({super.key});

  @override
  State<PlatinumRankCertificate> createState() => _PlatinumRankCertificateState();
}

class _PlatinumRankCertificateState extends State<PlatinumRankCertificate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<DistributorProvider>().getRankCertificateData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final distributorProvider = Provider.of<DistributorProvider>(context);
    final data = distributorProvider.getrankcertificatemodel;
    final size = MediaQuery.of(context).size;

    // ✅ Check if data is empty before building UI
    if (data.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          AppTheme.verticalSpacing(mul: 7),
          Stack(
            fit: StackFit.loose,
            children: [
              Image.asset(
                Assets.platinumpresident,
                fit: BoxFit.cover,
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTheme.verticalSpacing(mul: 11), // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Name -",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                                color: Colors.black
                              // color: Colors.white
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                                color: Colors.black
                              // color: Colors.white
                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 1),

                      // User Name Row
                      Row(
                        children: [
                          const Text(
                            "Location -",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              letterSpacing: 0.2,
                              //  color: Colors.white
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            data[0].stateName,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                                color: Colors.black

                              // letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),

                      AppTheme.verticalSpacing(mul: 3),
                      Align(
                        alignment: Alignment.centerRight,
                        child: CircleAvatar(
                          radius: 80,
                          //radius:89,
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage(data[0].profilePhoto),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}