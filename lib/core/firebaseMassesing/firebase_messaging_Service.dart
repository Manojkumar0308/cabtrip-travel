
import 'dart:convert';

import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../extensions/global_variable.dart';

class FirebaseMessagingService {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
  FlutterLocalNotificationsPlugin();

  // Notification channel for Android
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'cab_trip_channel', // id
    'Cab Trip Notifications', // name
    description: 'This channel is used for important notifications.',
    importance: Importance.max,
  );

  // Initialize FCM + Local Notifications
  static Future<void> initialize() async {
    // Request permissions (iOS)
    await _fcm.requestPermission(alert: true, badge: true, sound: true);

    // Initialize local notifications
    const AndroidInitializationSettings androidInit =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initSettings =
    InitializationSettings(android: androidInit);
    await _localNotifications.initialize(initSettings);

    // Create channel for Android
    await _localNotifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen(_handleMessage);

    // Handle background/terminated messages
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);

    // Optional: handle background messages with a handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  // Background handler
  @pragma('vm:entry-point')
  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await _showNotification(message);
  }

  // Common message handler
  static void _handleMessage(RemoteMessage message) {
    _showNotification(message);
  }

  void handleNotificationTap(String payload) {
    try {
      if (payload.isEmpty) return;
      final Map<String, dynamic> data = jsonDecode(payload);
      final String? event = data['event'];

      final context = GlobalVariable.globalScaffoldKey.currentContext;
      if (context == null) return;

      switch (event) {
        case 'booking_complete':
          context.push(RoutesConstant.MY_TRIPS);
          break;

        default:
          debugPrint('Unknown event: $event');
      }
    } catch (e) {
      debugPrint('Error handling notification tap: $e');
    }
  }





  // Show notification
  static Future<void> _showNotification(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    Map<String, dynamic> data = message.data;

    String title = notification?.title ?? data['title'] ?? 'Cab Trip';
    String body = notification?.body ?? data['body'] ?? 'You have a new message';
    String payload = data['custom'] ?? '';
    print('data received on notification $data');
    if (payload != null && payload.isNotEmpty) {

    }
    // Android
    AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      _channel.id,
      _channel.name,
      channelDescription: _channel.description,
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    NotificationDetails details = NotificationDetails(android: androidDetails);

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      details,
      payload: payload,
    );
  }


}