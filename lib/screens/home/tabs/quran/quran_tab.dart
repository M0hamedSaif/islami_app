import 'package:flutter/material.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/screens/home/tabs/quran/widget/most_recent_widget.dart';
import 'package:islami_app/screens/home/tabs/quran/widget/search_widget.dart';
import 'package:islami_app/screens/home/tabs/quran/widget/sura_list_widget.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  String searchText='';
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(horizontal: context.width * 0.046),
      child: SingleChildScrollView(
        child: Column(
          spacing: context.height * 0.011,
          crossAxisAlignment: .start,
          children: [
            SearchWidget(
              onChanged: (value) =>setState(()=>searchText=value),
            ),
            SizedBox(height: context.height * 0.011),
            MostRecentWidget(),
            SuraListWidget(searchText: searchText,),
          ],
        ),
      ),
    );
  }
}
