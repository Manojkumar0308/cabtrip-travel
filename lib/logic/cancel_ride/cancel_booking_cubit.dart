import 'package:customer/logic/cancel_ride/cancel_booking_states.dart';
import 'package:customer/logic/cancel_ride/service/cancel_ride_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CancelBookingCubit extends Cubit<CancelBookingState>{
  CancelBookingCubit():super(CancelBookingInitialState());

  Future<dynamic> cancelBooking(String bookingId ,String reason)async{
    try{
      emit(CancelBookingLoadingState());
      final response = await CancelRideReasonApi.getCancelBooking(bookingId, reason);
      if(response.status == true){
        emit(CancelBookingLoadedState(response));
      }else{
        emit(CancelBookingLoadedState(response));
      }
    }catch(e){
      emit(CancelBookingErrorState(e.toString()));
    }
  }
}