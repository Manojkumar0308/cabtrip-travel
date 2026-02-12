import 'package:customer/view/home/driver/assign_vendor_states/assign_vendor_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../services/assigned_vendor_service.dart';

class AssignedVendorCubit extends Cubit<AssignedVendorState>{
  AssignedVendorCubit():super(AssignedVendorInitialState());
bool isLoading = false;
  Future<dynamic> getVendorAssigned(String customerId,String bookingId,String betId)async{
    isLoading = true;
    try{
      emit(AssignedVendorLoadingState());
      final response = await AssignedVendorRepo.fetchAssignedVendor(customerId, bookingId, betId);
      if(response.status == true){
        isLoading = false;
        emit(AssignedVendorLoadedState(response));
      }else{
        isLoading = false;
        emit(AssignedVendorLoadedState(response));
      }
    }catch(e){
      isLoading = false;
      emit(AssignedVendorErrorState(e.toString()));
    }
  }
}