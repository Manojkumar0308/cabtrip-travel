import 'package:customer/logic/base_state.dart';
import 'package:customer/payment_token/bloc/states/payment_token-states.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/api_payment_token.dart';

class PaymentTokenCubit extends Cubit<PaymentToken>{
  PaymentTokenCubit(): super(PaymentTokenInitialState());
 String? razorPayKeyId;
 String? razorPayOrderId;
 String? tableId;
  Future<dynamic> fetchPaymentToken(String customerId,String bookingId,String amount) async {
    emit(PaymentTokenLoadingState());
    try{
      final response = await ApiPaymentToken.getPaymentToken(customerId, bookingId, amount);
      if(response.status == true ){
        razorPayKeyId= response.keyId;
        razorPayOrderId = response.razorpayOrderId;
      tableId =  response.tableId;
        emit(PaymentTokenLoadedState(response));
        return response;
      }else{
        emit(PaymentTokenLoadedState(response));
        return response;
      }

    }catch(e){

      emit(PaymentTokenErrorState(e.toString()));
      return null;
    }

  }
}