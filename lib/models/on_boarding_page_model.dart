import 'package:islami_app/core/resources/assets_manager.dart';

class OnBoardingPageModel{
  final String image;
  final String title;
  final String subtitle;

  OnBoardingPageModel({
    required this.image,
    required this.title,
    required this.subtitle,
  });

  static final List<OnBoardingPageModel> onboardingPages = [
    OnBoardingPageModel(
      image: ImagesAssets.welcome,
      title: "Welcome To Islami App",
      subtitle: "",
    ),
    OnBoardingPageModel(
      image: ImagesAssets.mosque,
      title: "Welcome To Islami",
      subtitle: "We Are Very Excited To Have You In Our Community",
    ),
    OnBoardingPageModel(
      image: ImagesAssets.quran,
      title: "Reading the Quran",
      subtitle: "Read, and your Lord is the Most Generous",
    ),
    OnBoardingPageModel(
      image: ImagesAssets.prayer,
      title: "Bearish",
      subtitle: "Praise the name of your Lord, the Most High",
    ),
    OnBoardingPageModel(
      image: ImagesAssets.radio,
      title: "Holy Quran Radio",
      subtitle: "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];

}