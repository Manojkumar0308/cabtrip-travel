import 'package:customer/logic/base_state.dart';
import 'package:customer/view/driver_list/cubit/driver_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/driver_list_model.dart';
import '../services/driver_service_repository.dart';

class DriverListCubit extends Cubit<BaseState>{
  DriverListCubit(): super(DriverListInitialState());


  String betId = "0";
  String fareId = "0";
  String bookingId = "N/A";
  Future<dynamic> getDriverList(String bookingId)async {


    emit(DriverListLoadingState());
    try{
     final response =  await DriverRepository.fetchDriver(bookingId);
     if(response.status == true ){
           if(response.data != null || response.data!.isNotEmpty){
             bookingId = response.data.toString();
             emit(DriverBookingIdUpdatedState(bookingId));
           }
         emit(DriverListLoadedState(response));

     }else{
       emit(DriverListLoadedState(response));
     }
    }catch(e){
      print('Error $e');
      emit(DriverListErrorState(e.toString()));
    }
  }
 void upDateBetFareId(String betId,String fareId ){
    betId = betId;
    fareId = fareId;
 }
  void updateBookingId(String newBookingId) {
    bookingId = newBookingId;
    emit(DriverBookingIdUpdatedState(newBookingId));
  }

}