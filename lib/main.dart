import 'dart:convert';

import 'package:customer/ApiServices/Device_Id.dart';
import 'package:customer/logic/airport/airport_cubit.dart';
import 'package:customer/logic/authentication/auth_cubit.dart';
import 'package:customer/logic/bottom_nav/bottom_nav_cubit.dart';
import 'package:customer/logic/cancel_ride/cancel_booking_cubit.dart';
import 'package:customer/logic/driverCounter/driver_count_cubit.dart';
import 'package:customer/logic/home/home_cubit.dart';
import 'package:customer/logic/notification/notification_cubit.dart';
import 'package:customer/logic/profile/profile_cubit.dart';
import 'package:customer/logic/radio_cubit.dart';
import 'package:customer/logic/settings/settings_cubit.dart';
import 'package:customer/payment_token/bloc/cubit/payment_token_cubit.dart';
import 'package:customer/provider/data/global_data/global_user_data.dart';
import 'package:customer/provider/view_model/category_view_model.dart';
import 'package:customer/provider/view_model/create_booking_view_model.dart';
import 'package:customer/provider/view_model/profile_view_model.dart';
import 'package:customer/provider/view_model/recent_search.dart';
import 'package:customer/view/bookings/booking/bloc/booking_detail_cubit.dart';
import 'package:customer/view/bookings/booking/bloc/confirmBooking_cubit.dart';
import 'package:customer/view/bookings/booking_detail/bloc/trip_detail_cubit.dart';
import 'package:customer/view/bookings/my_trip/bloc/cubit/my_trip_cubit.dart';
import 'package:customer/view/coupons/bloc/cubit/coupons_cubit.dart';
import 'package:customer/view/driver_list/cubit/driver_list_cubit.dart';
import 'package:customer/view/home/driver/assigned_vendor_cubit/assigned_vendor_cubit.dart';
import 'package:customer/view/profile/widgets/image_picker_cubit.dart';
import 'package:customer/view/rating/bloc/rating_cubit.dart';
import 'package:customer/view/refer_and_earn/bloc/refer_earn_cubit.dart';
import 'package:customer/view/settings/bloc/help_support_cubit.dart';
import 'package:customer/view/wallet/cubit/cubit_class.dart';
import 'package:customer/view/wallet/cubit/verify_payment_cubit.dart';
import 'package:customer/view/wallet/cubit/wallet_bal_cubit.dart';
import 'package:customer/view/wallet/cubit/wallet_historycubit_class.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/share_preference.dart';
import 'package:showcaseview/showcaseview.dart';
import 'core/extensions/global_variable.dart';
import 'core/firebaseMassesing/firebase_messaging_Service.dart';

import 'core/routes/my_routes.dart';
import'package:provider/provider.dart';

