import 'package:customer/logic/cancel_ride/cancel_ride_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/styles/colorsRes.dart';
import '../../../logic/cancel_ride/cancel_ride_cubit.dart';
import '../../../logic/cancel_ride/model/cancel_ride_model.dart';
import '../../../logic/cancel_ride/view/cancel_ride_screen.dart';
import '../../../utils/headings.dart';

Future<void> showCancelRideDialog(BuildContext context,String bookingId) async {

  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) => BlocProvider(
      create: (_) => CancelRideCubit()..fetchCancelReason(),
      child:CancelRideScreen(bookingId: bookingId,),


    ),
  );
}
