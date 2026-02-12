import 'package:customer/core/share_preference.dart';
import 'package:customer/data/model/StateListModel/state_list_model.dart';
import 'package:customer/data/model/cityListModel/city_list_model.dart';
import 'package:customer/view/home/local_rental/airpost_transafer.dart';
import 'package:flutter/cupertino.dart';
import '../base_state.dart';
import 'package:bloc/bloc.dart';
import 'auth_state.dart';
enum AirportOption { pickup, drop }

class AuthCubit extends Cubit<BaseState> {

  AuthCubit() : super(AuthInitial()){
    initialState();
  }

  bool isButtonEnabled = false;
  bool isOtpButtonEnabled = false;
  bool isLoading = false;
  AirportOption selectedAirportOption = AirportOption.pickup;
  TextEditingController phoneNumber = TextEditingController();
  TextEditingController nameNumber = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController referralController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController otp = TextEditingController();
  TextEditingController pickupController = TextEditingController();
  TextEditingController pickupControllerOutstationOneway = TextEditingController();
  TextEditingController pickupControllerOutstationRoundTrip = TextEditingController();
  TextEditingController dropController = TextEditingController();
  TextEditingController dropControllerOutstationOneway = TextEditingController();
  TextEditingController dropControllerOutstationRoundTrip = TextEditingController();
  TextEditingController dropCategoryControllerOneway = TextEditingController();
  TextEditingController dropCategoryControllerRoundTrip = TextEditingController();
  TextEditingController pickupDateTimeController = TextEditingController();
  TextEditingController pickupDateTimeControllerOutStationOneway = TextEditingController();
  TextEditingController pickupDateTimeControllerOutStationRoundTrip = TextEditingController();
  TextEditingController noOfPassengerController = TextEditingController();
  TextEditingController noOfPassengerControllerOutStationOneway = TextEditingController();
  TextEditingController  noOfPassengerControllerOutStationRoundTrip = TextEditingController();
  TextEditingController dropDateTimeController = TextEditingController();
  TextEditingController dobController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateSearchController = TextEditingController();
  TextEditingController localPickupController = TextEditingController();
  TextEditingController airportSearchController = TextEditingController();
  List<StateList> stateList = [];
  List<StateList> filteredStateList = [];
  List<CityList> filteredCityList = [];
  List<CityList> airportfilteredCityList = [];
 // List<CityList> cities = [];
  String stateName = '';
  String stateId = '';
  String cityName = '';
  String pickUpCityName = '';
  String pickUpCityId = '';
  String dropCityName = '';
  String  dropCityId = '';
  String cityId = '';
  String? selectedType;
  String? isAirportSelect;
  String? dateTimeString;
  String pickTime = '';
  bool isPickUpTimeSelect = false;
  changeButtonState(bool value) {
    isButtonEnabled = value;
    emit(ButtonState());
  }

  void initAirportOption(AirportOption option) {
    print(selectedAirportOption);
    selectedAirportOption = option;
    if(selectedAirportOption == AirportOption.pickup ){
      pickupController.text = 'Search Airport';
      dropController.text = 'Enter the drop place';
    }else if(selectedAirportOption == AirportOption.drop ){
      dropController.text = 'Search Airport';
      pickupController.text = 'Enter the Pickup place';
    }else{}

    emit(LoadingState());
  }

  void updateAirportOption(AirportOption option) {
    print(selectedAirportOption);
    selectedAirportOption = option;
    if(selectedAirportOption == AirportOption.pickup ){
      pickupController.text = 'Search Airport';
      dropController.text = 'Enter the drop place';
    }else{
     dropController.text = 'Search Airport';
     pickupController.text = 'Enter the Pickup place';
    }

    emit(LoadingState());
  }

  changeOtpButtonState(bool value) {
    isOtpButtonEnabled = value;
    emit(ButtonState());
  }
  updateStateList(List<StateList> list) {
    stateList = list;
    emit(LoadingState());
  }
  updateFilterStateList(List<StateList> list) {
    final uniqueStates = {
      for (var state in list) state.id: state
    }.values.toList();

    filteredStateList = uniqueStates;
    emit(LoadingState());
  }
  selectState(String id, String name) {
    stateId = id;
    stateName = name;
    SharePreference.setStateName = stateName;
    SharePreference.setStateId = stateId;
    emit(LoadingState());
  }
  updateStateName(String value,String id) {
    stateName= value;
    stateId= id;
    emit(LoadingState());
  }

