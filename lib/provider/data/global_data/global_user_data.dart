import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

import '../../../data/model/AutoLoginModel/auto_login_model.dart' as auto;


class GlobalUser {
  static final ValueNotifier<auto.Data?> _userNotifier = ValueNotifier<auto.Data?>(null);

  static ValueListenable<auto.Data?> get userNotifier => _userNotifier;

  static auto.Data? get userData => _userNotifier.value;

  static void setUserData(auto.AutoLoginModel model) {
    _userNotifier.value = model.data;
  }

  static void clear() {
    _userNotifier.value = null;
  }
}
