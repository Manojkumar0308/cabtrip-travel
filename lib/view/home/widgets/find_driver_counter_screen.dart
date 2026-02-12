import 'dart:convert';

import 'package:customer/core/const/images/app_images.dart';
import 'package:customer/core/const/string/app_string.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/general_widgets/custom_button_widget.dart';
import 'package:customer/core/general_widgets/custom_leading_appbar.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/logic/base_state.dart';
import 'package:customer/logic/driverCounter/driver_count_cubit.dart';
import 'package:customer/view/home/widgets/circular_countdown_timer.dart';
import 'package:customer/view/home/widgets/no_driver_found_popup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/share_preference.dart';
import '../../../logic/authentication/auth_cubit.dart';

class FindDriverCounterScreen extends StatefulWidget {
  final Map<String,dynamic> data;
  final String bookingId;
  final String toPlace;
  final String dropPlace;
  const FindDriverCounterScreen({super.key, required this.data, required this.bookingId, required this.toPlace, required this.dropPlace});

  @override
  State<FindDriverCounterScreen> createState() => _FindDriverCounterScreenState();
}

class _FindDriverCounterScreenState extends State<FindDriverCounterScreen> {
  @override

  void initState() {

print('getting map data from outscreen ${jsonEncode(widget.data)}');

  super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<DriverContCubit, BaseState>(
        builder: (context, state) {
          final bloc = context.read<DriverContCubit>();
          final authCubit = context.read<AuthCubit>();
          print('triptype ${bloc.tripType}');
          return Stack(
            children: [
              // Background Image with Blur Overlay
              SizedBox.expand(
                child: Stack(
                  children: [
                    Image.asset(
                      AppImages.driverBg,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      color:Color(0x967FC1EA)
                    ),
                  ],
                ),
              ),
              // Top AppBar
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: CustomLeadingAppbar(
                    screenName: '',
                    showActions: false,
                    backgroundColor: Colors.transparent,
                  ),
                ),
              ),
              // Main Content Positioned Below AppBar
              Positioned.fill(
                top: 80.h, // Adjust spacing below AppBar
                child: Center(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Driver Container
                        Container(
                          height: 240.h,
                          width: MediaQuery.of(context).size.width * 0.89,
                          decoration: BoxDecoration(
                            color: ColorsRes.driverBg,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: const Offset(2, 2),
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              // Map + Zigzag Route + Pins
                              Container(
                                height: 150.h,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(16),
                                    topRight: Radius.circular(16),
                                    bottomRight: Radius.circular(80),
                                    bottomLeft: Radius.circular(80),
                                  ),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: ClipRRect(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(16),
                                          topRight: Radius.circular(16),
                                          bottomLeft: Radius.circular(60),
                                          bottomRight: Radius.circular(60),
                                        ),
                                        child: Image.asset(
                                          AppImages.map,
                                          fit: BoxFit.fill,
                                          filterQuality: FilterQuality.low,
                                        ),
                                      ),
                                    ),

                                    Positioned(
                                      top: 10,
                                      left: 60,
                                      child: Image.asset(
                                        AppImages.phone,
                                        height: 80,
                                        width: 40,
                                        fit: BoxFit.fill,
                                      ),
                                    ),

                                    Positioned(
                                      top: 50,
                                      left: 80,
                                      child: CustomPaint(
                                        size: const Size(90, 70),
                                        painter: ZigzagRoutePainter(),
                                      ),
                                    ),

                                    Positioned(
                                      top: 23,
                                      left: 65,
                                      child: Row(
                                        children: [
                                          const Icon(Icons.location_pin, color: Colors.red, size: 30),
                                          Gap(10.w),
                                          ConstrainedBox(
                                            constraints: BoxConstraints(
                                              maxWidth: MediaQuery.of(context).size.width*0.5,
                                            ),
                                            child: Container(

                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(color: Colors.red),
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child:  Text(
                                                widget.toPlace,
                                            // bloc.pickupCity,

                                                // 'Lucknow,\nUttar Pradesh',
                                                textAlign: TextAlign.center,overflow: TextOverflow.ellipsis,
                                                style: TextStyle(fontSize: 9, color: Colors.red, fontWeight: FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Positioned(
                                      top: 95,
                                      left: 155,
                                      child: Row(
                                        children: [
                                          const Icon(Icons.location_pin, color: Colors.red, size: 30),
                                          ConstrainedBox(
                                            constraints: BoxConstraints(
                                              maxWidth: MediaQuery.of(context).size.width*0.35,
                                            ),
                                            child: Container(

                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(color: Colors.red),
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child:  Text(
                                             widget.dropPlace,
                                                // 'Noida,\nUttar Pradesh',
                                                textAlign: TextAlign.center,overflow: TextOverflow.ellipsis,
                                                style: TextStyle(fontSize: 9, color: Colors.red, fontWeight: FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),),

                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(15),
                                  child: const Text(
                                    'We are finding Best cabs with best rates from your city',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Gap(20.h),

                        // Countdown Timer Widget
                         CircularCountdownTimer(
                          totalSeconds: 60,
                          onTimerComplete: () {


                            print("Timer ended! 🚗");
                          }, data: widget.data, bookingId: widget.bookingId,
                        ),
                        Gap(20.h),
                        SafeArea(child: _buildVerifyIndividualButton(context)),

                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
  Widget _buildVerifyIndividualButton(BuildContext context) {
    return BlocBuilder<DriverContCubit, BaseState>(
      builder: (context, state) {

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 2.0),
          child: CustomButtonWidget(
            width: double.infinity,
            onTap: () async {
              context.pop();
            },
            color: ColorsRes.buttonColor,
            child: Text(
              AppString.cancelSearch,
              style: context.titleStyle.copyWith(color: Colors.black),
            ),
          ),
        );
      },
    );
  }

}

// Zigzag Route Painter
class ZigzagRoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.red
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width * 0.25, size.height * 0.25)
      ..lineTo(size.width * 0.40, size.height * 0.45)
      ..lineTo(size.width * 0.60, size.height * 0.35)
      ..lineTo(size.width * 0.80, size.height * 0.55)
      ..lineTo(size.width, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
