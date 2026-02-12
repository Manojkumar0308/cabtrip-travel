import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';


import '../base_state.dart';
import 'model/notification_model.dart';
import 'service/notification_service.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<BaseState> {
  int noOfUnreadNotification = 0;
  bool isSwitchOn = true;

  NotificationCubit() : super(NotificationInitial());

  List<Map<String, dynamic>> notificationList = [];

  updateNotification(List<Map<String, dynamic>> notifications) {
    notificationList = notifications;
    print('List $notificationList');
    emit(LoadingState());
  }

  void updateNotificationStatus(String value) {
    isSwitchOn = value == 'Yes';
    print('Notification Switch Status: $isSwitchOn');
    emit(LoadingState());
  }
  NotificationModel? notificationModel;
  Future<dynamic> getNotifications()async{
    try{
      emit(NotificationLoadingState(null));
     final response = await NotificationRepo.fetchNotifications();
     if(response.status == true){
       emit(NotificationLoadedState(response));
     }else{
       emit(NotificationLoadedState(response));
     }
    }catch(e){
      emit(NotificationErrorState(e.toString()));
    }
  }
  void onNotificationReceived(String title, String body) {
    emit(NotificationReceived(title, body));
  }
}
