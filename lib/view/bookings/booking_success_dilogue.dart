import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/utils/headings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/routes/routes_constant.dart';

class BookingSuccessDialog extends StatelessWidget {
  String? bookingId;
  String? partnerName;
  String? bookingDateAndTime;
   BookingSuccessDialog({super.key,this.bookingId,this.partnerName,this.bookingDateAndTime});

  @override
  Widget build(BuildContext context) {
    return Dialog(

      backgroundColor: Color(0xffFFF8E4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      insetPadding: const EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Close Button
            // Align(
            //   alignment: Alignment.topRight,
            //   child: GestureDetector(
            //     onTap: () => Navigator.of(context).pop(),
            //     child: const Icon(Icons.close, color: Colors.black54),
            //   ),
            // ),

            /// Success Image/Icon
            Image.asset('assets/images/booking_succesFully.png'),
            const SizedBox(height: 16),
            /// Title
             CustomText(text:
              "Booking Successful!",
               fontSize: 18,
               fontWeight: FontWeight.w700,
               color: Color(0xFF2A9A4C),
            ),
            const SizedBox(height: 20),
            /// Booking details
            _buildRow("Booking ID:", "#$bookingId"),
            _buildRow("Partner Name:", '$partnerName'),
            _buildRow("Booking Date & Time:",
                "$bookingDateAndTime"),
            const SizedBox(height: 24),

            /// Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  context.pushReplacement(
                   RoutesConstant.MY_TRIPS,
                  //     extra:{
                  //      'bookingId':bookingId
                  // }
                  );
                  // Navigator.of(context).pop();
                  // navigate to booking screen
                },
                child:  CustomText(text:
                  "Go to Booking",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper widget for rows
  static Widget _buildRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: CustomText(text:
              title,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
          ),
          Expanded(
            flex: 3,
            child: CustomText(text:
              ' ${value}',
              fontWeight: FontWeight.w500,
              fontSize: 12,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
