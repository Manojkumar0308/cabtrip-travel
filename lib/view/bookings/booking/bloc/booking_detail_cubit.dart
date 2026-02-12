import 'package:customer/view/bookings/booking/bloc/booking_detail_states.dart';
import 'package:customer/view/bookings/booking/models/confirm_booking.dart';
import 'package:customer/view/bookings/booking/services/booking_detail_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingDetailCubit extends Cubit<BookingDetailState>{
  BookingDetailCubit(): super(BookingDetailInitialState());
String BookingId  ='';
  String payableAmount = '0.00';
  bool isCoupon =false;
  String couponDiscount = '0.00';
  Future<dynamic> getBookingDetail(String customerId,String bookingId) async{
    emit(BookingDetailLoadingState());

    try{
      final response = await BookingDetailService.fetchBookingDetail(customerId, bookingId);
      if(response.status == true){

        if (response.paymentOptions != null && response.paymentOptions!.isNotEmpty) {
          payableAmount = response.paymentOptions!.last.amount?.split('.')[0] ?? '0.00';
        }
        isCoupon = false;
        couponDiscount = '0.00';
        emit(BookingDetailLoadedState(response));
      }else{
        emit(BookingDetailLoadedState(response));
      }

    }catch(e){
      emit(BookingDetailErrorState(e.toString()));
    }
  }
  void updateBookingId(String id){
    BookingId = 'N/A';
    BookingId = id;
  }

  void showHideCoupons(){
    isCoupon = !isCoupon;

   
    final currentState = state;
    if (currentState is BookingDetailLoadedState) {
      emit(BookingDetailLoadedState(currentState.bookingDetailModel));
    } else {
      emit(BookingDetailCouponsToggleState(isCoupon));
    }
  }
  void updatePayableAmount(String newAmount) {

    payableAmount = newAmount;
    final currentState = state;
    if (currentState is BookingDetailLoadedState) {
      emit(BookingDetailLoadedState(currentState.bookingDetailModel));

    }

  }
  void applyCouponDiscount(String couponAmount) {

    final discount = double.tryParse(couponAmount) ?? 0.0;
    final currentPayable = double.tryParse(payableAmount) ?? 0.0;


    final updatedAmount = (currentPayable - discount).clamp(0.0, double.infinity);


    payableAmount = updatedAmount.toStringAsFixed(2);
    couponDiscount = discount.toStringAsFixed(2);

    isCoupon = true;
    final currentState = state;
    if (currentState is BookingDetailLoadedState) {
      emit(BookingDetailLoadedState(currentState.bookingDetailModel));
    }
  }


}