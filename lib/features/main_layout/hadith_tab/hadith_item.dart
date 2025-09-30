import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/models/hadith_model.dart';

class HadithItem extends StatefulWidget {
  const HadithItem({super.key,required this.index});
  final int index;

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
  HadithModel? hadith;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadHadithContent(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 12,left: 8,right: 8),
      decoration: BoxDecoration(
        color: ColorsManager.gold,
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
            image: AssetImage(ImagesAssets.hadithCardBackground)
        )
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(ImagesAssets.leftCorner,color: Colors.black,),
                  Image.asset(ImagesAssets.rightCorner,color: Colors.black,),
                ],
              ),
              Text(hadith?.title??"",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 24,color: ColorsManager.black))
            ],
          ),
          Expanded(child: hadith == null ?Center(child: CircularProgressIndicator(color: ColorsManager.black,),):SingleChildScrollView(child: Text(hadith!.content,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: ColorsManager.black),textDirection: TextDirection.rtl,textAlign: TextAlign.center,))),
          Image.asset(ImagesAssets.hadithBottomDecoration)
        ],
      ),
    );
  }

  void loadHadithContent(int index) async{
    String filePath = "assets/files/hadith/h$index.txt";
    String hadithContent = await rootBundle.loadString(filePath);
    List<String> hadithLines = hadithContent.trim().split("\n");
    String title = hadithLines[0];
    hadithLines.removeAt(0);
    String content = hadithLines.join();
    hadith = HadithModel(title: title, content: content);
    await Future.delayed(Duration(seconds: 1));
    setState(() {
    });
  }
}

