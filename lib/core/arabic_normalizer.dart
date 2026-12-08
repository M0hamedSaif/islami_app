class ArabicNormalizer {
  static String normalize(String text) {
    String result = text;

    result = result.replaceAll(RegExp(r'[\u064B-\u0652]'), '');

    result = result.replaceAll(RegExp(r'[أإآ]'), 'ا');

    result = result.replaceAll('ة', 'ه');
    result = result.replaceAll('ى', 'ي');

    return result;
  }
}