import 'prayer_time_model.dart';

class PrayerResources {
  static List<PrayerTimeModel> prayerList = [
    PrayerTimeModel(name: 'Fajr', time: '05:05', period: 'AM'),
    PrayerTimeModel(name: 'Sunrise', time: '06:38', period: 'AM'),
    PrayerTimeModel(name: 'Dhuhr', time: '11:46', period: 'PM'),
    PrayerTimeModel(name: 'Asr', time: '02:36', period: 'PM'),
    PrayerTimeModel(name: 'Maghrib', time: '04:55', period: 'PM'),
    PrayerTimeModel(name: 'Isha', time: '06:17', period: 'PM'),
  ];
}