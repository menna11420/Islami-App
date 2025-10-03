import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/prefs_manager/prefs_manager.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/core/routes_manager/routes_manager.dart';
import 'package:islami_app/features/main_layout/quran_tan/most_recent_suras.dart';
import 'package:islami_app/features/main_layout/quran_tan/sura_item.dart';
import 'package:islami_app/models/sura_model.dart';

class MostRecentItem extends StatelessWidget {
  MostRecentItem({super.key,required this.sura,required this.mostRecentKey});
  SuraModel sura;
  GlobalKey<MostRecentSurasState> mostRecentKey;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        PrefsManager.saveSuraIndex(sura.suraIndex);
        Navigator.pushNamed(context, RoutesManager.suraDetails, arguments: SuraDetailsArguments(sura: sura, mostRecentKey: mostRecentKey));
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12,horizontal: 16),
        decoration: BoxDecoration(
          color: ColorsManager.gold,
          borderRadius: BorderRadius.circular(16)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
           Column(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Text(sura.suraNameEn,style: TextStyle(color: ColorsManager.black,fontSize: 24,fontWeight: FontWeight.bold),),
               Text(sura.suraNameAr,style: TextStyle(color: ColorsManager.black,fontSize: 24,fontWeight: FontWeight.bold),),
               Text("${sura.versesNumber} Verses",style: TextStyle(color: ColorsManager.black,fontSize: 14,fontWeight: FontWeight.bold),),
             ],
           ),
            Image.asset(ImagesAssets.quranMostRecent),
          ],
        ),
      ),
    );
  }
}
