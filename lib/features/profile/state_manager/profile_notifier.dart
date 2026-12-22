import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../../core/services/local_storage/local_storage.dart';
import 'child_profile.dart';

class ProfileNotifier extends ChangeNotifier {
  ProfileNotifier() {
    final saved = LocalStorage.read(_key);
    if (saved != null) _child = ChildProfile.fromJson(jsonDecode(saved));
  }

  static const _key = 'child';

  ChildProfile _child = const ChildProfile();

  ChildProfile get child => _child;

  void update(ChildProfile child) {
    _child = child;
    LocalStorage.write(_key, jsonEncode(child.toJson()));
    notifyListeners();
  }
}
