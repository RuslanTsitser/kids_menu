import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'camera.dart';

Camera createCamera() => const CameraWeb();

/// Вместо камеры — готовая картинка.
class CameraWeb implements Camera {
  const CameraWeb();

  static const _photo = 'assets/camera_stub.png';

  @override
  Future<void> init() async {}

  @override
  Widget buildPreview() => Image.asset(_photo);

  @override
  Future<Uint8List> takePhoto() async {
    final data = await rootBundle.load(_photo);
    return data.buffer.asUint8List();
  }

  @override
  Future<void> dispose() async {}
}
