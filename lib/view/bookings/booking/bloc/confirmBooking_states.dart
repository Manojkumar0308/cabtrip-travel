import 'package:customer/view/bookings/booking/models/confirm_booking.dart';

abstract class ConfirmBookingState {}

class ConfirmBookingInitialState extends ConfirmBookingState{}
class ConfirmBookingLoadingState extends ConfirmBookingState{}
class ConfirmBookingLoadedState extends ConfirmBookingState{
  final ConfirmBookingModel confirmBookingModel;

  ConfirmBookingLoadedState(this.confirmBookingModel);
}
class ConfirmBookingErrorState extends ConfirmBookingState{
  final String error;

  ConfirmBookingErrorState(this.error);
}