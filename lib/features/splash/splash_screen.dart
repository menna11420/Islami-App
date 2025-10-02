import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/routes_manager/routes_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    navigate();
  }

  void navigate() {
    Future.delayed(Duration(seconds: 2), () {
        Navigator.pushReplacementNamed(context, RoutesManager.onBoarding);
      }
    );
  }

  // void navigate() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final seenOnboarding = prefs.getBool('onboarding_done') ?? false;
  //   Future.delayed(const Duration(seconds: 2), () {
  //     if (seenOnboarding) {
  //       Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
  //     } else {
  //       Navigator.pushReplacementNamed(context, RoutesManager.onBoarding);
  //     }
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Column(
            children: [
              Spacer(flex: 6),
              Image.asset(ImagesAssets.splashLogo),
              Spacer(flex: 4),
              Image.asset(ImagesAssets.brandingImage),
            ],
          ),
        ),
      ),
    );
  }
}
