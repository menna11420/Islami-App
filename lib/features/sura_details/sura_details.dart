import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/features/main_layout/quran_tan/sura_item.dart';
import 'package:islami_app/models/sura_model.dart';
class SuraDetails extends StatefulWidget {
  const SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  late SuraDetailsArguments suraArguments;
  String suraContent = "";

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    suraArguments.mostRecentKey.currentState?.fetchRecentSuras();
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    suraArguments = ModalRoute.of(context)?.settings.arguments as SuraDetailsArguments;
    loadSuraContent(suraArguments.sura.suraIndex);
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(suraArguments.sura.suraNameEn,),
      ),
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(ImagesAssets.leftCorner),
                  Image.asset(ImagesAssets.rightCorner),
                ],
              ),
              Text(suraArguments.sura.suraNameAr,style: TextStyle(fontSize: 24,color: ColorsManager.gold,fontWeight: FontWeight.bold),),

    ],
          ),
          Expanded(
              child: suraContent.isEmpty ?
              Center(child: CircularProgressIndicator(color: ColorsManager.gold,),) :
              SingleChildScrollView(child: Text(textAlign: TextAlign.center,textDirection: TextDirection.rtl,suraContent,style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,color: ColorsManager.gold),)),
          ),
          Image.asset(ImagesAssets.bottomDecoration)
        ],
      ),
    );
  }

  void loadSuraContent(String suraIndex) async{
    String filePath = "assets/files/suras/$suraIndex.txt";
    String fileContent = await rootBundle.loadString(filePath);
    List<String> suraLines = fileContent.trim().split("\n");
    for(int i=0;i<suraLines.length;i++){
      suraLines[i] += "[${i+1}]";
    }
     suraContent = suraLines.join();
    await Future.delayed(Duration(seconds: 1));
    setState(() {
    });
  }
}

