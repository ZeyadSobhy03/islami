import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami/core/constant/constant.dart';
import 'package:shared_preferences/shared_preferences.dart';


class MostRecentCubit extends Cubit<MostRecentSate> {
  MostRecentCubit() : super(LoadingMostRecent()) {
    loadMostRecent();
  }

  List<SuraDM> mostRecent = [];

  Future<void> addSurahInMostRecent(SuraDM surah) async {
    if (!mostRecent.any((element) => element.suraIndex == surah.suraIndex)) {
      mostRecent.insert(0, surah);
      await saveMostRecent();
      emit(SuccessMostRecent(mostRecent));
    }
  }

  Future<void> clearMostRecent() async {
    mostRecent.clear();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('surah');
    emit(ClearMostRecent());
  }

  Future<void> saveMostRecent() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> jsonList =
    mostRecent.map((sura) => jsonEncode(sura.toJson())).toList();
    await prefs.setStringList('surah', jsonList);
  }

  Future<void> loadMostRecent() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? jsonList = prefs.getStringList('surah');
    if (jsonList != null) {
      mostRecent = jsonList
          .map((jsonSura) =>
          SuraDM.fromJson(jsonDecode(jsonSura) as Map<String, dynamic>))
          .toList();
      emit(SuccessMostRecent(mostRecent));
    }
  }
}


sealed class MostRecentSate {}

class LoadingMostRecent extends MostRecentSate {}

class SuccessMostRecent extends MostRecentSate {
  List<SuraDM> recentList;

  SuccessMostRecent(this.recentList);
}

class ClearMostRecent extends MostRecentSate {}
