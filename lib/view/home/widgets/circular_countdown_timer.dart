import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/view/home/widgets/submit_query_dialog/submit_query_dialog.dart';
import 'package:flutter/material.dart';
import 'package:customer/core/const/images/app_images.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/const/svg/AppSVG.dart';
import '../../../core/general_widgets/common_utils.dart';
import '../../../core/general_widgets/show_snackbar.dart';
import '../../../core/routes/routes_constant.dart';
import '../../../provider/view_model/create_booking_view_model.dart';
import '../../driver_list/cubit/driver_list_cubit.dart';
import '../../driver_list/services/driver_service_repository.dart';
import 'no_driver_found_popup.dart';

class CircularCountdownTimer extends StatefulWidget {
  final int totalSeconds;
  final VoidCallback? onTimerComplete;
  final Map<String, dynamic> data;
  final String bookingId;

  const CircularCountdownTimer({
    super.key,
    required this.totalSeconds,
    this.onTimerComplete,
    required this.data, required this.bookingId,
  });

  @override
  State<CircularCountdownTimer> createState() => _CircularCountdownTimerState();
}

class _CircularCountdownTimerState extends State<CircularCountdownTimer>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late Timer _timer;
  late int _remainingSeconds;
  bool _isApiCalled = false;
  bool _isApiSuccessful = false;

  CreateBookingViewModel? _provider;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.totalSeconds;

    _progressController = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.totalSeconds),
    )..forward();

    _startTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _provider ??= Provider.of<CreateBookingViewModel>(context, listen: false);
  }

  //Retry method

  void _retry() {
    // Reset timer and flags
    _timer.cancel();
    _progressController.reset();
    _remainingSeconds = 60; // Start again from 60 seconds
    _isApiCalled = false;

    // Restart progress animation
    _progressController.forward();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (_remainingSeconds <= 0) {
        _timer.cancel();
        _progressController.stop();

        if (widget.onTimerComplete != null) {
          widget.onTimerComplete!();
        }
      } else {
        setState(() => _remainingSeconds--);

        // ✅ Trigger Driver list API when 10 seconds remain (or 58 elapsed)
        if (_remainingSeconds == 11 && !_isApiCalled) {
          _isApiCalled = true;
          print('🚀 Triggering Driver list API at 58 second');

          final response = await DriverRepository.fetchDriver(
            // "45"
            widget.bookingId.toString(),
          );
          _timer.cancel();
          _progressController.stop();
          if (response.status == false &&
              response.message == 'No Record Found') {

            showDialog(
              context: context,
              builder: (context) => Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                backgroundColor: const Color(0xFFFFF8E4), // Light beige background
                child: Container(
                  width: MediaQuery.sizeOf(context).width * 0.90,
                  padding: const EdgeInsets.symmetric(
                    vertical: 24.0,
                    horizontal: 20.0,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: SvgPicture.asset(
                          AppSVG.notFound,
                          height: 180,
                          width: 180,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        "Unfortunately,",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 4.0,
                          horizontal: 20.0,
                        ),
                        child: Text(
                          "we couldn't find a driver for your ride. Please create booking again.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),

                      ),
                      SizedBox(height: 10,),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:() {
                            context.clearAndPush( routePath: RoutesConstant.BOTTOM_NAV, extra: {});
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFC107), // Yellow
                            foregroundColor: Colors.black87,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                          ),
                          child: const Text(
                            "Go Back",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            );
          } else {
            showTopSnackBar(
              context: context,
              message: '✅ Booking Created Successfully',
            );
            if (mounted) {
              context.pushReplacement(
                RoutesConstant.DRIVER_LIST,
                extra: {'bookingId': widget.bookingId},
              );
            }
          }
        }
      }
    });
  }


  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (_remainingSeconds <= 0) {
        _timer.cancel();
        _progressController.stop();

        if (widget.onTimerComplete != null) {
          widget.onTimerComplete!();
        }
      } else {
        setState(() => _remainingSeconds--);

        // ✅ When 50 seconds remaining, hit the API once
        if (_remainingSeconds == 11 && !_isApiCalled) {
          _isApiCalled = true;
          print('🚀 Triggering booking API at 49 second');
          final response = await DriverRepository.fetchDriver(

            widget.bookingId.toString(),
          );
          _timer.cancel();
          _progressController.stop();
          if (response.status == false && response.message == 'No Record Found') {
            showDialog(
              context: context,
              builder:
                  (context) => NoDriverFoundPopup(
                onRetry: () {
                  _retry();
                  Navigator.pop(context);
                },
                onSubmitQuery: () {
                  Navigator.pop(context);
                  showDialog(
                    context: context,
                    builder: (context) => const SubmitQueryDialog(),
                  );
                },
              ),
            );
          }else{
            _timer.cancel();
            _progressController.stop();
            // showSnackBars(context: context, message: '✅ Booking}');
            if (mounted) {
              context.pushReplacement(
                RoutesConstant.DRIVER_LIST,
                extra: {'bookingId':widget.bookingId},
              );
            }
          }
        }
      }
    });
  }



  @override
  void dispose() {
    _progressController.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const double containerSize = 300;
    const double carSize = 50;
    const double center = containerSize / 2;
    const double circleRadius = 120;

    return Container(
      width: containerSize,
      height: containerSize,
      padding: const EdgeInsets.all(10.0),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFF0B5E9D),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: AnimatedBuilder(
        animation: _progressController,
        builder: (context, child) {
          double progress = 1.0 - _progressController.value;
          double angle = 2 * pi * _progressController.value;

          return Stack(
            alignment: Alignment.center,
            children: [
              // Dashed Circle
              SizedBox.expand(
                child: CustomPaint(
                  painter: DashedCirclePainter(radius: circleRadius),
                ),
              ),

              // Rotating car
              Positioned(
                top: center + circleRadius * sin(angle) - carSize / 1.37,
                left: center + circleRadius * cos(angle) - carSize / 1.32,
                child: Transform.rotate(
                  angle: angle + pi / 2.50,
                  child: Image.asset(
                    AppImages.rotateCar,
                    height: carSize,
                    width: carSize,
                  ),
                ),
              ),

              // Inner circle with progress
              Container(
                width: 150,
                height: 150,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF0B5E9D),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 11,
                  backgroundColor: Colors.transparent,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.amber),
                ),
              ),

              // Countdown Text
              Text(
                _formatTime(_remainingSeconds),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes : $secs';
  }
}

class DashedCirclePainter extends CustomPainter {
  final double radius;

  DashedCirclePainter({required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    const dashWidth = 7.0;
    const dashSpace = 7.0;
    final paint =
        Paint()
          ..color = Colors.white
          ..strokeWidth = 2
          ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final circumference = 2 * pi * radius;
    final dashCount = (circumference / (dashWidth + dashSpace)).floor();

    for (int i = 0; i < dashCount; i++) {
      final startAngle = (2 * pi / dashCount) * i;
      final x1 = radius * cos(startAngle);
      final y1 = radius * sin(startAngle);
      final x2 = radius * cos(startAngle + (dashWidth / radius));
      final y2 = radius * sin(startAngle + (dashWidth / radius));

      canvas.drawLine(
        Offset(center.dx + x1, center.dy + y1),
        Offset(center.dx + x2, center.dy + y2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