  updateCityList(List<StateList> list) {
    stateList= list;

    emit(LoadingState());
  }
  updateCityName(String value,String id) {
    cityName = value;
    cityId = id;
    SharePreference.setCityName = cityName;
    SharePreference.setCityId = cityId;
    print('===================>$cityName');
    emit(LoadingState());
  }
  updatePickupCityName(String value,String id) {
    pickUpCityName = value;
    pickUpCityId = id;
    SharePreference.setPickupCityName = pickUpCityName;
    SharePreference.setPickupCityId = pickUpCityId;
    print('===================>$cityName');
    emit(LoadingState());
  }

  updateDropCityName(String value,String id) {
    dropCityName = value;
    dropCityId = id;
    SharePreference.setDropCityName = dropCityName;
    SharePreference.setDropCityId = dropCityId;
    print('===================>$cityName');
    emit(LoadingState());
  }


  updateDateTime(String value) {
    pickupDateTimeController.text = value;
    pickupDateTimeControllerOutStationOneway.text = value;
    pickupDateTimeControllerOutStationRoundTrip.text = value;
    emit(LoadingState());
  }

  updateDropDate(String value) {
    dropDateTimeController.text = value;
    emit(LoadingState());
  }
  updatePassengerCount(String value) {
    noOfPassengerController.text = value;
    noOfPassengerControllerOutStationOneway.text = value;
    noOfPassengerControllerOutStationRoundTrip.text = value;
    emit(LoadingState());
  }

  setupProfile() {
    emit(RouteState('Profile Created'));
  }

  void setLoading(bool value) {
    isLoading = value;
    emit(LoadingState());
  }

  void localRentalSelectedType(String selectType , String isAirport){
selectedType = selectType;
 isAirportSelect = isAirport;
    emit(LoadingState());
  }

  void initialState() {
    localPickupController.text = 'Pickup City';
    pickupController.text = selectedAirportOption == AirportOption.pickup?'Search Airport':selectedAirportOption == AirportOption.drop?'Enter the Pickup place': 'Pickup City';
    pickupControllerOutstationOneway.text = 'Pickup City';
    pickupControllerOutstationRoundTrip.text  = 'Pickup City';
    dropController.text =selectedAirportOption== AirportOption.pickup?'Enter the drop place':selectedAirportOption == AirportOption.drop?'Search Airport': 'Drop City';
    dropControllerOutstationOneway.text = 'Drop City';
    dropControllerOutstationRoundTrip.text = 'Drop City';
    dropCategoryControllerOneway.text = 'Vehicle Category';
    dropCategoryControllerRoundTrip.text = 'Vehicle Category';
    pickupDateTimeController.text = 'Pickup Date/Time';
    pickupDateTimeControllerOutStationOneway.text = 'Pickup Date/Time';
    pickupDateTimeControllerOutStationRoundTrip.text = 'Pickup Date/Time';
    dropDateTimeController.text = 'Drop Date';
    noOfPassengerController.text = '1';
    noOfPassengerControllerOutStationOneway.text = '1';
    noOfPassengerControllerOutStationRoundTrip.text = '1';
    selectedType = 'One way';
    // isPickUpTimeSelect = false;

    // isAirportSelect = 'no';

    emit(LoadingState());
  }
  void clearFilteredStateList() {
    filteredCityList.clear();
    emit(LoadingState());
  }

  void clearFilteredAirportList(){
    airportfilteredCityList.clear();
    emit(LoadingState());
  }

  void appendToFilteredAirportList(List<CityList> newList) {
    final allAirports = [...airportfilteredCityList, ...newList];

    // Use a Map to remove duplicates (based on unique 'id')
    final uniqueAirports = {
      for (var airports in allAirports) airports.id: airports
    }.values.toList();

    airportfilteredCityList = uniqueAirports;
    emit(LoadingState());
  }

  void appendToFilteredStateList(List<CityList> newList) {
    final allCities = [...filteredCityList, ...newList];

    // Use a Map to remove duplicates (based on unique 'id')
    final uniqueCities = {
      for (var city in allCities) city.id: city
    }.values.toList();

    filteredCityList = uniqueCities;
    emit(LoadingState());
  }

}
