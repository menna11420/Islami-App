import 'package:flutter/cupertino.dart';
import 'package:islami_app/core/extensions/context_extensions.dart';
import 'package:islami_app/features/main_layout/quran_tan/most_recent_item.dart';
import 'package:islami_app/models/most_recent.dart';
import 'package:islami_app/models/sura_model.dart';

class MostRecentSuras extends StatefulWidget {
  const MostRecentSuras({super.key});

  @override
  State<MostRecentSuras> createState() => MostRecentSurasState();
}

class MostRecentSurasState extends State<MostRecentSuras> {
  List<SuraModel> mostRecentSuras = [];

  void fetchRecentSuras()async{
    mostRecentSuras = MostRecent.mostRecentSura;
    await Future.delayed(Duration(seconds: 2));
    setState(() {

    });
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchRecentSuras();
  }

  @override
  Widget build(BuildContext context) {
    fetchRecentSuras();
    return SizedBox(
      height: context.getHeight * 0.17,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 10),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => MostRecentItem(sura: mostRecentSuras[index],),
        itemCount: mostRecentSuras.length,
      ),
    );
  }
}
