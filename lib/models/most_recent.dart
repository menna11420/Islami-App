import 'package:islami_app/models/sura_model.dart';

class MostRecent{
  static List<SuraModel> mostRecentSura = [];
  static void addMostRecent(SuraModel suraModel){
    mostRecentSura.add(suraModel);
  }

  static List<SuraModel> getMostRecent(){
    return mostRecentSura;
  }
}