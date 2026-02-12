









import 'model/cancelBooking_model.dart';
import 'model/cancel_ride_model.dart';

abstract class CancelBookingState{}
class CancelBookingInitialState extends CancelBookingState{}

class CancelBookingLoadingState extends CancelBookingState{}

class CancelBookingLoadedState extends CancelBookingState{
  final CancelBooking cancelBooking;

  CancelBookingLoadedState(this.cancelBooking);
}

class CancelBookingErrorState extends CancelBookingState{
  final String error;

  CancelBookingErrorState(this.error);
}
class CancelBookingReasonState extends CancelBookingState{
  final String? reason;
  final CancelBooking cancelBooking;


  CancelBookingReasonState(this.reason, this.cancelBooking);
}