import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/logic/authentication/auth_cubit.dart';
import 'package:customer/view/home/widgets/custom_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CustomCalendarPopup extends StatefulWidget {
  final String isFrom;
  final AuthCubit bloc;
  const CustomCalendarPopup({required this.bloc,required this.isFrom,super.key});

  @override
  CustomCalendarPopupState createState() => CustomCalendarPopupState();
}

class CustomCalendarPopupState extends State<CustomCalendarPopup> {
  DateTime _focusedDay = DateTime.now();
  DateTime? selectedDay = DateTime.now(); // Current date selected by default

  List<String> generate12HourTimeSlots() {
    List<String> slots = [];
    for (int hour = 0; hour < 24; hour++) {
      for (int minute = 0; minute < 60; minute += 30) {
        final time = TimeOfDay(hour: hour, minute: minute);
        final hour12 = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
        final period = time.period == DayPeriod.am ? "AM" : "PM";
        final formatted = '${hour12.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')} $period';
        slots.add(formatted);
      }
    }
    return slots;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 24),
                 Text(
                 widget.isFrom == 'Drop'? 'Drop Date' :'Pickup Date',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Calendar
            TableCalendar(
              firstDay: DateTime.utc(2020),
              lastDay: DateTime.utc(2030),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(selectedDay, day),
              enabledDayPredicate: (day) {
                // Disable past dates
                return !day.isBefore(DateTime.now().subtract(Duration(days: 1)));
              },
              onDaySelected: (mSelectedDay, focusedDay) {
                setState(() {
                  selectedDay = mSelectedDay;
                  _focusedDay = focusedDay;
                  widget.bloc.isPickUpTimeSelect = false;
                });
              },
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                leftChevronIcon: const Icon(Icons.chevron_left, size: 24),
                rightChevronIcon: const Icon(Icons.chevron_right, size: 24),
                titleTextStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
              calendarStyle: CalendarStyle(
                selectedDecoration: BoxDecoration(
                  color: ColorsRes.appColorBlue,
                  shape: BoxShape.circle,
                ),
                todayDecoration: BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: const TextStyle(color: Colors.white),
                weekendTextStyle: TextStyle(color: Colors.grey.shade600),
              ),
              daysOfWeekStyle: const DaysOfWeekStyle(
                weekdayStyle: TextStyle(color: Colors.grey),
                weekendStyle: TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 20),

            // Done Button
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  if(widget.isFrom == 'Drop'){
                    final formattedDate =
                        "${selectedDay!.day.toString().padLeft(2, '0')}/"
                        "${selectedDay!.month.toString().padLeft(2, '0')}/"
                        "${selectedDay!.year.toString()}";
                    widget.bloc.updateDropDate(formattedDate);
                    Navigator.pop(context);
                  }
                  else{
                    Navigator.pop(context);
                    showModalBottomSheet(
                      useSafeArea: true,
                      barrierColor: Colors.black.withOpacity(0.4),
                      context: context,   builder: (context) => CustomTimePicker(
                            timeSlots: generate12HourTimeSlots(),
                            onTimeSelected: (String selectedTime) {
                              final formattedDate =
                                  "${selectedDay!.day.toString().padLeft(2, '0')}/"
                                  "${selectedDay!.month.toString().padLeft(2, '0')}/"
                                  "${selectedDay!.year.toString()}";

                              final dateTimeString = "$formattedDate $selectedTime";
                              widget.bloc.pickTime = selectedTime;
                             widget.bloc.dateTimeString = dateTimeString;
                              widget.bloc.updateDateTime(dateTimeString);
                              print('Selected DateTime: $dateTimeString');




                            },
                          ),
                        );

                  }

                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFC107),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
