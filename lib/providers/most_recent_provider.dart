import 'package:flutter/material.dart';
import 'package:islami_app/model/quran/quran_resources.dart';
import 'package:islami_app/model/quran/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MostRecentProvider extends ChangeNotifier {
  static const String _key = 'most_recent';
  static const int _maxCount = 5;

  List<SuraModel> recentList = [];

  Future<void> loadRecent() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> numbers = prefs.getStringList(_key) ?? [];

    recentList = numbers
        .map((n) => QuranResources.suraList[int.parse(n) - 1])
        .toList();
    notifyListeners();
  }

  Future<void> addSura(SuraModel sura) async {
    recentList.removeWhere((s) => s.number == sura.number);
    recentList.insert(0, sura);
    if (recentList.length > _maxCount) {
      recentList.removeLast();
    }
    notifyListeners();
    await _save();
  }

  Future<void> _save() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      recentList.map((s) => s.number.toString()).toList(),
    );
  }
}