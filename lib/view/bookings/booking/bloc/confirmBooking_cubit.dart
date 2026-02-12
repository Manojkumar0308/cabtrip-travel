import 'package:customer/view/bookings/booking/bloc/confirmBooking_states.dart';
import 'package:customer/view/bookings/booking/services/booking_detail_service.dart';
import 'package:customer/view/wallet/cubit/wallet_bal_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart';

import '../../../wallet/cubit/wallet_bal_cubit.dart';
import '../../booking_success_dilogue.dart';


class ConfirmBookingCubit extends Cubit<ConfirmBookingState>{
  ConfirmBookingCubit():super(ConfirmBookingInitialState());
bool isLoading = false;

  Future<dynamic> getConfirmBooking(String customerId,String payViaWallet,String bookingId,String betId ,String couponId,String baseFare,String gstAmt,String totalFare,String paymentOption,String paymentOptionId,String totalAmt,BuildContext context)async{
    try{
      isLoading = true;
      emit(ConfirmBookingLoadingState());
      final response = await BookingDetailService.confirmBooking(customerId,payViaWallet,bookingId, betId,couponId, baseFare, gstAmt, totalFare,paymentOption,paymentOptionId,totalAmt);
      if(response.status == true){

        isLoading = false;
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (_) => BookingSuccessDialog(
            bookingId: response.data?.bookingId ?? 'N/A',
            partnerName: response.data?.vendorName ?? 'N/A',
            bookingDateAndTime: response.data?.date ?? 'N/A',
          ),
        );
        emit(ConfirmBookingLoadedState(response));
      }else{
        isLoading = false;
        emit(ConfirmBookingLoadedState(response));
      }
return response;
    }catch(e){
      isLoading = false;
      emit(ConfirmBookingErrorState(e.toString()));
    }
  }
}