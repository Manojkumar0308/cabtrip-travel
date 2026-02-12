import 'package:customer/core/const/string/app_string.dart';
import 'package:customer/core/const/svg/AppSVG.dart';
import 'package:customer/core/general_widgets/custom_text_form_field_widget.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/core/toast_helper.dart';
import 'package:customer/data/model/loginModel/login_model.dart';
import 'package:customer/data/repository/api_repository.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:customer/core/const/images/app_images.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/firebaseMassesing/firebase_services.dart';
import 'package:customer/core/general_widgets/custom_button_widget.dart';
import 'package:customer/core/general_widgets/dialog_widget.dart';
import 'package:customer/core/general_widgets/show_custom_dialog.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/logic/authentication/auth_cubit.dart';
import 'package:customer/logic/base_state.dart';

class SendOtpScreen extends StatefulWidget {
  const SendOtpScreen({super.key});

  @override
  State<SendOtpScreen> createState() => _SendOtpScreenState();
}

class _SendOtpScreenState extends State<SendOtpScreen> {
  final TokenManager tokenManager = TokenManager();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsRes.appBackgroundColor,
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [
          // Top Container
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            decoration: BoxDecoration(
              color: ColorsRes.appColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(34),
                bottomRight: Radius.circular(34),
              ),
            ),
            child: Column(
              children: [
                Gap(40.h),
                Align(
                  alignment: Alignment.center,
                  child: SvgPicture.asset(AppSVG.appLogoSVG),
                ),
                Gap(20.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: Image.asset(AppImages.car, height: 160),
                ),
              ],
            ),
          ),

          // Bottom Expanded Container
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 30),
              // overlaps top container
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              decoration: BoxDecoration(
                color: ColorsRes.loginBottomBackground,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(34),
                  topRight: Radius.circular(34),
                ),
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(26.h),
                      Text(
                        AppString.welcomeCabtrip,
                        style: context.bodyTxtStyle.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 22.0,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      Gap(16.h),
                      Text(
                        AppString.loginNotes,
                        style: context.bodyTxtStyle.copyWith(
                          color: Colors.black,
                          fontSize: 14.0,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Gap(16.h),
                      Text(
                        AppString.loginSignUp,
                        style: context.bodyTxtStyle.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 18.0,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      Gap(36.h),
                      SizedBox(
                        height: 55.h,
                        child: CustomTextFormFieldWidget(
                          onChanged: (value) {
                            final isComplete = value.length == 10;
                            context.read<AuthCubit>().changeButtonState(
                              isComplete,
                            );
                            if (isComplete) {
                              FocusScope.of(context).unfocus();
                            }
                          },
                          controller: context.read<AuthCubit>().phoneNumber,
                          maxLines: 1,
                          maxLength: 10,
                          prefix: SizedBox(
                            width: 35,
                            child: Align(
                              alignment: Alignment.center,
                              child: Row(
                                children: [
                                  Gap(10.w),
                                  Text(
                                    '+91',
                                    style: context.bodyTxtStyle.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.0,
                                    ),
                                  ),
                                  Container(
                                    height: 18,
                                    width: 1.5,
                                    margin: EdgeInsets.only(left: 5),
                                    color: Colors.grey,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          hintText: "Phone number",
                          hintStyleColor: Colors.grey,
                          keyBoardType: TextInputType.number,
                          filledColor: ColorsRes.offDarkWhite,
                          filled: true,
                        ),
                      ),

                      Gap(26.h),
                      BlocListener<AuthCubit, BaseState>(
                        listener: (context, state) {
                          if (state is ErrorState) {
                            showCustomDialog(
                              context,
                              cancellable: true,
                              child: CustomInfoWidget(
                                title: 'OOPS!',
                                contentText: state.message,
                                buttonVisibility: false,
                                iconVisibility: true,
                                icon: Icons.clear,
                                iconContainerColor: context.appColor.redColor,
                                withoutButtonFunction: () => context.pop(),
                              ),
                            );
                          }
                        },
                        child: BlocBuilder<AuthCubit, BaseState>(
                          builder: (context, state) {
                            final authCubit = context.watch<AuthCubit>();
                            bool isButtonEnabled = authCubit.isButtonEnabled;
                            return Padding(
                              padding: const EdgeInsets.all(0.0),
                              child: CustomButtonWidget(
                                width: double.infinity,
                                onTap:
                                    isButtonEnabled && !authCubit.isLoading
                                        ? () async {
                                          context
                                              .read<AuthCubit>()
                                              .changeButtonState(true);
                                          authCubit.setLoading(true);
                                          try {
                                            LoginModel? loginData =
                                                await ApiRepository().login(
                                                  authCubit.phoneNumber.text,
                                                );
                                            if (!mounted) return;
                                            if (loginData == null) {
                                              showErrorToast(
                                                context,
                                                loginData?.message ?? '',
                                              );
                                              authCubit.setLoading(false);
                                              return;
                                            }
                                              if (loginData.status == true) {
                                                showSuccessToast(
                                                  context,
                                                  loginData.message ??'',
                                                );
                                                SharePreference.setUserId =
                                                  loginData.data!.id.toString();
                                                SharePreference
                                                    .setMobileNumber = loginData
                                                        .data!
                                                        .mobile
                                                        .toString();
                                                context.clearAndPush(routePath: RoutesConstant.VERIFY_OTP, extra: {},
                                                );
                                                authCubit.setLoading(false);
                                              } else {
                                                showErrorToast(
                                                  context,
                                                  loginData.message!,
                                                );
                                                authCubit.setLoading(false);
                                              }

                                          } catch (ex) {
                                            showErrorToast(
                                              context,
                                              ex.toString(),
                                            );
                                            print(
                                              'Error login ${ex.toString()}',
                                            );
                                            authCubit.setLoading(false);
                                          }
                                    // context.push( RoutesConstant.COMPLETE_PROFILE);
                                        }
                                        : null,
                                color:
                                    isButtonEnabled
                                        ? ColorsRes.buttonColor
                                        : ColorsRes.buttonColor.withOpacity(
                                          0.30,
                                        ),
                                child:
                                    authCubit.isLoading
                                        ? const SizedBox(
                                          width: 24,
                                          height: 24,
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            // Adjust color if needed
                                            strokeWidth: 3,
                                          ),
                                        )
                                        : Text(
                                          AppString.getOtp,
                                          style: context.titleStyle.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                              ),
                            );
                          },
                        ),
                      ),
                      Gap(26.h),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Center(
                          child: RichText(
                            textAlign: TextAlign.start,
                            text: TextSpan(
                              style: context.bodyTxtStyle.copyWith(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                              text: AppString.tmcNotes,
                              children: [
                                TextSpan(
                                  text: AppString.tmc,
                                  style: context.bodyTxtStyle.copyWith(
                                    fontSize: 14,
                                    color: ColorsRes.gradient1,
                                  ),
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () {
                                          // Navigate to Terms & Conditions
                                        },
                                ),
                                TextSpan(
                                  text: " and ",
                                  style: context.bodyTxtStyle,
                                ),
                                TextSpan(
                                  text: AppString.privacy,
                                  style: context.bodyTxtStyle.copyWith(
                                    fontSize: 14,
                                    color: ColorsRes.gradient1,
                                  ),
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () {
                                          // Navigate to Privacy Policy
                                        },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
