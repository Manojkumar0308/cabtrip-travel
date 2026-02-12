
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/utils/box_shadow.dart';
import 'package:customer/utils/headings.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CouponCardOffer extends StatelessWidget {
  final String label;
  final String description1;
  final String description2;
  final String code;
  final String discount;
  final Color? labelColor;
  final VoidCallback onApply;

  const CouponCardOffer({
    super.key,
    required this.label,
    required this.description1,
    required this.description2,
    required this.code,
    required this.discount,
    this.labelColor,required this.onApply,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width * 0.92;

    return Material(
      color: Colors.transparent,
      child: ClipPath(
        clipper: TicketClipper(cutRadius: 16, cornerRadius: 12),
        child: Container(
          width: width,
          height: 150.h,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                spreadRadius: 1,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                flex: 1, // left section
                child: Container(
                  color: const Color(0xFFFFEFD5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                        decoration: BoxDecoration(
                          color: labelColor ?? const Color(0xFFFF0000),
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(10)),
                        ),
                        child: Center(
                          child: CustomText(
                            text: label,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Gap(15.h),
                      Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(text: "• $description1", color: Colors.black87, fontSize: 10),
                            Gap(10.h),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(text: "• ", color: Colors.black87, fontSize: 10),
                                Expanded(
                                  child: CustomText(
                                    text: description2,
                                    color: Colors.black87,
                                    fontSize: 10,
                                    // overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Divider
              SizedBox(
                width: 1,
                child: CustomPaint(painter: DottedLinePainter()),
              ),

              // Right side
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(text: discount, fontWeight: FontWeight.w500, fontSize: 15),
                      Gap(10.h),
                      DottedBorder(
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF7E6),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: CustomText(
                            text: code,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Row(
          //   children: [
          //     Container(
          //       width: width/2,
          //       color: const Color(0xFFFFEFD5), // light cream
          //       //   padding: const EdgeInsets.all(12),
          //       child: Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           Container(
          //             width: width,
          //             padding:
          //             const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          //             decoration: BoxDecoration(
          //                 color:labelColor?? const Color(0xFFFF0000),
          //                 borderRadius: BorderRadius.only(topLeft: Radius.circular(10))
          //             ),
          //             child: Center(
          //               child: CustomText(text:
          //               label,
          //                 color: Colors.white,
          //                 fontWeight: FontWeight.w700,
          //                 fontSize: 12,
          //               ),
          //             ),
          //           ),
          //           Gap(15.h),
          //           Center(
          //             child: Padding(
          //               padding: const EdgeInsets.only(left: 20),
          //               child: Column(mainAxisAlignment: MainAxisAlignment.center,
          //                 crossAxisAlignment: CrossAxisAlignment.center,
          //                 children: [
          //                   CustomText(text:"• $description1",
          //                       color: Colors.black87, fontSize: 10),
          //                   Gap(10.h),
          //                   Row(
          //                     children: [
          //                       CustomText(text:"• ",
          //                           fontWeight: FontWeight.w400,textAlign: TextAlign.start,
          //                           color: Colors.black87, fontSize: 10),
          //                       Expanded(
          //                         child: Container(
          //                           child: CustomText(text:description2,
          //                               fontWeight: FontWeight.w400,textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,
          //                               color: Colors.black87, fontSize: 10),
          //                         ),
          //                       ),
          //                     ],
          //                   ),
          //                 ],),
          //             ),
          //           )
          //         ],
          //       ),
          //     ),
          //
          //     // Dotted Divider
          //     SizedBox(
          //       width: 1,
          //       child: Center(
          //         child: SizedBox(
          //           height: double.infinity,
          //           child: CustomPaint(
          //             painter: DottedLinePainter(),
          //           ),
          //         ),
          //       ),
          //     ),
          //
          //     // 📄 Right Section
          //     Expanded(
          //       child: Padding(
          //         padding: const EdgeInsets.all(12),
          //         child: Column(mainAxisAlignment: MainAxisAlignment.center,
          //           crossAxisAlignment: CrossAxisAlignment.center,
          //           children: [
          //             CustomText( text: discount,
          //                 fontWeight: FontWeight.w500, fontSize: 15),
          //             Gap(10.h),
          //             DottedBorder(
          //               borderType: BorderType.RRect,
          //               radius: const Radius.circular(10),
          //               child: Container(
          //                 padding: const EdgeInsets.symmetric(
          //                     horizontal: 14, vertical: 8),
          //                 decoration: BoxDecoration(
          //                   color: const Color(0xFFFFF7E6),
          //                   borderRadius: BorderRadius.circular(10),
          //                 ),
          //                 child: CustomText(text:
          //                 code,
          //                     fontWeight: FontWeight.bold,
          //                     letterSpacing: 1.2,
          //                     fontSize: 14
          //                 ),
          //               ),
          //             ),
          //
          //           ],
          //         ),
          //       ),
          //     ),
          //   ],
          // ),
        ),
      ),
    );
  }
}

/// Paints vertical dotted perforation line
class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const dotHeight = 5.0;
    const gap = 5.0;
    final paint = Paint()
      ..color = Colors.grey.shade400
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    double y = 0;
    final centerX = size.width / 2;
    while (y < size.height) {
      canvas.drawLine(
          Offset(centerX, y), Offset(centerX, y + dotHeight), paint);
      y += dotHeight + gap;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

/// Ticket clipper with round corners & circular cuts
class TicketClipper extends CustomClipper<Path> {
  final double cutRadius;
  final double cornerRadius;

  TicketClipper({this.cutRadius = 14.0, this.cornerRadius = 12.0});

  @override
  Path getClip(Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(cornerRadius));
    final Path rectPath = Path()..addRRect(rrect);

    final Path holes = Path()
      ..addOval(Rect.fromCircle(
          center: Offset(0, size.height / 2), radius: cutRadius))
      ..addOval(Rect.fromCircle(
          center: Offset(size.width, size.height / 2), radius: cutRadius));

    return Path.combine(PathOperation.difference, rectPath, holes);
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
