import 'dart:convert';

import 'package:customer/core/const/images/app_images.dart';
import 'package:customer/data/model/BannerModel/banner_model.dart';
import 'package:customer/data/network/api_endpoints.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import '../base_state.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<BaseState> {
  HomeCubit() : super(BookingInitialState()) {
    fetchBannerList();
  }

  TabController? tabController;
  List<Map<String, String>> combinedList = [];
  List<BannerModel> bannerList = [];
  bool isMessageShowing = false;
  bool isChecked = true;
  bool isLoadingBanner = false;
  int currentIndex = 0;
  bool isLoading = false;
  bool isLoadingLead = false;

  /// Initializes the banner list with asset and network images
  void _initBannerList() {
    bannerList = [
      BannerModel(image: AppImages.banner, isAsset: true),
    ];
  }
  Future<void> fetchBannerList() async {
    try {
      isLoadingBanner = true;
      emit(LoadingState());
final headers = {
  'Authorization':ApiEndpoints.bearer
};
      final response = await http.get(
        Uri.parse(ApiEndpoints.bannerApi,),headers:headers
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('banner Data $data');
        if (data['status'] == true && data['data'] != null) {
          bannerList = (data['data'] as List)
              .map((e) => BannerModel(
            image: e['image_path'] ?? '',
            isAsset: false,
          ))
              .toList();
        } else {
          bannerList = [
            BannerModel(image: AppImages.banner, isAsset: true),
          ];
        }
      } else {
        bannerList = [
          BannerModel(image: AppImages.banner, isAsset: true),
        ];
      }
    } catch (e) {
      bannerList = [
        BannerModel(image: AppImages.banner, isAsset: true),
      ];
    } finally {
      isLoadingBanner = false;
      emit(LoadingState());
    }
  }
  void updateMessageShow(bool value) {
    isMessageShowing = value;
    emit(LoadingState());
  }
  void setChangeTab(int value) {
    currentIndex = value;
    emit(LoadingState());
  }
  void setLoading(bool value) {
    isLoading = value;
    emit(LoadingState());
  }

  void setChecked(bool value) {
    isChecked = value;
    emit(LoadingState());
  }

  void setGetLeadLoading(bool value) {
    isLoadingLead = value;
    emit(LoadingState());
  }

  void changePosition(int value) {
    currentIndex = value;
    emit(LoadingState());
  }
}
