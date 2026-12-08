class RadioModel {
  String name;
  bool isRadio;
  bool isPlaying;
  bool isMuted;

  RadioModel({
    required this.name,
    required this.isRadio,
    this.isPlaying = false,
    this.isMuted = false,
  });
}