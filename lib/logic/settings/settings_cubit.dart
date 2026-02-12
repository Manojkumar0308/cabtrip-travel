import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../base_state.dart';
part 'settings_state.dart';
class SettingsCubit extends Cubit<BaseState> {
  SettingsCubit() : super(SettingsInitial());

  List<bool> isPreferencesExpanded = [true, false, false, false, false];
  List<Map<String, String?>> tripTypeUpdatedList = []; // Changed to List
  List<Map<String, String?>> tripTypeList = [];
  List<Map<String, String?>> vehicleCategoryList = [];
  List<Map<String, String?>> vehicleModel = [];
  List<Map<String, String?>> languageList = [];
  List<Map<String, String?>> locationList = [];
  List<Map<String, String?>> cityList = [];
  List<Map<String, String?>> cityStateListLocation = [];
  List<String> pickupLocationList = [
    'Lucknow, Uttar Pradesh',
    'Sitapur, Uttar Pradesh'
  ];

  List<Map<String, dynamic>> cityStateListLocationIds = [];
  Set<String> selectedCityIds = {}; // Track selected city IDs


  bool isLoading = true;
  bool isMessageShowing = false;
  String updateCatId = '';
  String updateCatName = '';
  String updateTripId = '';
  String updateTripName = '';
  String updateTripModelId = '';
  String updateTripModelName = '';
  String updateLocationId = '';
  String updateLocationName = '';
  String updateLanguageId = '';
  String updateLanguageName = '';
  String updateId = '';
  String updateCityId = '';
  String updateName = '';
  String country = '';
  String isFromLocation = '';
  String referralTotalAmount = '';
  int selectedIndex = 0;

  TextEditingController searchController = TextEditingController();

  void togglePreferencesChecked(int index, bool value) {
    isPreferencesExpanded[index] = value;
    emit(PreferenceToggledState());
  }

  void updateTripType(List<Map<String, String?>> list) {
    tripTypeList = list;
    emit(TripTypeListState());
  }
  void updateMessageShow(bool value) {
    isMessageShowing = value;
    emit(TripTypeListState());
  }
  void updateAmount(String amount) {
    referralTotalAmount = amount;
    emit(TripTypeListState());
  }

  void updateVehicleCategory(List<Map<String, String?>> vehicleList) {
    vehicleCategoryList = vehicleList;
    emit(VehicleCategoryState());
  }

  void updateVehicleModel(List<Map<String, String?>> list) {
    vehicleModel = list;
    emit(VehicleModelState());
  }

  void updateLanguageList(List<Map<String, String?>> list) {
    languageList = list;
    emit(UpdateLanguageState());
  }

  void updateCityList(List<Map<String, String?>> list) {
    cityList = list;
    emit(UpdateCityState());
  }
  void updateLocationList(List<Map<String, String?>> list) {
    cityStateListLocation = list;
    print('DataList:$cityStateListLocation');
    emit(UpdateLocationState());
  }
  void updateVehicleCategoryId(String id, String name, String isFrom) {
    if (isFrom == 'Trip') {
      updateTripId = id;
      updateTripName = name;
    } else if (isFrom == 'Cat') {
      updateCatId = id;
      updateCatName = name;
    } else if (isFrom == 'Model') {
      updateTripModelId = id;
      updateTripModelName = name;
    } else if (isFrom == 'Location') {
      updateLocationId = id;
      // updateCityId = id;
      updateLocationName = name;
    } else if (isFrom == 'Language') {
      updateLanguageId = id;
      updateLanguageName = name;
    }
    print("$isFrom: ID = $id, Name = $name");
    emit(UpdateVehicleCatIdState());
  }

  void checkedPreferenceItems(Map<String, String?>? value) {
    if (value == null) return;

    bool exists = tripTypeUpdatedList.any((item) => item["id"] == value["id"]);
    if (exists) {
      tripTypeUpdatedList.removeWhere((item) => item["id"] == value["id"]);
    } else {
      tripTypeUpdatedList.add(value);
    }

    print('Exist: $exists');
    emit(PreferenceItemCheckedState());
  }

  void setLoadingState(bool value) {
    isLoading = value;
    emit(UpdateProfileDetails());
  }
  void toggleCitySelection(String cityId) {
    if (selectedCityIds.contains(cityId)) {
      selectedCityIds.remove(cityId);
    } else {
      selectedCityIds.add(cityId);
    }
    emit(UpdateCityIdsDetails()); // Update UI
  }
  void updateCityListIsFrom(String value) {
    isFromLocation = value;
    emit(UpdateCityState());
  }

  /// Tab Change
  void setChangeTab(int value) {
    selectedIndex = value;
    emit(UpdateTabState());
  }
  ///Pending List
  int pendingCurrentPage = 0;
  int pendingLimit = 10;
  bool pendingIsFetching = false;
  bool pendingHasMore = true;

  void setPendingInitial() {
    pendingCurrentPage = 1;
    pendingLimit = 10;
    pendingIsFetching = false;
    pendingHasMore = true;
    emit(LoadingState());
  }

}
