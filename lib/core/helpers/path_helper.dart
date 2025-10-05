import 'package:external_path/external_path.dart';

class PathHelper {
  static Future<String?> getDocumentsDirectory() async {
    return await ExternalPath.getExternalStoragePublicDirectory(
        ExternalPath.DIRECTORY_DOCUMENTS);
  }

  static Future<String?> getDownloadsDirectory() async {
    return await ExternalPath.getExternalStoragePublicDirectory(
        ExternalPath.DIRECTORY_DOWNLOAD);

  }
  static Future<String?> getPublicDirectory(String path) async {
    return await ExternalPath.getExternalStoragePublicDirectory(
        path);
  }

}
