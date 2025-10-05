class Environments {
  static const String PRODUCTION = 'prod';
  static const String LOCAL = 'local';

  static const String logoAsset = "assets/logo.png";

  static String organizationName = "Absensi HoH";
}

class ConfigEnvironments {
  static const String _currentEnvironments = Environments.PRODUCTION;
  static final List<Map<String, String>> _availableEnvironments = [
    {
      'env': Environments.LOCAL,
      'url': 'http://192.168.100.62:8000/api/v1',
      'ws': 'ws://192.168.100.62:3000',
      'uploadsPath': 'http://192.168.100.62:8000/uploads/',
      'gmapApiKey': 'AIzaSyAS0DleZ5p9fU1uZMS9t8YsUcAEKOeozng',
      'secretKey': '1q4wraesfdzx5qwsterdyfh123456',
      'app_name': 'Absensi HoH',
    },
    {
      'env': Environments.PRODUCTION,
      'url': 'https://api-admin-geoabsensi-piter.bikinaplikasi.dev/api/v1',
      'ws': 'ws://172.86.72.136:4000',
      'uploadsPath': 'http://192.168.100.32:8000/uploads/',
      'gmapApiKey': 'AIzaSyAS0DleZ5p9fU1uZMS9t8YsUcAEKOeozng',
      'secretKey': '1q4wraesfdzx5qwsterdyfh123456',
      'app_name': 'Absensi HoH',
    },
  ];

  // ketika development pakai ini, ip disesuaikan dengan ip di pc
  static const String appName = "Absensi HoH";
  static const String appVersion = "1.0.0";
  static const String appPackageName = "com.bikinaplikasi.geoabsensi";
  static const String appDeskripsi = "Absensi HoH";

  static Map<String, String> getEnvironments() {
    return _availableEnvironments.firstWhere(
      (d) => d['env'] == _currentEnvironments,
    );
  }
}
