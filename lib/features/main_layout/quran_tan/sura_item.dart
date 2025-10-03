import 'package:flutter/material.dart';
import 'package:islami_app/core/prefs_manager/prefs_manager.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/core/routes_manager/routes_manager.dart';
import 'package:islami_app/features/main_layout/quran_tan/most_recent_suras.dart';
import 'package:islami_app/models/sura_model.dart';

class SuraItem extends StatelessWidget {
  SuraItem({super.key,required this.sura,required this.mostRecentKey});
  SuraModel sura;
  GlobalKey<MostRecentSurasState> mostRecentKey;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        PrefsManager.saveSuraIndex(sura.suraIndex);
        Navigator.pushNamed(context, RoutesManager.suraDetails,arguments: SuraDetailsArguments(sura: sura, mostRecentKey: mostRecentKey),);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(ImagesAssets.quranSuraItem),
                Text(sura.suraIndex,style: TextStyle(color: ColorsManager.white,fontWeight: FontWeight.bold,fontSize: 20),)
              ],
            ),
            SizedBox(width: 24,),
            Column(
              children: [
                Text(sura.suraNameEn,style: TextStyle(color: ColorsManager.white,fontWeight: FontWeight.bold,fontSize: 20),),
                Text(sura.versesNumber,style: TextStyle(color: ColorsManager.white,fontWeight: FontWeight.bold,fontSize: 14),)
              ],
            ),
            Spacer(),
            Text(sura.suraNameAr,style: TextStyle(color: ColorsManager.white,fontWeight: FontWeight.bold,fontSize: 20),),
          ],
        ),
      ),
    );
  }
}


class SuraDetailsArguments{
  SuraModel sura;
  GlobalKey<MostRecentSurasState> mostRecentKey;
  SuraDetailsArguments({required this.sura, required this.mostRecentKey});
}