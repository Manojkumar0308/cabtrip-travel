import 'package:customer/core/styles/colorsRes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../utils/headings.dart';

class PassengerCountDialog extends StatefulWidget {
  final int initialCount;
  final void Function(int) onDone;

  const PassengerCountDialog({
    Key? key,
    this.initialCount = 1,
    required this.onDone,
  }) : super(key: key);

  @override
  State<PassengerCountDialog> createState() => _PassengerCountDialogState();
}

class _PassengerCountDialogState extends State<PassengerCountDialog> {
  late int count;

  @override
  void initState() {
    super.initState();
    count = widget.initialCount;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },

                  child: Icon(Icons.close, color: Colors.red),
                ),
              ],
            ),
            // Title and close button
            Gap(20),
            const Text(
              'Select Passengers 🧍',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            Gap(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'No. of passengers: ',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),

                Spacer(),
                _circleButton(
                  icon: Icons.remove,
                  onTap: () {
                    if (count > 1) {
                      setState(() => count--);
                    }
                  },
                ),
                Gap(10),
                CustomText(
                  text: '$count',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),


                Gap(10),
                _circleButton(
                  icon: Icons.add,
                  onTap: () => setState(() => count++),
                ),
                Gap(10),

              ],
            ),
            Gap(25.h),

            Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: InkWell(
                onTap: () {
                  widget.onDone(count);
                  Navigator.pop(context);
                },
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: ColorsRes.buttonColor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15.0,
                      vertical: 10.0,
                    ),
                    child: Center(
                      child: Text(
                        'Done',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        decoration: BoxDecoration(
          color: Colors.lightBlue,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}
