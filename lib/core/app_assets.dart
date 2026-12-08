class AppAssets {
  //images
  static const String splash = "assets/images/splash_screen.png";
  static const String logo = "assets/images/logo.png";
  static const String intro1 = "assets/images/intro_1.png";
  static const String intro2 = "assets/images/intro_2.png";
  static const String intro3 = "assets/images/intro_3.png";
  static const String intro4 = "assets/images/intro_4.png";
  static const String intro5 = "assets/images/intro_5.png";
  static const String quranBg = "assets/images/quran_bg.png";
  static const String hadithBg = "assets/images/hadeth_bg.png";
  static const String radioBg = "assets/images/radio_bg.png";
  static const String sebhaBg = "assets/images/ssebha_bg.png";
  static const String timeBg = "assets/images/time_bg.png";
  static const String quranMostRecent = "assets/images/img_most_recent.png";
  static const String suraFrame = "assets/images/img_sur_number_frame.png";
  static const String topRightCorner = "assets/images/img_right_corner.png";
  static const String topLeftCorner = "assets/images/img_left_corner.png";
  static const String bottomDecoration = "assets/images/img_bottom_decoration.png";
  static const String hadethCardBg = "assets/images/hadith_card_Bg.png";
  static const String sebha = "assets/images/sebha.png";
  static const String sound = "assets/images/soundwave.png";
  static const String prayerCardBg = "assets/images/prayer_card_bg.png";
  static const String morningAzkar = "assets/images/morning_azkar.png";
  static const String eveningAzkar = "assets/images/evening_azkar.png";
  static const String sleepingAzkar = "assets/images/sleeping_azkar.png";
  static const String wakingAzkar = "assets/images/waking_azkar.png";





  //icons
  static const String hadithIcon = "assets/icons/hadeth_ico.svg";
  static const String quranIcon = "assets/icons/quran_ico.svg";
  static const String radioIcon = "assets/icons/radio_ico.svg";
  static const String sebhaIcon = "assets/icons/sebha_ico.svg";
  static const String timeIcon = "assets/icons/time_ico.svg";
  static const String quranSearchIcon = "assets/icons/search_ico.svg";
  static const String playIcon = "assets/icons/play.svg";
  static const String pauseIcon = "assets/icons/Pause.svg";
  static const String volumeIcon = "assets/icons/volume.svg";
  static const String mutedVolumeIcon = "assets/icons/muted_volume.svg";
  static const String mutedBellIcon = "assets/icons/muted_bell.svg";




  //sura
  static const String _surasFolder = 'assets/files/suras/';

  static String suraFile(int number) => '$_surasFolder$number.txt';


  //hadeeth
  static const String _hadeethFolder = 'assets/files/hadeeth/';

  static String hadeethFile(int number) => '$_hadeethFolder' 'h$number.txt';
}
