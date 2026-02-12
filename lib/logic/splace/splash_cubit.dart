import 'dart:async';
import 'dart:ui';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/core/share_preference.dart';
import 'package:customer/logic/base_state.dart';
part 'splash_state.dart';

class SplashCubit extends Cubit<BaseState> {
  Connectivity? _connectivity;
  StreamSubscription<ConnectivityResult>? _streamSubscription;

  SplashCubit() : super(SplashInitialState()) {
    _connectivity = Connectivity();
    _streamSubscription = _connectivity?.onConnectivityChanged.listen((result) {
      _monitorInternet(result);
    });
  }

  bool isLoading = true;

  void changeLoading(bool value) {
    isLoading = value;
    emit(SplashChangeState());
  }

  void updateToken(String token) {
    SharePreference.setToken = token;
    print('Token : $token');
    emit(LoadingState());
  }


  bool isInternet = false;
  VoidCallback? onReconnect;


  void _monitorInternet(ConnectivityResult result) {
    if (result == ConnectivityResult.none) {
      isInternet = false;
      emit(SplashChangeState());
    } else {
      if (!isInternet) {
        isInternet = true;
        emit(SplashChangeState());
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
