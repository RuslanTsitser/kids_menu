import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'app_storage.dart';

class AppStorageImpl implements AppStorage {
  Future<File> get _file async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/kids_menu.json');
  }

  @override
  Future<String?> read() async {
    final file = await _file;
    return await file.exists() ? file.readAsString() : null;
  }

  @override
  Future<void> write(String value) async {
    final file = await _file;
    await file.writeAsString(value);
  }
}
