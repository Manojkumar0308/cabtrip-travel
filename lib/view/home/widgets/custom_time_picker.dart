import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:customer/core/styles/colorsRes.dart';

class CustomTimePicker extends StatefulWidget {
  final List<String> timeSlots;
  final Function(String) onTimeSelected;

  const CustomTimePicker({
    Key? key,
    required this.timeSlots,
    required this.onTimeSelected,
  }) : super(key: key);

  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: Offset(0, -5),
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with title and close icon
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  const Spacer(),
                  const Text(
                    'Choose Time 🕖',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.close, size: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Cupertino Picker
            SizedBox(
              height: 90,
              child: CupertinoPicker.builder(
                scrollController: FixedExtentScrollController(
                  initialItem: selectedIndex,
                ),
                itemExtent: 45,
                magnification: 1.1,
                useMagnifier: true,
                backgroundColor: Colors.transparent,
                selectionOverlay: Container(),
                onSelectedItemChanged: (int index) {
                  setState(() => selectedIndex = index);
                },
                childCount: widget.timeSlots.length,
                itemBuilder: (context, index) {
                  final isSelected = index == selectedIndex;
                  return Padding(

                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: ClipRRect(
                        borderRadius:
                        BorderRadius.circular(20.0),
                      child: AnimatedContainer(

                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ColorsRes.appColor.withOpacity(0.9)
                              : Colors.transparent,
                          borderRadius: isSelected
                              ? BorderRadius.circular(20.0)
                              :  BorderRadius.circular(20.0),
                        ),
                        alignment: Alignment.center,
                        // margin: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          widget.timeSlots[index],
                          style: TextStyle(
                            fontSize: isSelected ? 20 : 18,
                            fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                            color: isSelected ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsRes.buttonColor,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    widget.onTimeSelected(widget.timeSlots[selectedIndex]);
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Done',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
