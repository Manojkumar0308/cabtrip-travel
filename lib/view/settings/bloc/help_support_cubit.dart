import 'package:customer/view/settings/bloc/help_support_states.dart';
import 'package:customer/view/settings/service/help_support_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HelpSupportCubit extends Cubit<HelpSupportState>{

  HelpSupportCubit():super(HelpSupportInitialState());
String? email ;
String? whatsapp;
String? phone ;
  Future<dynamic> getHelpSupport()async{
    try{
      emit(HelpSupportLoadingState());
      final response = await HelpSupportRepo.fetchAmounts();
      if(response.status == true){
      email =  response.data?.companyEmailId ?? 'abc@gmail.com';
      whatsapp  = response.data?.companyWhatsappNo ?? '911234567890';
      phone = response.data?.companyMobileNo ?? '911234567890';

        emit(HelpSupportLoadedState(response));
      }else{
        emit(HelpSupportLoadedState(response));
      }
    }catch(e){
      emit(HelpSupportErrorState(e.toString()));
    }
  }
}
