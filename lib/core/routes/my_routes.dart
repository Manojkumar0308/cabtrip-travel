import 'package:customer/core/general_widgets/internet_aware_widget.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:customer/logic/driverCounter/driver_count_cubit.dart';
import 'package:customer/logic/notification/notification_cubit.dart';
import 'package:customer/logic/settings/settings_cubit.dart';
import 'package:customer/view/bookings/bookings_detail_screen.dart';
import 'package:customer/view/bookings/my_trip/my_trip.dart';
import 'package:customer/view/bookings/my_trip/my_trip_booking_detail.dart';
import 'package:customer/view/bottom_nav/bottom_nav_screen.dart';
import 'package:customer/view/coupons/view/coupon_screen.dart';
import 'package:customer/view/home/driver/driver_detail.dart';
import 'package:customer/view/home/driver/driver_list_screen.dart';
import 'package:customer/view/home/local_rental/local_packages.dart';
import 'package:customer/view/home/vahicle_category_screen.dart';
import 'package:customer/view/home/widgets/find_driver_counter_screen.dart';
import 'package:customer/view/notification_screen.dart';
import 'package:customer/view/profile/complete_profile_screen.dart';
import 'package:customer/view/profile/widgets/city_screen.dart';
import 'package:customer/view/profile/widgets/state_screen.dart';
import 'package:customer/view/review_pay_screen/review_pay_screen.dart';
import 'package:customer/view/settings/help_support_screen.dart';
import 'package:customer/view/settings/setting_screen.dart';
import 'package:customer/view/settings/user_profile.dart';
import 'package:customer/view/wallet/my_wallet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../logic/authentication/auth_cubit.dart';
import '../../view/airport_list/airport_list.dart';
import '../../view/authentication_screen/send_otp_screen.dart';
import '../../view/authentication_screen/verify_otp_screen.dart';
import '../../view/coupons/view/booking_coupons.dart';
import '../../view/home/widgets/select_package_screen.dart';
import '../../view/refer_and_earn/refer_and_earn.dart';
import '../../view/splash_screen/splash_screen.dart';
import '../../view/wallet/cubit/wallet_bal_cubit.dart';
import '../../view/wallet_transactions/wallet_transactions.dart';
import '../extensions/global_variable.dart';

/// Route names as constants
class MyRoutes {
  static GoRouter router = GoRouter(
    navigatorKey: GlobalVariable.globalScaffoldKey,
    initialLocation: RoutesConstant.SPLASH,
    // errorBuilder: (context, state) =>const SplashScreen(),
    routes: [
      animatedGoRoute(
        path: RoutesConstant.SPLASH,
        name: RoutesConstant.SPLASH,
        pageBuilder:
            (context, state) => InternetAwareWidget(child: SplashScreen()),
      ),

      animatedGoRoute(
        path: RoutesConstant.SEND_OTP,
        name: RoutesConstant.SEND_OTP,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubit(),
              child: const InternetAwareWidget(child: SendOtpScreen()),
            ),
      ),
      animatedGoRoute(
        path: RoutesConstant.VERIFY_OTP,
        name: RoutesConstant.VERIFY_OTP,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubit(),
              child: InternetAwareWidget(child: VerifyOtpScreen()),
            ),
      ),

