import 'package:flutter/material.dart';
import 'package:islami_app/core/extensions/context_extentions.dart';
import 'package:islami_app/model/radio/radio_model.dart';
import 'package:islami_app/model/radio/radio_resources.dart';

import 'widget/radio_card.dart';
import 'widget/radio_switch.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  bool isRadio = true;

  @override
  Widget build(BuildContext context) {
    List<RadioModel> list = isRadio
        ? RadioResources.radioList
        : RadioResources.reciterList;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.width * 0.0465),
      child: Column(
        spacing: context.height * 0.012,
        children: [
          RadioSwitch(
            isRadio: isRadio,
            onChanged: (value) {
              setState(() {
                isRadio = value;
              });
            },
          ),
          Expanded(
            child: ListView.separated(
              itemCount: list.length,
              separatorBuilder: (context, index) =>
                  SizedBox(height: context.height * 0.012),
              itemBuilder: (context, index) => RadioCard(radio: list[index]),
            ),
          ),
        ],
      ),
    );
  }
}
