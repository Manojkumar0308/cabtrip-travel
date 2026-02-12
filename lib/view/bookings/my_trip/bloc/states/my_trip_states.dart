import 'package:customer/logic/base_state.dart';

import '../../model/my_trip_model.dart';

sealed class MyTripState extends BaseState{
}

class MyTripInitialState extends MyTripState{}

class MyTripLoadingState extends MyTripState{
  final TripModel? tripModel;
  MyTripLoadingState(this.tripModel);
}

class MyTripLoadedState extends MyTripState{
  final TripModel? tripModel;
  MyTripLoadedState(this.tripModel);
}

class MyTripErrorState extends MyTripState{
 final String message;
  MyTripErrorState(this.message);
}