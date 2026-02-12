


import 'package:bloc/bloc.dart';
import 'package:customer/core/share_preference.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/styles/colorsRes.dart';

class DateTimeState {
  final String pickupText;
  final String dropText;
  final DateTime? pickupDateTime;
  final DateTime? dropDate;

  DateTimeState({
    this.pickupText = '',
    this.dropText = '',
    this.pickupDateTime,
    this.dropDate,
  });

  DateTimeState copyWith({
    String? pickupText,
    String? dropText,
    DateTime? pickupDateTime,
    DateTime? dropDate,
  }) {
    return DateTimeState(
      pickupText: pickupText ?? this.pickupText,
      dropText: dropText ?? this.dropText,
      pickupDateTime: pickupDateTime ?? this.pickupDateTime,
      dropDate: dropDate ?? this.dropDate,
    );
  }
}

class DateTimeCubit extends Cubit<DateTimeState> {
  DateTimeCubit() : super(DateTimeState());


  Future<void> pickPickupDateTime(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: Colors.orange,
            colorScheme: ColorScheme.light(
              primary: Colors.orange,       // Header & buttons
              onPrimary: Colors.white,      // Text on header
              onSurface: Colors.black,      // Text color
              secondary: Colors.blue,       // Selected date highlight
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (pickedDate == null) return;

    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: ColorsRes.buttonColor ,
            colorScheme: ColorScheme.light(
              primary: ColorsRes.buttonColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
                secondary: ColorsRes.appColor.withOpacity(0.9)
            ),
            buttonTheme: const ButtonThemeData(
              textTheme: ButtonTextTheme.primary,
            ),
            textTheme: TextTheme(
              bodyLarge: TextStyle(color: Colors.grey), // <-- Unselected day numbers
              bodyMedium: TextStyle(color: Colors.grey),
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (pickedTime == null) return;

    final DateTime pickupDateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );


    final String pickupText = DateFormat('dd-MM-yyyy, hh:mm a').format(pickupDateTime);

    emit(state.copyWith(
      pickupDateTime: pickupDateTime,
      pickupText: pickupText,
    ));



    await Future.delayed(const Duration(milliseconds: 800));
    if ( SharePreference.tripType=='round trip'){
      await pickDropDate(context);
    }

  }


  Future<void> pickDropDate(BuildContext context) async {
    final DateTime initialDate = state.pickupDateTime ?? DateTime.now();


    final DateTime firstDate = state.pickupDateTime ?? DateTime.now();

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: ColorsRes.buttonColor,
            colorScheme: ColorScheme.light(
              primary: Colors.orange,
              onPrimary: Colors.white,
              onSurface: Colors.black,
              secondary: ColorsRes.appColor.withOpacity(0.9) // Selected date circle color
            ),
            textTheme: TextTheme(
              bodyLarge: TextStyle(color: Colors.grey), // <-- Unselected day numbers
              bodyMedium: TextStyle(color: Colors.grey),
            ),
            dialogBackgroundColor: Colors.white,

          ),
          child: child!,
        );
      },
    );

    if (pickedDate == null) return;

    final String dropText = DateFormat('dd-MM-yyyy').format(pickedDate);

    emit(state.copyWith(
      dropDate: pickedDate,
      dropText: dropText,
    ));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Drop date selected successfully!"),
        duration: Duration(seconds: 2),
      ),
    );
  }
  void resetDateTime() {
    emit(DateTimeState(
      pickupText: '',
      dropText: '',
      pickupDateTime: null,
      dropDate: null,
    ));
    debugPrint("🧹 DateTimeCubit: all values reset.");
  }
}