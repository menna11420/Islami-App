import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/core/extensions/context_extensions.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/core/routes_manager/routes_manager.dart';
import 'package:islami_app/models/on_boarding_page_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: OnBoardingPageModel.onboardingPages.map((page) {
        return PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(ImagesAssets.islamiLogo),
          ),
          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(page.image),
              SizedBox(height: context.getHeight * 0.03),
              Text(
                page.title,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.gold,
                ),
                textAlign: TextAlign.center,
              ),
              if (page.subtitle.isNotEmpty) ...[
                SizedBox(height: context.getHeight * 0.07),
                Text(
                  page.subtitle,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.gold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        );
      }).toList(),
      showDoneButton: true,
      showBackButton: true,
      showNextButton: true,
      done: Text("Done",
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: ColorsManager.gold)),
      back: Text("Back",
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: ColorsManager.gold)),
      next: Text("Next",
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: ColorsManager.gold)),
      onDone: () async {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('onboarding_done', true);
        Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
      },
      dotsDecorator: DotsDecorator(
        size: Size.square(8),
        activeSize: Size(16, 8),
        activeColor: ColorsManager.gold,
        color: ColorsManager.gray,
        spacing: EdgeInsets.symmetric(horizontal: 4),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}
