import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:customer/core/share_preference.dart';
import 'package:flutter/material.dart';

import '../base_state.dart';

part 'bottom_nav_state.dart';

class BottomNavCubit extends Cubit<BaseState> {
  int index = 0;
  int notificationCount = 0;
  final PageController pageController = PageController();

  bool showOfferCard = true;
  bool isLoading = true;
  bool isBottomBarVisible = true;
  String userName = '';
  String ptrStatus = 'Inactive';
  String subscriptionStatus = '';
  String walletBalance = '0.0';

  bool isMessageShowing = false;
  BottomNavCubit() : super(BottomNavInitial()){}

  final ValueNotifier<bool> isBlinking = ValueNotifier<bool>(false);
  void startBlinkingEffect() {
    Timer.periodic(const Duration(milliseconds: 500), (timer) {
      isBlinking.value = !isBlinking.value;
    });
  }
  changeBottomNavIcon(int updatedIndex) {
    index = updatedIndex;
    emit(UpdateIconState());
  }

  updateMessageShow(bool value){
    isMessageShowing = value;
    emit(UpdateIconState());
  }
  updateNotificationCount(List<Map<String, dynamic>> notifications) {
    notificationCount = notifications.length;
    print('Notification Count $notificationCount');
    emit(UpdateIconState());
  }

  void toggleOfferCard() {
    showOfferCard = !showOfferCard;
    emit(OfferCardState());
  }
  void updateUserDetails(String name, String walletBal,String subStatus,String ptrStatu,String profileImage,bool isLoad) {
    userName = name;
    walletBalance = walletBal;
    isLoading = isLoad;
    subscriptionStatus = subStatus;
    ptrStatus = ptrStatu;
    SharePreference.setPlanStatus = subStatus;
    SharePreference.setAccountStatus = ptrStatu;
    SharePreference.setProfilePicture = profileImage;
    emit(UserDetailsState()); // Trigger UI rebuild
  }
  // void updatePlan(List<PlanData> planList) {
  //   planListData = planList;
  //   print('PlanList: $planListData');
  //   emit(UpdatePlanState()); // Trigger UI rebuild
  // }
  void toggleBottomBar(bool value) {
    isBottomBarVisible = value;
    emit(UpdateScrollState()); // Trigger UI rebuild
  }

}
