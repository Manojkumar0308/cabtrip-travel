import 'package:customer/logic/base_state.dart';

import '../models/driver_list_model.dart';

sealed class DriverListState extends BaseState{}

class DriverListInitialState extends DriverListState{}

class DriverListLoadingState extends DriverListState{


}

class DriverListLoadedState extends DriverListState{
 final DriverListModel driverListData;

  DriverListLoadedState(this.driverListData);
}

class DriverListErrorState extends DriverListState{
 final String message;

  DriverListErrorState(this.message);
}
class DriverBookingIdUpdatedState extends DriverListState {
 final String bookingId;
 DriverBookingIdUpdatedState(this.bookingId);
}