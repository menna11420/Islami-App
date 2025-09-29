import 'package:flutter/material.dart';
import 'package:islami_app/core/extensions/context_extensions.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/features/main_layout/quran_tan/most_recent_item.dart';
import 'package:islami_app/features/main_layout/quran_tan/sura_item.dart';
import 'package:islami_app/models/sura_model.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel> filteredSuras = SuraModel.suras;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImagesAssets.background),
          fit: BoxFit.fill,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              child: Image.asset(ImagesAssets.islamiLogo),
            ),
            SizedBox(height: 21),
            TextField(
              onChanged: (input){
                filterSurasListBySearchHey(input);
              },
              cursorColor: ColorsManager.gold,
              style: TextStyle(
                color: ColorsManager.offWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: ColorsManager.gold),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: ColorsManager.gold),
                ),
                prefixIcon: ImageIcon(
                  AssetImage(IconsAssets.quran),
                  color: ColorsManager.gold,
                ),
                hintText: "Sura Name",
                hintStyle: TextStyle(
                  color: ColorsManager.offWhite,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Most Recently",
              style: TextStyle(
                color: ColorsManager.offWhite,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: context.getHeight * 0.17,
              child: ListView.separated(
                separatorBuilder: (context, index) => SizedBox(width: 10),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => MostRecentItem(),
                itemCount: 10,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Suras List",
              style: TextStyle(
                color: ColorsManager.offWhite,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              separatorBuilder: (context, index) => Divider(
                thickness: 2,
                indent: 40,
                endIndent: 40,
                color: ColorsManager.white,
              ),
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) => SuraItem(sura: filteredSuras[index],),
              itemCount: filteredSuras.length,
            ),
          ],
        ),
      ),
    );
  }

  void filterSurasListBySearchHey(String input) {
    filteredSuras = SuraModel.suras.where((sura) => sura.suraNameAr.toLowerCase().contains(input.toLowerCase()) || sura.suraNameEn.toLowerCase().contains(input.toLowerCase())).toList();
    setState(() {

    });
  }

}

