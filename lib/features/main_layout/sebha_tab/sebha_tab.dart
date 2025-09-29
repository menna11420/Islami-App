import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';

class SebhaTab extends StatelessWidget {
  const SebhaTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImagesAssets.sebhaBackground),
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(ImagesAssets.islamiLogo),
            Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى",style: TextStyle(color: ColorsManager.white,fontSize: 36,fontWeight: FontWeight.bold),),
            SizedBox(height: 16,),
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(ImagesAssets.sebhaBody),
                Column(
                  children: [
                    Text("fghjkl;",style: TextStyle(color: ColorsManager.white,fontSize: 36,fontWeight: FontWeight.bold),),
                    Text("fghjkl;",style: TextStyle(color: ColorsManager.white,fontSize: 36,fontWeight: FontWeight.bold),)
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
