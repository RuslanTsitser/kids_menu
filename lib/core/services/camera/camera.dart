import 'dart:typed_data';

import 'package:flutter/widgets.dart';

import 'camera_native.dart' if (dart.library.js_interop) 'camera_web.dart';

abstract interface class Camera {
  factory Camera() => createCamera();

  Future<void> init();
  Widget buildPreview();
  Future<Uint8List> takePhoto();
  Future<void> dispose();
}
