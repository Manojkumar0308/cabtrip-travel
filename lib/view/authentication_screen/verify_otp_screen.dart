import 'dart:async';
import 'package:customer/ApiServices/Device_Id.dart';
import 'package:customer/core/const/string/app_string.dart';
import 'package:customer/core/const/svg/AppSVG.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/custom_button_widget.dart';
import 'package:customer/core/general_widgets/custom_leading_appbar.dart';
import 'package:customer/core/general_widgets/custom_text_form_field_widget_otp.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/core/toast_helper.dart';
import 'package:customer/data/model/VerifyOtpModel/verify_otp_model.dart';
import 'package:customer/data/model/loginModel/login_model.dart';
import 'package:customer/data/repository/api_repository.dart';
import 'package:customer/logic/authentication/auth_cubit.dart';
import 'package:customer/logic/base_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  int _counter = 30;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }
  Future<void> _verifyOtpData(BuildContext context, String otp,
      String deviceId, String fcmToken, AuthCubit authCubit) async {
    try {
      VerifyOtpModel? otpData = await ApiRepository().verifyOtp(
          otp, deviceId, fcmToken);
      if (otpData!.status == true) {
        authCubit.setLoading(false);
        showSuccessToast(context, otpData.message!);
        if(otpData.data!.fullName!.isEmpty) {
          context.clearAndPush(routePath: RoutesConstant.COMPLETE_PROFILE, extra: {});
        }
        else{
          context.clearAndPush(routePath: RoutesConstant.BOTTOM_NAV, extra: {});
        }
      }
      else {
        authCubit.setLoading(false);
        showErrorToast(context, otpData.message!);
      }
    }
    catch (ex) {
      showErrorToast(context, ex.toString());
      authCubit.setLoading(false);
      print('Error: ${ex.toString()}');
    }
  }
  void resendOtpApi() async {
    try{
      LoginModel? loginData = await ApiRepository().login(SharePreference.getMobileNumber);
      String? message = loginData!.message;
      showSuccessToast(context, message!);

    }
    catch(ex){
      print('Error sending otp ${ex.toString()}');
      showErrorToast(context, ex.toString());
    }
  }
  void _startTimer() {
    _timer?.cancel();
    setState(() => _counter = 30);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_counter > 0) {
        setState(() => _counter--);
      } else {
        timer.cancel();
      }
    });
  }

  void _resendOtp() {
    if (_counter == 0) {
      _startTimer();
      resendOtpApi();
      // Add your resend OTP API call here if needed.
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsRes.appColor,
      appBar: CustomLeadingAppbar(
        screenName: '',
        showActions: false,
        backgroundColor: ColorsRes.appColor,
      ),
      body: Column(
        children: [
          _buildTopContainer(),
          Expanded(child: _buildBottomContainer(context)),
        ],
      ),
    );
  }

  Widget _buildTopContainer() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.zero,
      decoration:  BoxDecoration(
        color: ColorsRes.appColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(34),
          bottomRight: Radius.circular(34),
        ),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.center,
            child: SvgPicture.asset(AppSVG.appLogoSVG),
          ),
          Gap(10.h),
        ],
      ),
    );
  }

  Widget _buildBottomContainer(BuildContext context) {
    final authCubit = context.read<AuthCubit>();

    return Container(
      margin: const EdgeInsets.only(top: 30),
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration:  BoxDecoration(
        color: ColorsRes.offDarkWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(34),
          topRight: Radius.circular(34),
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Gap(26.h),
            Text(
              AppString.otpNotes,
              style: context.bodyTxtStyle.copyWith(
                color: Colors.black,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),
            Gap(5.h),
            _buildPhoneNumberRow(),
            Gap(36.h),
            CustomTextFormFieldWidgetOtp(
              controller: authCubit.phoneNumber,
              maxLines: 1,
              maxLength: 4,
              hintText: "Enter OTP",
              hintStyleColor: Colors.grey,
              keyBoardType: TextInputType.number,
              filledColor: ColorsRes.offDarkWhite,
              filled: true,
              onChanged: (value) {
                final isComplete = value.length == 4;
                authCubit.changeButtonState(isComplete);
                if (isComplete) {
                  context
                      .read<AuthCubit>()
                      .otp
                      .text = value ?? "";
                  context.read<AuthCubit>().changeOtpButtonState(true);
                  FocusScope.of(context).unfocus();
                }
              },
            ),
            Gap(36.h),
            Align(
              alignment: Alignment.centerRight,
              child: _buildResendOtpSection(),
            ),
            Gap(120.h),
            _buildVerifyButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneNumberRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '+91 ${SharePreference.getMobileNumber}',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Gap(8.w),
        GestureDetector(
          onTap: () {
            context.pop();
          },
            child: SvgPicture.asset(AppSVG.editNumber,height: 20,width: 20,)),
      ],
    );
  }

  Widget _buildResendOtpSection() {
    return GestureDetector(
      onTap: _counter == 0 ? _resendOtp : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            AppString.resendOtp,
            style: TextStyle(
              fontSize: 14,
              color: _counter == 0 ? ColorsRes.appSecondaryColor : Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
          Gap(4.w),
          if (_counter > 0)
            Text(
              '($_counter sec)',
              style: TextStyle(fontSize: 14, color: ColorsRes.appSecondaryColor),
            )
          else
             Icon(Icons.replay_sharp, size: 20, color: ColorsRes.appSecondaryColor),
        ],
      ),
    );
  }

  Widget _buildVerifyButton() {
    return BlocBuilder<AuthCubit, BaseState>(
      builder: (context, state) {
        final authCubit = context.watch<AuthCubit>();
        final isOtpButtonEnabled = authCubit.isOtpButtonEnabled;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomButtonWidget(
            width: double.infinity,
            onTap:isOtpButtonEnabled && !authCubit.isLoading
                ? () async {
              final deviceId = await DeviceId().getDeviceId();
              print('on verify otp device id is ---> $deviceId');
              authCubit.setLoading(true);
              context.read<AuthCubit>().changeOtpButtonState(false);
              _verifyOtpData(context, authCubit.otp.text, deviceId.toString(), 'fcm_token',authCubit);
            } : null,
            color: isOtpButtonEnabled
                ? ColorsRes.buttonColor
                : ColorsRes.buttonColor.withOpacity(
              0.30,
            ),
            child: authCubit.isLoading
                ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            )
                : Text(
              AppString.verify,
              style: TextStyle(
                color: Colors.black,
              ),
            ),
          ),
        );
      },
    );
  }

  String maskMobileNumber(String number) {
    if (number.length >= 10) {
      return number.replaceRange(number.length - 4, number.length, '****');
    } else {
      return number;
    }
  }
}
