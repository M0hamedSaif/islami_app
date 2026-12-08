import 'radio_model.dart';

class RadioResources {
  static List<RadioModel> radioList = [
    RadioModel(name: 'Ibrahim Al-Akdar', isRadio: true),
    RadioModel(
      name: 'Al-Qaria Yassen',
      isRadio: true,
      isPlaying: true,
      isMuted: true,
    ),
    RadioModel(name: 'Ahmed Al-trabulsi', isRadio: true),
    RadioModel(name: 'Addokali Mohammad Alalim', isRadio: true),
  ];

  static List<RadioModel> reciterList = [
    RadioModel(name: 'Ibrahim Al-Akdar', isRadio: false),
    RadioModel(
      name: 'Akram Alalaqmi',
      isRadio: false,
      isPlaying: true,
      isMuted: true,
    ),
    RadioModel(name: 'Majed Al-Enezi', isRadio: false),
    RadioModel(name: 'Malik shaibat Alhamed', isRadio: false),
  ];
}
