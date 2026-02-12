









import 'model/cancel_ride_model.dart';

abstract class CancelRideState{}
class CancelRideInitialState extends CancelRideState{}

class CancelRideLoadingState extends CancelRideState{}

class CancelRideLoadedState extends CancelRideState{
  final CancelRideReasonModel cancelRideReasonModel;

  CancelRideLoadedState(this.cancelRideReasonModel);
}

class CancelRideErrorState extends CancelRideState{
  final String error;

  CancelRideErrorState(this.error);
}
class CancelRideReasonState extends CancelRideState{
  final String? reason;
  final CancelRideReasonModel cancelRideReasonModel;


  CancelRideReasonState(this.reason, this.cancelRideReasonModel);
}