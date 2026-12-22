import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/widgets.dart';

import 'camera.dart';

Camera createCamera() => CameraNative();

class CameraNative implements Camera {
  CameraController? _controller;

  @override
  Future<void> init() async {
    final cameras = await availableCameras();
    final controller = CameraController(
      cameras.first,
      ResolutionPreset.medium,
      enableAudio: false,
    );
    _controller = controller;
    await controller.initialize();
  }

  @override
  Widget buildPreview() => CameraPreview(_controller!);

  @override
  Future<Uint8List> takePhoto() async {
    final photo = await _controller!.takePicture();
    return photo.readAsBytes();
  }

  @override
  Future<void> dispose() async => _controller?.dispose();
}
