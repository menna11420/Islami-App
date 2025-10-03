import 'package:flutter/cupertino.dart';
import 'package:islami_app/core/extensions/context_extensions.dart';
import 'package:islami_app/core/prefs_manager/prefs_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/features/main_layout/quran_tan/most_recent_item.dart';

import 'package:islami_app/models/sura_model.dart';

class MostRecentSuras extends StatefulWidget {
  const MostRecentSuras({super.key});

  @override
  State<MostRecentSuras> createState() => MostRecentSurasState();
}

class MostRecentSurasState extends State<MostRecentSuras> {
  List<SuraModel> mostRecentSuras = [];

  void fetchRecentSuras() async{
    mostRecentSuras = await PrefsManager.getMostRecentSuras();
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
    return Visibility(
      visible: mostRecentSuras.isEmpty ? false : true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
              itemBuilder: (context, index) => MostRecentItem(sura: mostRecentSuras[index],mostRecentKey: widget.key as GlobalKey<MostRecentSurasState>,),
              itemCount: mostRecentSuras.length,
            ),
          ),
        ],
      ),
    );
  }
}
