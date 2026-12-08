import 'package:islami_app/core/app_assets.dart';
import 'azkar_model.dart';

class AzkarResources {
  static const List<AzkarModel> azkarList = [
    AzkarModel(
      title: 'Evening Azkar',
      imagePath: AppAssets.eveningAzkar,
    ),
    AzkarModel(
      title: 'Morning Azkar',
      imagePath: AppAssets.morningAzkar,
    ),
    AzkarModel(
      title: 'Sleeping Azkar',
      imagePath: AppAssets.sleepingAzkar,
    ),
    AzkarModel(
      title: 'Waking Azkar',
      imagePath: AppAssets.wakingAzkar,
    ),
  ];
}