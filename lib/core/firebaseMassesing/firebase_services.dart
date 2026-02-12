import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class TokenManager {
  static final TokenManager _instance = TokenManager._internal();

  factory TokenManager() {
    return _instance;
  }

  TokenManager._internal();

  String? fcmToken = 'fcm_token';
  String? deviceToken;

  Future<void> initializeTokens() async {
    
    await _generateFCMToken();

  }

  Future<void> _generateFCMToken() async {
    try {
      if (fcmToken != null) {
        fcmToken = await FirebaseMessaging.instance.getToken();
        // proceed
      } else {
        // handle the null case, maybe retry or show error
      }
      print("FCM Token: $fcmToken");
    } catch (e) {
      print("Error generating FCM token: $e");
    }
  }

  Future<void> _generateDeviceToken() async {
    try {
      deviceToken = await generateDeviceId();
      print("Device Token: $deviceToken");
    } catch (e) {
      print("Error generating device token: $e");
    }
  }

  Future<String> generateDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id ?? 'Unknown Android ID';
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor ?? 'Unknown iOS ID';
    } else {
      return 'Unsupported Platform';
    }
  }
}
