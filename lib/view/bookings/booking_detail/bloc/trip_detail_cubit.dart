import 'package:flutter_bloc/flutter_bloc.dart';

import '../../booking/bloc/booking_detail_states.dart';
import '../services/booking_detail_service.dart';
import 'trip_detail_states.dart';

class TripDetailCubit extends Cubit<TripDetailState>{
  TripDetailCubit() : super(TripDetailInitialState());

   Future<dynamic> getBookingDetail(String customerId ,String bookingId)async{
    try{
      emit(TripDetailLoadingState());
      final response = await BookingDetailRepo.getBookingDetail(customerId, bookingId);
      if(response.status == true){
        emit(TripDetailLoadedState(response));
      }else{
        emit(TripDetailLoadedState(response));
      }
    }catch(e){
      emit(TripDetailErrorState(e.toString()));
    }
  }


}