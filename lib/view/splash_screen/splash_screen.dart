import 'package:customer/core/const/images/app_images.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/firebaseMassesing/firebase_services.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/data/model/AutoLoginModel/auto_login_model.dart';
import 'package:customer/data/repository/api_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/logic/base_state.dart';
import 'package:customer/logic/splace/splash_cubit.dart';
import 'package:go_router/go_router.dart';

import '../../ApiServices/Device_Id.dart';
import '../../provider/data/global_data/global_user_data.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  double _scale = 0.0;
  final TokenManager tokenManager = TokenManager();
  @override
  void initState() {
    super.initState();

    // Start animation almost instantly
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _scale = 1.0;
        });
      }
    });

    // Navigate after animation finishes
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        initializeAndLogin();
      }
    });
  }
  Future<void> initializeAndLogin() async {
    final deviceIdHelper = DeviceId();
    final deviceId = await deviceIdHelper.getDeviceId();
    if (deviceId != null) {
      SharePreference.setDeviceId = deviceId;
    }
    // context.push(RoutesConstant.SEND_OTP);
   await _fetchAutoLoginData();
  }
  // Future<void> _fetchAutoLoginData() async {
  //   context.read<SplashCubit>().changeLoading(true);
  //   await tokenManager.initializeTokens();
  //   if (mounted && tokenManager.fcmToken != null) {
  //     context.read<SplashCubit>().updateToken(tokenManager.fcmToken!);
  //   }
  //   try {
  //     AutoLoginModel? profileData = await ApiRepository().autoLogin(
  //       SharePreference.getToken,
  //       SharePreference.getDeviceId,
  //     );
  //     if (mounted) {
  //       if (profileData != null && profileData.status == true ) {
  //         GlobalUser.setUserData(profileData);
  //         if(profileData.data!.fullName!.isEmpty){
  //           context.read<SplashCubit>().changeLoading(false);
  //           context.push( RoutesConstant.COMPLETE_PROFILE);
  //         }
  //         else{
  //           context.read<SplashCubit>().changeLoading(false);
  //           context.clearAndPush(routePath: RoutesConstant.BOTTOM_NAV);
  //           // context.push(RoutesConstant.SEND_OTP);
  //         }
  //       } else {
  //         context.read<SplashCubit>().changeLoading(false);
  //         context.push( RoutesConstant.SEND_OTP);
  //       }
  //     }
  //   } catch (ex) {
  //     context.read<SplashCubit>().changeLoading(false);
  //     if (!context.read<SplashCubit>().isInternet) {
  //       context.read<SplashCubit>().setOnReconnect(() {
  //         initializeAndLogin();
  //       });
  //     }
  //     print('Error: ${ex.toString()}');
  //   }
  // }
  Future<void> _fetchAutoLoginData() async {
    final splashCubit = context.read<SplashCubit>();
    splashCubit.changeLoading(true);

    try {

      await tokenManager.initializeTokens();

      if (mounted && tokenManager.fcmToken != null) {
        splashCubit.updateToken(tokenManager.fcmToken!);
      }


      final token = SharePreference.getToken;
      final deviceId = SharePreference.getDeviceId;

      if (token == null || token.isEmpty || deviceId == null || deviceId.isEmpty ) {
        splashCubit.changeLoading(false);
        debugPrint(" Token or Device ID not found — redirecting to Send OTP");
        if (mounted) context.push(RoutesConstant.SEND_OTP);
        return;
      }


      final AutoLoginModel? profileData =
      await ApiRepository().autoLogin(token, deviceId);

      splashCubit.changeLoading(false);

      if (!mounted) return;


      if (profileData != null && profileData.status == true) {

        GlobalUser.setUserData(profileData);

        final user = profileData.data!;
        debugPrint(" AutoLogin Success for ${user.fullName} (ID: ${user.id})");
        if(user.profileStatus == "Deleted"){
          context.clearAndPush(routePath: RoutesConstant.SEND_OTP, extra: {});
        }

       else if (user.fullName == null || user.fullName!.trim().isEmpty ) {
          context.push(RoutesConstant.COMPLETE_PROFILE);
        } else {
          context.clearAndPush(routePath: RoutesConstant.BOTTOM_NAV, extra: {});
        }
      } else {

        debugPrint(" AutoLogin Failed: ${profileData?.message}");
        context.push(RoutesConstant.SEND_OTP);
      }
    } catch (ex, st) {
      splashCubit.changeLoading(false);

      if (!splashCubit.isInternet) {
        splashCubit.setOnReconnect(() {
          initializeAndLogin();
        });
      }

      debugPrint(' Exception in _fetchAutoLoginData: $ex');
      debugPrint('StackTrace: $st');

      if (mounted) context.push(RoutesConstant.SEND_OTP);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    //  backgroundColor: Colors.white,
      body: BlocBuilder<SplashCubit, BaseState>(
        builder: (context, state) {
          return Center(
            child:
            AnimatedScale(
              scale: _scale,
              duration: const Duration(seconds: 2),
              curve: Curves.easeInOut,
              child: Image.asset(
                AppImages.appLogo,
                width: 250,
                height: 250,

              ),
            ),
          );
        },
      ),
    );
  }
}
