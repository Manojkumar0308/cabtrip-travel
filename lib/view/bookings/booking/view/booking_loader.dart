import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingDetailLoader extends StatelessWidget {
  const BookingDetailLoader({super.key});

  Widget shimmerBox({double height = 16, double width = double.infinity, double radius = 8}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }

  Widget shimmerCircle({double size = 50}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: size,
        width: size,
        decoration: const BoxDecoration(
          color: Colors.grey,
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 10.h),
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ----- Pickup/Drop Section -----
          sectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  shimmerCircle(size: 12),
                  SizedBox(width: 8.w),
                  shimmerBox(width: size.width * 0.5, height: 12),
                ]),
                SizedBox(height: 10.h),
                Row(children: [
                  shimmerCircle(size: 12),
                  SizedBox(width: 8.w),
                  shimmerBox(width: size.width * 0.45, height: 12),
                ]),
                SizedBox(height: 16.h),
                shimmerBox(width: size.width * 0.3, height: 10),
                SizedBox(height: 6.h),
                shimmerBox(width: size.width * 0.5, height: 10),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          // ----- Driver Details -----
          shimmerBox(width: size.width * 0.4, height: 18), // title shimmer
          sectionCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  shimmerCircle(size: 56),
                  SizedBox(width: 10.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      shimmerBox(width: size.width * 0.3, height: 10),
                      SizedBox(height: 6.h),
                      shimmerBox(width: size.width * 0.25, height: 10),
                      SizedBox(height: 6.h),
                      shimmerBox(width: size.width * 0.15, height: 10),
                    ],
                  ),
                ]),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    shimmerBox(width: size.width * 0.2, height: 10),
                    SizedBox(height: 5.h),
                    shimmerBox(width: size.width * 0.1, height: 10),
                  ],
                )
              ],
            ),
          ),

          SizedBox(height: 20.h),

          // ----- Coupons -----
          shimmerBox(width: size.width * 0.4, height: 18), // title shimmer
          SizedBox(height: 10.h),
          sectionCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                shimmerBox(width: size.width * 0.4, height: 12),
                shimmerBox(width: 40, height: 12),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          // ----- Payment section -----
          shimmerBox(width: size.width * 0.5, height: 18),
          sectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                shimmerBox(width: size.width * 0.6, height: 12),
                SizedBox(height: 10.h),
                shimmerBox(width: size.width * 0.3, height: 12),
                SizedBox(height: 15.h),
                shimmerBox(width: size.width * 0.8, height: 14),
                SizedBox(height: 10.h),
                shimmerBox(width: size.width * 0.8, height: 14),
                SizedBox(height: 10.h),
                shimmerBox(width: size.width * 0.8, height: 14),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          // ----- Total Payable -----
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              shimmerBox(width: size.width * 0.4, height: 16),
              shimmerBox(width: size.width * 0.2, height: 16),
            ],
          ),

          SizedBox(height: 20.h),

          // ----- Pay Button -----
          shimmerBox(width: double.infinity, height: 45, radius: 10),
        ],
      ),
    );
  }
}
