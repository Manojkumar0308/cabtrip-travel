import 'package:customer/view/bookings/booking_detail/model/trip_detail_model.dart';

import '../../booking/models/booking_model.dart';


/// Base state class for Booking Detail flow
abstract class TripDetailState {}


class TripDetailInitialState extends TripDetailState {}


class TripDetailLoadingState extends TripDetailState {}


class TripDetailLoadedState extends TripDetailState {

final TripDetailModel tripDetailModel;
 TripDetailLoadedState(this.tripDetailModel);
}


class TripDetailErrorState extends TripDetailState {
  final String errorMessage;

 TripDetailErrorState(this.errorMessage);
}






