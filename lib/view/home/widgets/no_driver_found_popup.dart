import 'package:customer/core/const/svg/AppSVG.dart';
import 'package:customer/view/home/widgets/submit_query_dialog/submit_query_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NoDriverFoundPopup extends StatelessWidget {
  final VoidCallback onRetry; // ✅ Optional retry callback
  final VoidCallback onSubmitQuery; // ✅ Optional query callback
  const NoDriverFoundPopup({super.key, required this.onRetry,required this.onSubmitQuery});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: const Color(0xFFFFF8E4), // Light beige background
      child: Container(
        width: MediaQuery.sizeOf(context).width * 0.90,
        padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Red circular icon with car and sad face
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: SvgPicture.asset(
                AppSVG.notFound,
                height: 180,
                width: 180,
              ),
            ),
            const SizedBox(height: 16),

            // Unfortunately text
            const Text(
              "Unfortunately,",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 12),

            // Description text
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 20.0),
              child: const Text(
                "we couldn't find a driver for your ride. Please try again or adjust your request.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // "Let's Try Again" Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFC107), // Yellow
                  foregroundColor: Colors.black87,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                ),
                child: const Text(
                  "Let's Try again",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Submit Your Query Text Button
            TextButton(
              onPressed: onSubmitQuery,
              //     () {
              //   Navigator.pop(context);
              //   showDialog(
              //     context: context,
              //     builder: (context) => const SubmitQueryDialog(),
              //   );
              //
              //   // Handle query submission
              // },
              child: const Text(
                "Submit Your Query",
                style: TextStyle(
                  fontSize: 14,
                  decoration: TextDecoration.underline,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
