import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import '../../core/share_preference.dart';
import '../../data/model/cityListModel/city_list_model.dart';
import '../authentication/auth_state.dart';
import '../base_state.dart';

class AirportCubit extends Cubit<BaseState> {
  AirportCubit() : super(AuthInitial()) {
    initializeDefaults();
  }

  // Controllers
  final TextEditingController cityController = TextEditingController();
  final TextEditingController pickupController = TextEditingController();
  final TextEditingController dropController = TextEditingController();

  // Lists
  List<CityList> filteredAirportList = [];

  // City Data
  String pickupCityName = '';
  String pickupCityId = '';
  String dropCityName = '';
  String dropCityId = '';

  bool isLoading = false;

  /// Initialize default text
  void initializeDefaults() {
    pickupController.text = 'Search Airport';
    dropController.text = 'Search Airport';
    emit(LoadingState());
  }

  /// Clear airport list
  void clearAirportList() {
    filteredAirportList.clear();
    emit(LoadingState());
  }

  /// Append airport list (pagination support)
  void appendAirportList(List<CityList> newList) {
    final mergedList = [...filteredAirportList, ...newList];
    final uniqueList = {for (var city in mergedList) city.id: city}.values.toList();
    filteredAirportList = uniqueList;
    emit(LoadingState());
  }

  /// Update selected pickup airport
  void updatePickupAirport(String name, String id) {
    pickupCityName = name;
    pickupCityId = id;
    SharePreference.setPickupCityName = name;
    SharePreference.setPickupCityId = id;
    emit(LoadingState());
  }

  /// Update selected drop airport
  void updateDropAirport(String name, String id) {
    dropCityName = name;
    dropCityId = id;
    SharePreference.setDropCityName = name;
    SharePreference.setDropCityId = id;
    emit(LoadingState());
  }

  /// Set loading state
  void setLoading(bool value) {
    isLoading = value;
    emit(LoadingState());
  }
}
