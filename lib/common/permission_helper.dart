import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {
  static Future<bool> requestCamera() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  static Future<bool> requestStorage() async {
    final statuses = await [
      Permission.photos,
      Permission.storage,
    ].request();
    return statuses.values.every((status) => status.isGranted);
  }

  static Future<bool> requestBluetooth() async {
    final status = await Permission.bluetooth.request();
    return status.isGranted;
  }
}
// 使用示例：
// if (await PermissionHelper.requestCamera()) {
//   // 打开相机
// }