      animatedGoRoute(
        path: RoutesConstant.COMPLETE_PROFILE,
        name: RoutesConstant.COMPLETE_PROFILE,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubit(),
              child: InternetAwareWidget(child: CompleteProfileScreen()),
            ),
      ),
      animatedGoRoute(
        path: RoutesConstant.STATE_SCREEN,
        name: RoutesConstant.STATE_SCREEN,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubit(),
              child: InternetAwareWidget(child: StateScreen()),
            ),
      ),
      // animatedGoRoute(
      //   path: RoutesConstant.CITY_SCREEN,
      //   name: RoutesConstant.CITY_SCREEN,
      //
      //   pageBuilder:
      //       (context, state) => BlocProvider(
      //     create: (context) => AuthCubit(),
      //     child: InternetAwareWidget(child: CityScreen()),
      //   ),
      // ),
      animatedGoRoute(
        path: RoutesConstant.CITY_SCREEN,
        name: RoutesConstant.CITY_SCREEN,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?; // nullable
          final String selectAddressType = extra?['selectAddressType'] ?? '';

          return BlocProvider(
            create: (context) => AuthCubit(),
            child: InternetAwareWidget(
              child: CityScreen(selectAddressType: selectAddressType),
            ),
          );
        },
      ),

      animatedGoRoute(
        path: RoutesConstant.BOTTOM_NAV,
        name: RoutesConstant.BOTTOM_NAV,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => NotificationCubit(),
              child: const InternetAwareWidget(child: BottomNavScreen()),
            ),
      ),
      animatedGoRoute(
        path: RoutesConstant.BOOKING_COUPONS,
        name: RoutesConstant.BOOKING_COUPONS,
        pageBuilder:
            (context, state) => BlocProvider(
          create: (context) => NotificationCubit(),
          child: const InternetAwareWidget(child: BookingCoupons()),
        ),
      ),

      animatedGoRoute(
        path: RoutesConstant.VEHICLE_CATEGORY,
        name: RoutesConstant.VEHICLE_CATEGORY,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => NotificationCubit(),
              child: const InternetAwareWidget(child: VehicleCategoryScreen()),
            ),
      ),

      animatedGoRoute(
        path: RoutesConstant.HELP_SCREEN,
        name: RoutesConstant.HELP_SCREEN,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => NotificationCubit(),
              child: const InternetAwareWidget(child: HelpSupportScreen()),
            ),
      ),

      animatedGoRoute(
        path: RoutesConstant.LOCAL_PACKAGE_SCREEN,
        name: RoutesConstant.LOCAL_PACKAGE_SCREEN,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => NotificationCubit(),
              child: const InternetAwareWidget(child: SelectPackageScreen()),
            ),
      ),

      animatedGoRoute(
        path: RoutesConstant.USER_PROFILE_SCREEN,
        name: RoutesConstant.USER_PROFILE_SCREEN,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => NotificationCubit(),
              child: const InternetAwareWidget(child: UserProfileScreen()),
            ),
      ),

      animatedGoRoute(
        path: RoutesConstant.AIRPORTLIST,
        name: RoutesConstant.AIRPORTLIST,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?; // nullable
          final String selectAddressType = extra?['selectAddressType'] ?? '';
          return BlocProvider(
            create: (context) => NotificationCubit(),
            child: InternetAwareWidget(
              child: AirportListScreen(selectAddressType: selectAddressType),
            ),
          );
        },
      ),
      animatedGoRoute(
        path: RoutesConstant.MY_TRIP_BOOKING,
        name: RoutesConstant.MY_TRIP_BOOKING,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => NotificationCubit(),
              child: const InternetAwareWidget(
                child: MyTripBookingScreen(showAppBar: true),
              ),
            ),
      ),
      animatedGoRoute(
        path: RoutesConstant.MY_WALLET,
        name: RoutesConstant.MY_WALLET,

        pageBuilder:
            (context, state) {
              final extras = state.extra as Map<String, dynamic>?;
              final customerId = extras?["customerId"].toString() ?? 'N/A';
           final payableAmount =   extras?["payableAmount"]?.toString();
             final bookingId= extras?["bookingId"];
             final betId= extras?["betId"];
             final couponIds = extras?["couponIds"];
             final baseFare= extras?["baseFare"];
             final gstAmt= extras?["gstAmt"];
             final totalFare = extras?["totalFare"];
            final  paymentOptions = extras?["paymentOptions"];
             final paymentOptionId= extras?["paymentOptionId"];
             final rechargeAmount = extras?["rechargeAmount"];
          return   BlocProvider(
            create: (context) => NotificationCubit(),
            child: InternetAwareWidget(
              child: BlocProvider.value(
                value: context.read<WalletBalCubit>(),
                child:  MyWallet(showAppbar: true,
                  customerId:customerId,
                  bookingId: bookingId,
                  betId: betId,
                  couponIds:couponIds,
                  baseFare: baseFare,
                  gstAmt: gstAmt,
                  totalFare: totalFare,
                  paymentOptions: paymentOptions,
                  paymentOptionId: paymentOptionId,
                  payableAmount: payableAmount,
                  rechargeAmount: rechargeAmount,

                   ),

              ),
            ),
          );
            }


      ),

      animatedGoRoute(
        path: RoutesConstant.LOGIN,
        name: RoutesConstant.LOGIN,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => NotificationCubit(),
              child: const InternetAwareWidget(child: SendOtpScreen()),
            ),
      ),

      animatedGoRoute(
        path: RoutesConstant.NOTIFICATIONS,
        name: RoutesConstant.NOTIFICATIONS,
        pageBuilder:
            (context, state){
              final extra = state.extra as Map<String, dynamic>?; // ✅ Correct type

              final bool fromNotification = extra?['fromNotification'] ?? false;
          return  BlocProvider(
            create: (context) => NotificationCubit(),
            child: InternetAwareWidget(child: NotificationScreen(fromNotification: fromNotification,)),
          );
  }

      ),
      animatedGoRoute(
        path: RoutesConstant.MY_TRIP_BOOKINGDetail,
        name: RoutesConstant.MY_TRIP_BOOKINGDetail,
        pageBuilder:
            (context, state) {
              final extra = state.extra as Map<String, dynamic>?; // ✅ Correct type
              final bookingId = extra?['bookingId'].toString() ?? 'N/A';
          return BlocProvider(
              create: (context) => NotificationCubit(),
              child:  InternetAwareWidget(child: MyTripBookingDetail(bookingId: bookingId,)),
            );}
      ),
      animatedGoRoute(
        path: RoutesConstant.TRANSACTION_HISTORY,
        name: RoutesConstant.TRANSACTION_HISTORY,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => NotificationCubit(),
              child: InternetAwareWidget(
                child: WalletTransactions(showAppbar: true),
              ),
            ),
      ),
      animatedGoRoute(
        path: RoutesConstant.REFER_EARN,
        name: RoutesConstant.REFER_EARN,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => NotificationCubit(),
              child: InternetAwareWidget(child: ReferAndEarn(showAppbar: true)),
            ),
      ),
      animatedGoRoute(
        path: RoutesConstant.MY_TRIPS,
        name: RoutesConstant.MY_TRIPS,
        pageBuilder:
            (context, state) {
              final extra = state.extra as Map<String, dynamic>?; // ✅ Correct type

              final bool fromNotification = extra?['fromNotification'] ?? false;
          return   BlocProvider(
            create: (context) => NotificationCubit(),
            child: InternetAwareWidget(
              child: MyTripBookingScreen(showAppBar: true,fromNotification: fromNotification,),
            ),
          );
  }

      ),

      //Coupons Screen
      animatedGoRoute(
        path: RoutesConstant.COUPONS,
        name: RoutesConstant.COUPONS,
        pageBuilder:
            (context, state) => BlocProvider(
          create: (context) => NotificationCubit(),
          child: InternetAwareWidget(
            child: CouponScreen(showAppBar: true),
          ),
        ),
      ),

      animatedGoRoute(
        path: RoutesConstant.FIND_DRIVER,
        name: RoutesConstant.FIND_DRIVER,
        pageBuilder: (context, state) {
          final extra = state.extra is Map<String, dynamic> ? state.extra as Map<String, dynamic> : null;

          final Map<String, dynamic> mapValue = extra?['mapValue'] ?? {};
          final bookingId = extra?['bookingId']?.toString() ?? 'N/A';
          final toPlace = extra?['toPlace']?.toString() ?? 'N/A';
          final dropPlace = extra?['dropPlace']?.toString() ?? 'N/A';

          return BlocProvider(
            create: (context) => NotificationCubit(),
            child: InternetAwareWidget(
              child: FindDriverCounterScreen(data: mapValue,bookingId:bookingId.toString(), toPlace: toPlace, dropPlace: dropPlace,),
            ),
          );
        },
      ),
      animatedGoRoute(
        path: RoutesConstant.SETTING_SCREEN,
        name: RoutesConstant.SETTING_SCREEN,
        pageBuilder:
            (context, state) => BlocProvider(
              create: (context) => SettingsCubit(),
              child: const InternetAwareWidget(child: SettingScreen()),
            ),
      ),

      animatedGoRoute(
        path: RoutesConstant.DRIVER_LIST,
        name: RoutesConstant.DRIVER_LIST,
        pageBuilder:
            (context, state) {
              final extra = state.extra as Map<String, dynamic>?; // ✅ Correct type
              final bookingId = extra?['bookingId'].toString() ?? 'N/A';

              return BlocProvider(
              create: (context) => SettingsCubit(),
              child:  InternetAwareWidget(child: DriverListScreen(bookingId: bookingId.toString(),)),
            );}
      ),

      animatedGoRoute(
        path: RoutesConstant.DRIVER_DETAIL,
        name: RoutesConstant.DRIVER_DETAIL,
        pageBuilder: (context, state) {
          // final extra = state.extra;
          // Map<String, dynamic> bookingDetail = {};
          //
          // if (extra is Map) {
          //   final bd = extra['bookingDetail'];
          //   if (bd is Map) {
          //     bookingDetail = Map<String, dynamic>.from(bd);
          //   }
          // }
          return BlocProvider(
            create: (context) => SettingsCubit(),
            child:  InternetAwareWidget(child: DriverDetailScreen(bookingDetail: {} )),
          );
        },
      ),

      animatedGoRoute(
        path: RoutesConstant.BOOKING_DETAIL,
        name: RoutesConstant.BOOKING_DETAIL,
        pageBuilder:
            (context, state) {
              final extra = state.extra as Map<String, dynamic>?; // ✅ Correct type
              final bookingId = extra?['bookingId'].toString() ?? 'N/A';
          return BlocProvider(
              create: (context) => SettingsCubit(),
              child:  InternetAwareWidget(child: BookingDetailsPage(bookingId: bookingId.toString(),)),
            );}
      ),

      animatedGoRoute(
        path: RoutesConstant.REVIEW_PAY_SCREEN,
        name: RoutesConstant.REVIEW_PAY_SCREEN,
        pageBuilder:
            (context, state) {
              final extra = state.extra as Map<String, dynamic>?; // ✅ Correct type
              final bookingId = extra?['bookingId']?.toString() ?? 'N/A';
              final paymentOptionType = extra?['paymentOptionType'] as String?;
              final paymentOptionId = extra?['paymentOptionId'] as String?;
              final couponId = extra?['couponId'] as String?;
          return BlocProvider(
              create: (context) => SettingsCubit(),
              child:  InternetAwareWidget(child: ReviewPayScreen(bookingId: bookingId.toString(), paymentOptionType:  paymentOptionType,paymentOptionId:paymentOptionId, couponId: couponId,)),
            );}
      ),
    ],
  );
}

