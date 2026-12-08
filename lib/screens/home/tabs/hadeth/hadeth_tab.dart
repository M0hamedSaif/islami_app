import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/app_routes.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/hadeeth/hadeeth_model.dart';
import 'package:islami_app/model/hadeeth/hadeeth_resources.dart';
import 'package:islami_app/screens/home/tabs/hadeth/widget/hadeeth_card.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<HadeethModel> hadeethList = [];

  Future<void> loadHadeeth() async {
    hadeethList = await HadeethResources.loadHadeethList();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadHadeeth();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.height * 0.021),
      child: CarouselSlider.builder(
        itemCount: hadeethList.length,
        itemBuilder: (context, index, realIndex) {
          return InkWell(
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.hadeethDetailsRouteName,
                arguments: hadeethList[index],
              );
            },
            child: HadeethCard(hadeeth: hadeethList[index]),
          );
        },
        options: CarouselOptions(
          height: context.height * 0.665,
          enlargeCenterPage: true,
          viewportFraction: 0.75,
        ),
      ),
    );
  }
}
