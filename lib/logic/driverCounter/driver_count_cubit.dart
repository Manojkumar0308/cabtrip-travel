import 'dart:async';
import 'dart:ui';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/logic/base_state.dart';
import 'package:intl/intl.dart';
part 'driver_count_state.dart';

class DriverContCubit extends Cubit<BaseState> {
  Connectivity? _connectivity;
  String pickupCity = '';
  String dropCity = '';
  String tripType ='';
  String pickupTime ='';
  String pickupDate = '';
  String package = '';
  String airportTripMode = '';
  String pickupAirportCity = '';
  String dropAirportCity = '';
  StreamSubscription<ConnectivityResult>? _streamSubscription;

  DriverContCubit() : super(DriverInitialState()) {
    _connectivity = Connectivity();
    _streamSubscription = _connectivity?.onConnectivityChanged.listen((result) {
      _monitorInternet(result);
    });

  }

  bool isLoading = true;

  void changeLoading(bool value) {
    isLoading = value;
    emit(DriverChangeState());
  }

  void updateToken(String token) {
    SharePreference.setToken = token;
    emit(LoadingState());
  }

  void updateDriverPickupLocation(String pickup) {
     pickupCity = pickup;
    emit(LoadingState());
  }
  void updateDriverDropLocation(String drop) {
    dropCity = drop;
    emit(LoadingState());
  }

  void updateTripType(String type){
   tripType = type;
   emit(LoadingState());
  }
   void updateDateTime(String dateString , String time){
     try {
       DateTime date = DateFormat("yyyy-MM-dd").parse(dateString);
       String formattedDate = DateFormat("MMMM dd yyyy").format(date);
     pickupDate = formattedDate;

     pickupTime = time;

     } catch (e) {
       print("❌ Error formatting date: $e");
     }
     emit(LoadingState());
   }

   void selectPackage(String packages){
    package = packages;
     emit(LoadingState());
   }

  void selectTripMode(String tripMode){
    airportTripMode = tripMode;
    emit(LoadingState());
  }
  void updateAirportPickupCities(String pickupAirport) {
    pickupAirportCity = pickupAirport;

    emit(LoadingState());
  }
  updateAirportDropCities(String dropAirportCit){
    dropAirportCity = dropAirportCit;
    emit(LoadingState());
  }

  bool isInternet = false;
  VoidCallback? onReconnect;


  void _monitorInternet(ConnectivityResult result) {
    if (result == ConnectivityResult.none) {
      isInternet = false;
      emit(DriverChangeState());
    } else {
      if (!isInternet) {
        isInternet = true;
        emit(DriverChangeState());
        onReconnect?.call();
        onReconnect = null;
      }
    }
  }
  void setOnReconnect(VoidCallback callback) {
    onReconnect = callback;
  }
  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
