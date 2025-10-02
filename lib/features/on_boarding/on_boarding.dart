import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/core/extensions/context_extensions.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/core/routes_manager/routes_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          titleWidget: Image.asset(ImagesAssets.islamiLogo),
          bodyWidget: Container(
            padding: EdgeInsets.symmetric(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(ImagesAssets.welcome,),
                SizedBox(height: context.getHeight*0.2),
                Text("Welcome To Islmi App",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: ColorsManager.gold),textAlign: TextAlign.center,),
              ],
            ),
          ),
        ),
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(ImagesAssets.islamiLogo),
          ),
          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(ImagesAssets.mosque,),
              SizedBox(height: context.getHeight*0.03),
              Text("Welcome To Islmi",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: ColorsManager.gold),textAlign: TextAlign.center,),
              SizedBox(height: context.getHeight*0.07),
              Text("We Are Very Excited To Have You In Our Community",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: ColorsManager.gold),textAlign: TextAlign.center,),
            ],
          ),
        ),
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(ImagesAssets.islamiLogo),
          ),
          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(ImagesAssets.quran,),
              SizedBox(height: context.getHeight*0.03),
              Text("Reading the Quran",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: ColorsManager.gold),textAlign: TextAlign.center,),
              SizedBox(height: context.getHeight*0.07),
              Text("Read, and your Lord is the Most Generous",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: ColorsManager.gold),textAlign: TextAlign.center,),
            ],
          ),
        ),
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(ImagesAssets.islamiLogo),
          ),
          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(ImagesAssets.prayer,),
              SizedBox(height: context.getHeight*0.03),
              Text("Bearish",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: ColorsManager.gold),textAlign: TextAlign.center,),
              SizedBox(height: context.getHeight*0.07),
              Text("Praise the name of your Lord, the Most High",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: ColorsManager.gold),textAlign: TextAlign.center,),
            ],
          ),
        ),
        PageViewModel(
          titleWidget: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(ImagesAssets.islamiLogo),
          ),
          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(ImagesAssets.radio,),
              SizedBox(height: context.getHeight*0.025),
              Text("Holy Quran Radio",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: ColorsManager.gold),textAlign: TextAlign.center,),
              SizedBox(height: context.getHeight*0.038),
              Text("You can listen to the Holy Quran Radio through the application for free and easily",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: ColorsManager.gold),textAlign: TextAlign.center,),
            ],
          ),
        ),
      ],
      showDoneButton: true,
      showBackButton: true,
      showNextButton: true,
      done: Text("Done",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: ColorsManager.gold),),
      back: Text("Back",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: ColorsManager.gold),),
      next: Text("Next",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: ColorsManager.gold),),
      onDone: (){
        Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
      },
      // onDone: () async {
      //   final prefs = await SharedPreferences.getInstance();
      //   await prefs.setBool('onboarding_done', true);
      //   Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
      //
      // },
      dotsDecorator: DotsDecorator(
        size: Size.square(8),
        activeSize: Size(16, 8),
        activeColor: ColorsManager.gold,
        color: ColorsManager.gray,
        spacing: EdgeInsets.symmetric(horizontal: 4),
        activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24)
        ),
      ),
    );
  }
}
