import 'package:islami_app/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager{
  // static List<SuraModel> mostRecentSura = [];
  // static void addMostRecent(SuraModel suraModel){
  //   mostRecentSura.add(suraModel);
  // }
  //
  // static List<SuraModel> getMostRecent(){
  //   return mostRecentSura;
  // }

  static Future<void> saveSuraIndex(String suraIndex) async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSuras = prefs.getStringList("mostRecentSuras") ?? [];
    if(mostRecentSuras.length > 7){
      mostRecentSuras.remove(mostRecentSuras.first);
    }
    if(mostRecentSuras.contains(suraIndex)){
      mostRecentSuras.remove(suraIndex);
    }
    mostRecentSuras.add(suraIndex);
    prefs.setStringList("mostRecentSuras", mostRecentSuras);
  }

  static Future<List<SuraModel>> getMostRecentSuras() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex = prefs.getStringList("mostRecentSuras") ?? [];
    List<SuraModel> mostRecentSuras = [];
    for(int i=0;i<mostRecentSurasIndex.length;i++){
      int index = int.parse(mostRecentSurasIndex[i]);
      SuraModel suraModel = SuraModel.suras[index-1];
      mostRecentSuras.add(suraModel);
    }
    return mostRecentSuras.reversed.toList();
  }
}