import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'internet_state.dart';

class InternetCubit extends Cubit<InternetState> {
  Connectivity? _connectivity;
  StreamSubscription? _streamSubscription;

  InternetCubit() : super(InternetState.loading) {
    _connectivity = Connectivity();
    _streamSubscription = _connectivity?.onConnectivityChanged.listen((result) {
      _monitorInternet(result);
    });
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }

  /// Monitor internet
  void _monitorInternet(ConnectivityResult result) {
    if (result == ConnectivityResult.none) {
      emit(InternetState.noInternet);
    } else {
      emit(InternetState.internet);
    }
  }
}
