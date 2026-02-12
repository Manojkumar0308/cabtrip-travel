
import 'package:customer/view/wallet/cubit/verify_payment_states.dart';
import 'package:customer/view/wallet/services/api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VerifyPaymentCubit extends Cubit<VerifyPaymentState>{
  VerifyPaymentCubit(): super(VerifyPaymentInitialState());

Map<String,dynamic> paymentResponse = {};
  Future<dynamic> getVerifyPayment(Map<String,dynamic> map)async{
    emit(VerifyPaymentLoadingState());
    try{
      final response = await AmountRepository.verifyPayment(map);
      print('response of getVerify payment $response');
      if(response.status == true){

        emit(VerifyPaymentLoadedState(response));
      }else{

        emit(VerifyPaymentLoadedState(response));
      }

    }catch(e){
      emit(VerifyPaymentErrorState('Error message: $e'));
    }
  }

 Map<String,dynamic> paymentPayload(String paymentId,String orderId,String tableId,String bookingId,String customerId){
    var data = {
      "payment_id": paymentId,
      "order_id": orderId,

      "table_id": tableId,
      "booking_id": bookingId,
      "customer_id":customerId,

    };
    return data;
  }

}