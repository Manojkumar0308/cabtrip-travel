import 'package:customer/logic/base_state.dart';

import '../models/booking_model.dart';

sealed class BookingDetailState extends BaseState{}

class BookingDetailInitialState extends BookingDetailState{}

class BookingDetailLoadingState extends BookingDetailState{}

class BookingDetailLoadedState extends BookingDetailState{
  final BookingDetailModel? bookingDetailModel;

  BookingDetailLoadedState(this.bookingDetailModel);
}

class BookingDetailErrorState extends BookingDetailState{
  final String error;

  BookingDetailErrorState(this.error);
}
class BookingDetailCouponsToggleState extends BookingDetailState{
  final bool isCoupon;

  BookingDetailCouponsToggleState(this.isCoupon);
}

