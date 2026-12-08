import 'package:flutter/services.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/model/hadeeth/hadeeth_model.dart';

class HadeethResources {
  static const int hadeethCount = 50;

  static Future<List<HadeethModel>> loadHadeethList() async {
    List<HadeethModel> list = [];

    for (int i = 1; i <= hadeethCount; i++) {
      String text = await rootBundle.loadString(AppAssets.hadeethFile(i));
      List<String> lines = text.trim().split('\n').map((line) => line.trim()).toList();

      list.add(
        HadeethModel(
          number: i,
          title: lines.first,
          content: lines.skip(1).join('\n'),
        ),
      );
    }

    return list;
  }
}