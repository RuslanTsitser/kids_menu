import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../app_platform/app_platform.dart';

/// На iOS страница выезжает справа, на Android — снизу вверх как в Material.
Route<T> appPageRoute<T>(WidgetBuilder builder) {
  if (AppPlatform.isIOS) {
    return CupertinoPageRoute<T>(builder: builder);
  }
  return MaterialPageRoute<T>(builder: builder);
}