GoRoute animatedGoRoute({
  required String path,
  required String name,
  ExitCallback? onExitPage,
  required Widget Function(BuildContext, GoRouterState) pageBuilder,
}) {
  return GoRoute(
    path: path,
    name: name,
    onExit: onExitPage,

    pageBuilder:
        (context, state) => CustomTransitionPage<void>(
          key: state.pageKey,
          transitionDuration: const Duration(milliseconds: 500),
          child: pageBuilder(context, state),
          transitionsBuilder: (_, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(
                  begin: const Offset(1.0, 0),
                  end: Offset.zero,
                ).chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween(begin: 0.95, end: 1.0)
                      .chain(CurveTween(curve: Curves.easeInOut))
                      .animate(animation),
                  child: child,
                ),
              ),
            );
          },
        ),
  );
}

class CustomSlideTransition extends CustomTransitionPage<void> {
  CustomSlideTransition({super.key, required super.child})
    : super(
        transitionDuration: const Duration(milliseconds: 250),
        transitionsBuilder: (_, animation, __, child) {
          return SlideTransition(
            position: animation.drive(
              Tween(
                begin: const Offset(1.5, 0),
                end: Offset.zero,
              ).chain(CurveTween(curve: Curves.bounceIn)),
            ),
            child: child,
          );
        },
      );
}
