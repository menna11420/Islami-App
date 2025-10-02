import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/features/main_layout/hadith_tab/hadith_item.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 12,left: 8,right: 8),
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImagesAssets.hadithBackground),
        fit: BoxFit.fill
        )
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(ImagesAssets.islamiLogo),
          Expanded(
            child: CarouselSlider(
              options: CarouselOptions(
                  height: double.infinity,
                  enlargeCenterPage: true,
                enlargeFactor: 0.2,
                viewportFraction: 0.8,
              ),
              items: List.generate(50, (index)=>index+1).map((index) {
                return HadithItem(index: index,);
              }).toList(),
            ),
          )
        ],
      ),
    );
  }
}