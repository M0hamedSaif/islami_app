import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_styles.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/quran/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  SuraModel? sura;
  List<String> verses=[];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if(sura==null){
      sura = ModalRoute.of(context)?.settings.arguments as SuraModel;
      loadVerses();
    }
  }

  Future<void> loadVerses() async{
    String text=await rootBundle.loadString(
        AppAssets.suraFile(sura!.number)
    );
    setState(() {
      verses=text.trim().split('\n');
    });


  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        title: Text(sura!.englishName, style: AppStyles.bold20Primary),
        centerTitle: true,
      ),
      body: Column(
        spacing: context.height * 0.008,
        children: [
          Stack(
            alignment: .center,
            children: [
              Padding(
                padding: .symmetric(horizontal: context.width * 0.041),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Image.asset(AppAssets.topLeftCorner),
                    Image.asset(AppAssets.topRightCorner),
                  ],
                ),
              ),
              Text(sura!.arabicName, style: AppStyles.bold24Primary),
            ],
          ),
          Expanded(child: SingleChildScrollView(
            padding: .symmetric(horizontal: context.width * 0.065),
            child: Text(
              buildVersesText(),
              textAlign: TextAlign.center,
              textDirection: .rtl,
              style: AppStyles.bold20Primary.copyWith(
                height: 2.5
              ),
            ),
          ),),
          Image.asset(AppAssets.bottomDecoration),
        ],
      ),
    );
  }
  String buildVersesText() {
    String result = '';
    for (int i = 0; i < verses.length; i++) {
      result += '[${i + 1}] ${verses[i].trim()} ';
    }
    return result;
  }

}
