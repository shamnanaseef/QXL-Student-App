class AppConfig {
  static const String qxlacademyBaseUrl =
      'https://demo.qxlacademy.net/apis';

  static const String qxlmadrassaBaseUrl =
      'https://demo.qxlacademy.net/apis';

  static String _flavor = 'qxl_academy';

  static void setFlavor(String flavor) {
    _flavor = flavor;
  }

  static String get flavor => _flavor;


  static String get baseUrl {
    switch (_flavor) {
      case 'qxl_madrassa':
        return qxlmadrassaBaseUrl;

      case 'qxl_academy':
      default:
        return qxlacademyBaseUrl;
    }
  }

  static String get appName {
  switch (_flavor) {
    case 'qxl_madrassa':
      return 'QXL Madrassa';

    case 'qxl_academy':
    default:
      return 'QXL Academy';
  }
}

static String get logoPath {
    switch (_flavor) {
      case 'qxl_madrassa':
        return 'assets/images/qxl madrasa/logo.png';

      case 'qxl_academy':
      default:
        return 'assets/images/QXL_Color_final_full.png';
    }
  }

}