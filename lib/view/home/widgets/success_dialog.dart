import 'package:customer/utils/headings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/routes_constant.dart';


class CommonSuccessDialog extends StatelessWidget {
  String? title;
  String? rowTxt1;
  String? rowTxt2;
  String? rowTxt3;
  String? text4;
  String? imageUrl;
  bool isBooking;
  CommonSuccessDialog({super.key,this.title,this.rowTxt1,this.rowTxt2,this.text4,this.imageUrl,this.rowTxt3,required this.isBooking});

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
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const Icon(Icons.close, color: Colors.black54),
              ),
            ),

            /// Success Image/Icon
            Image.asset(imageUrl.toString(),),
            // Image.asset('assets/images/booking_succesFully.png'),
            const SizedBox(height: 16),
            /// Title
            CustomText(text:
            title.toString(),
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2A9A4C),
            ),
            const SizedBox(height: 20),
            /// Topup detail
            _buildRow("Transaction Id:", rowTxt1.toString()),
            _buildRow("Date & Time:", rowTxt2.toString()),
            _buildRow("Amount:",
                rowTxt3.toString()),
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


                  Navigator.of(context).pop();

                },
                child:  CustomText(text:
               !isBooking ? 'Exit': text4.toString(),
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
          CustomText(text:
          title,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
          Spacer(),
          CustomText(text:
          value,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ],
      ),
    );
  }
}