import 'core/routes/routes_constant.dart';
import 'core/utils/notification_utils.dart';
import 'logic/calender_logic/date_time_pick.dart';
import 'logic/internet/internet_cubit.dart';
import 'logic/splace/splash_cubit.dart';




Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharePreference.init();
  await Firebase.initializeApp();
  await setupFlutterNotifications();
  // await FirebaseMessagingService.initialize();




  final deviceInfo = DeviceId();
  final info = await deviceInfo.getDeviceId();
  print('✅ Device ID Info ---> $info');

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  FirebaseMessaging.onMessage.listen(showFlutterNotification);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await FirebaseMessaging.instance.requestPermission();
  runApp(ShowCaseWidget(builder: (context) => const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    super.initState();

    // App terminated state
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      print('Initial message: ${message?.data}');
      if (message != null) {
        final customEvent = message.data['custom'];
        print('Custom event from initial message: $customEvent');
        if (customEvent != null && customEvent.isNotEmpty) {

          Future.delayed(Duration(milliseconds: 500), () {
            handleNotificationTap(customEvent);
          });
        }
      }
    });

    // Background state
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('Notification opened from background');
      print('Message data: ${message.data}');
      final customEvent = message.data['custom'];
      print('Custom event: $customEvent');
      if (customEvent != null && customEvent.isNotEmpty) {
        handleNotificationTap(customEvent);
      }
    });

    // FirebaseMessaging.instance.getInitialMessage().then((message) {
    //   print('message is $message');
    //   if (message != null) {
    //     final payload = message.data['custom'];
    //     if (payload != null) {
    //       handleNotificationTap(jsonEncode(jsonDecode(payload)));
    //     }
    //   }
    // });

    // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    //   final payload = message.data['custom'];
    //   print('notification message --->${message.data}');
    //   if (payload != null) {
    //     handleNotificationTap(jsonEncode(jsonDecode(payload)));
    //   }
    // });
  }
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProfileViewModel()),
        ChangeNotifierProvider(create: (_) => CreateBookingViewModel()),
        ChangeNotifierProvider(create: (_) => CategoryViewModel()),
        ChangeNotifierProvider(create: (_) => RecentSearchCity()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => InternetCubit()),
          BlocProvider(create: (_) => SplashCubit()),
          BlocProvider(create: (_) => NotificationCubit()),
          BlocProvider(create: (_) => BottomNavCubit()),
          BlocProvider(create: (_) => HomeCubit()),
          BlocProvider(create: (_) => AuthCubit()),
          BlocProvider(create: (_) => DriverContCubit()),
          BlocProvider(create: (_) => SettingsCubit()),
          BlocProvider(create: (_) => ProfileCubit()),
          BlocProvider(create: (_) => ImagePickerCubit()),
          BlocProvider(create: (_) => RadioCubit()),
          BlocProvider(create: (_) => DateTimeCubit()),
          BlocProvider(create: (_) => AirportCubit()),
          BlocProvider(create: (_) => AmountCubit()),
          BlocProvider(create: (_) => WalletHistoryCubit()),
          BlocProvider(
            create:
                (_) =>
                    WalletBalCubit()
                      ..getWalletBal(GlobalUser.userData?.id ?? 'N/A'),
          ),
          BlocProvider(create: (_) => DriverListCubit()),
          BlocProvider(create: (_) => PaymentTokenCubit()),
          BlocProvider(create: (_) => VerifyPaymentCubit()),
          BlocProvider(create: (_) => MyTripCubit()),
          BlocProvider(create: (_) => BookingDetailCubit()),
          BlocProvider(create: (_) => CouponsCubit()),
          BlocProvider(create: (_) => ConfirmBookingCubit()),
          BlocProvider(create: (_) => CancelBookingCubit()),
          BlocProvider(create: (_) => AssignedVendorCubit()),
          BlocProvider(create: (_) => HelpSupportCubit()),
          BlocProvider(create: (_)=> ReferEarnCubit()),
          BlocProvider(create: (_)=> TripDetailCubit()),
          BlocProvider(create: (_)=> RatingCubit()),
        ],
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return ScreenUtilInit(
              designSize: const Size(375, 812),
              splitScreenMode: true,
              builder:
                  (context, child) => GlobalLoaderOverlay(
                    overlayColor: context.appColor.whiteColor.withOpacity(0.5),
                    useDefaultLoading: false,
                    overlayWidgetBuilder:
                        (progress) =>
                            const Center(child: CircularProgressIndicator()),
                    child: MaterialApp.router(
                      routerConfig: MyRoutes.router,
                      debugShowCheckedModeBanner: false,
                      themeMode: ThemeMode.light,
                      title: 'Cab Trip Travel',
                      theme: ThemeData(
                        scaffoldBackgroundColor: Colors.white,
                        appBarTheme: const AppBarTheme(
                          backgroundColor: Colors.white,
                          elevation: 0,
                          iconTheme: IconThemeData(color: Colors.black),
                          titleTextStyle: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
            );
          },
        ),
      ),
    );
  }


}
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('message recieved ${message.data}');
  await Firebase.initializeApp();
  await setupFlutterNotifications();
  await showFlutterNotification(message);
}

Future<void> setupFlutterNotifications() async {
  const androidSettings =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  final iosSettings = DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
  );

  final settings = InitializationSettings(
    android: androidSettings,
    iOS: iosSettings,
  );

  await flutterLocalNotificationsPlugin.initialize(
    settings,
    onDidReceiveNotificationResponse: (NotificationResponse response) {
      print('response--->${response.data}');


      if (response.payload != null) {
        handleNotificationTap(response.payload!);
      }
    },
  );

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
}

void handleNotificationTap(String customEvent) {
  try {
    if (customEvent.isEmpty) return;
    print('Custom event received: $customEvent');

    final context = GlobalVariable.globalScaffoldKey.currentContext;
    if (context == null) return;

    switch (customEvent) {
      case 'booking_complete':
        context.go( RoutesConstant.MY_TRIPS,  extra: {'fromNotification': true},);
        break;
      case 'notification':
        context.go( RoutesConstant.NOTIFICATIONS,  extra: {'fromNotification': true},);
      default:
        debugPrint('Unknown event: $customEvent');
    }
  } catch (e) {
    debugPrint('Error handling notification tap: $e');
  }
}

Future<void> showFlutterNotification(RemoteMessage message) async {

  final String title = message.data['title'] ?? 'No Title';
  final String body = message.data['body'] ?? 'No Body';
  final String? customData = message.data['custom'];

  String? event, id;
  if (customData != null && customData.isNotEmpty) {
    // try{
    //   final customJson = jsonDecode(customData);
    //   print('custom Json is $customJson');
    //   event = customJson['event']?.toString();
    //   print('event is $event');
    //   id = customJson['id']?.toString();
    // } catch (e) {
    //   debugPrint('Error parsing custom data: $e');
    // }
  }




  final String channelId = 'cab_trip_channel';
  final String channelName = 'Notifications';

  final androidDetails = AndroidNotificationDetails(
    channelId,
    channelName,
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
    enableVibration: true,
    icon: '@mipmap/ic_launcher',

  );

  final iosDetails = DarwinNotificationDetails(
    presentAlert: true,
    presentBadge: true,
    presentSound: true,
  );

  final notificationDetails = NotificationDetails(
    android: androidDetails,
    iOS: iosDetails,
  );

  final payloadData = jsonEncode({'event': event ?? '', 'id': id ?? ''});
  await flutterLocalNotificationsPlugin.show(
    0,
    title,
    body,
    notificationDetails,
    payload: customData,
  );


}

