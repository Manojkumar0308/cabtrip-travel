
import 'package:flutter_bloc/flutter_bloc.dart';




import 'cancel_ride_states.dart';
import 'model/cancel_ride_model.dart';
import 'service/cancel_ride_service.dart';

class CancelRideCubit extends Cubit<CancelRideState> {
  CancelRideCubit() : super(CancelRideInitialState());
  CancelRideReasonModel? _cancelRideReasonModel;
  Future<dynamic> fetchCancelReason()async{
    try{
      emit(CancelRideLoadingState());
      final response = await CancelRideReasonApi.getCancelList();
      if(response.status == true){
        emit(CancelRideLoadedState(response));
      }else{
        emit(CancelRideLoadedState(response));
      }
    }catch(e){
      emit(CancelRideErrorState(e.toString()));
    }
  }

  void selectReason(String reason) {
    if (_cancelRideReasonModel != null) {
      emit(CancelRideReasonState(reason, _cancelRideReasonModel!));
    }
  }

  void clearReason() {
    if (_cancelRideReasonModel != null) {
      emit(CancelRideReasonState(null, _cancelRideReasonModel!));
    }
  }
}
