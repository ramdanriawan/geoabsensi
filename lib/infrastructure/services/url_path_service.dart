import '../../config.dart';

class UrlPathService {
  static getAssetNetworkUrl(String path) {

    return "${ConfigEnvironments.getEnvironments()['host']!}/$path";
  }
}
