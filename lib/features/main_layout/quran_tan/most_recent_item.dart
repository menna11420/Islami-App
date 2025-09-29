import 'package:flutter/cupertino.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';

class MostRecentItem extends StatelessWidget {
  const MostRecentItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
             Text("Al-anbiya",style: TextStyle(color: ColorsManager.black,fontSize: 24,fontWeight: FontWeight.bold),),
             Text("الانبياء",style: TextStyle(color: ColorsManager.black,fontSize: 24,fontWeight: FontWeight.bold),),
             Text("112 Verses",style: TextStyle(color: ColorsManager.black,fontSize: 14,fontWeight: FontWeight.bold),),
           ],
         ),
          Image.asset(ImagesAssets.quranMostRecent),
        ],
      ),
    );
  }
}
